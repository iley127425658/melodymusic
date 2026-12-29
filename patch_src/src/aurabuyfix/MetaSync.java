package aurabuyfix;

import android.media.MediaMetadata;
import android.media.session.MediaSession;
import android.os.Handler;
import android.os.Looper;

import java.lang.reflect.Method;

/**
 * Keeps lock-screen / background media session metadata consistent with the real current track.
 * Rejects late metadata belonging to a previous song and restores missing album art from last good.
 */
public final class MetaSync {
    private static final Object LOCK = new Object();
    private static MediaMetadata sLastGood;
    private static String sLastGoodTitle = "";
    private static long sLastUpdateMs = 0L;
    private static int sRejectedCount = 0;
    private static int sArtRestoredCount = 0;
    private static Handler sUiHandler;
    private static Method sPlaybackCurrent;
    private static boolean sProbeInit = false;

    private MetaSync() {}

    private static MediaMetadata cloneWithArt(MediaMetadata src, MediaMetadata artFrom) {
        try {
            android.graphics.Bitmap art = artFrom.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
            if (art == null) art = artFrom.getBitmap(MediaMetadata.METADATA_KEY_ART);
            if (art == null) return src;
            return new MediaMetadata.Builder(src).putBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART, art).build();
        } catch (Throwable t) {
            return src;
        }
    }

    private static String currentTitleSafe() {
        try {
            synchronized (MetaSync.class) {
                if (!sProbeInit) {
                    sProbeInit = true;
                    try { sPlaybackCurrent = Class.forName("aurabuyfix.PlaybackProbe").getMethod("current"); }
                    catch (Throwable t) { sPlaybackCurrent = null; }
                }
            }
            if (sPlaybackCurrent == null) return null;
            Object tr = sPlaybackCurrent.invoke(null);
            if (tr == null) return null;
            Object v = tr.getClass().getField("title").get(tr);
            return v instanceof String ? (String) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    public static void onSessionMeta(final MediaSession session, final MediaMetadata meta) {
        try {
            if (session == null || meta == null) return;
            if (sUiHandler == null) sUiHandler = new Handler(Looper.getMainLooper());
            // Run on main thread serialized with media session updates.
            sUiHandler.post(new Runnable() {
                @Override public void run() {
                    try { handle(session, meta); } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void handle(MediaSession session, MediaMetadata meta) {
        String title = meta.getString(MediaMetadata.METADATA_KEY_TITLE);
        long now = System.currentTimeMillis();
        MediaMetadata toApply = null;
        synchronized (LOCK) {
            String curTitle = currentTitleSafe();
            boolean titleMatches = curTitle == null || title == null || curTitle.equals(title) || curTitle.length() == 0;
            // If PlaybackProbe cache still holds previous track briefly (<1200ms after transition), only guard when we have a matching lastGood.
            if (!titleMatches && sLastGood != null && curTitle != null && curTitle.equals(sLastGoodTitle)) {
                sRejectedCount++;
                // Apply only on main session once; guard recursion via flag.
                if (sLastUpdateMs == 0L || now - sLastUpdateMs > 300L) {
                    toApply = sLastGood;
                    sLastUpdateMs = now;
                }
            } else {
                MediaMetadata next = meta;
                if (title != null && title.equals(sLastGoodTitle) && sLastGood != null) {
                    android.graphics.Bitmap a1 = meta.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                    if (a1 == null) {
                        android.graphics.Bitmap a2 = sLastGood.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                        if (a2 != null) {
                            next = cloneWithArt(meta, sLastGood);
                            sArtRestoredCount++;
                        }
                    }
                }
                sLastGood = next;
                sLastGoodTitle = title == null ? "" : title;
                toApply = next != meta ? next : null;
            }
        }
        if (toApply != null) {
            try { session.setMetadata(toApply); } catch (Throwable ignored) {}
        }
    }

    public static String statusLine() {
        synchronized (LOCK) {
            return "最近曲目：" + (sLastGoodTitle.length() > 0 ? sLastGoodTitle : "暂无")
                    + "\n已拦截跨曲迟到覆盖：" + sRejectedCount + " 次"
                    + "\n已自动补回封面：" + sArtRestoredCount + " 次";
        }
    }
}
