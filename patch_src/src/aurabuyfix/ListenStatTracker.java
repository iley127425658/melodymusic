package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;

/**
 * 1 秒粒度播放采样器：冷启动随 UpstreamHub.init 启动，进程内常驻主线程 Handler。
 * 仅当 40% 进度真实播过（任一采样点 pos >= 0.40*dur）才在切歌/结算时入库。
 */
public final class ListenStatTracker {
    private static final String SP_NAME = "aura_listen_stat";
    private static final String KEY_CUTOFF = "cutoff_ts";
    private static final long SAMPLE_MS = 1000L;
    private static final float THRESH = 0.40f;

    private static volatile boolean sStarted = false;
    private static Handler sHandler;
    private static Context sAppCtx;

    // 当前进行中的记录
    private static Object sT94;
    private static String sMediaId = "";
    private static long sIdx = -999L;
    private static long sStartTs = 0L;
    private static long sDurMs = 0L;
    private static long sLastPos = -1L;
    private static long sListenedMs = 0L;
    private static boolean sReached = false;
    private static String sTitle = "";
    private static String sArtist = "";
    private static String sAlbum = "";
    private static String sSource = "";
    private static String sMid = "";
    private static String sArtwork = "";
    private static String sSongKey = "";
    private static String sArtistsJson = "[]";

    // 反射缓存
    private static Field fSvcH0, fCtrlU;
    private static Method mPos, mDur, mIdx, mCurT94;
    private static Field fT94A, fT94D, fAa4Title, fAa4Artist, fAa4Album, fAa4Extras;

    private ListenStatTracker() {
    }

    public static long cutoffTs(Context ctx) {
        try {
            SharedPreferences sp = ctx.getApplicationContext().getSharedPreferences(SP_NAME, Context.MODE_PRIVATE);
            long c = sp.getLong(KEY_CUTOFF, 0L);
            if (c <= 0L) {
                c = System.currentTimeMillis();
                sp.edit().putLong(KEY_CUTOFF, c).apply();
            }
            return c;
        } catch (Throwable t) {
            return 0L;
        }
    }

    public static synchronized void start(Context ctx) {
        if (ctx == null) return;
        sAppCtx = ctx.getApplicationContext();
        cutoffTs(sAppCtx); // 首次启动即写定迁移截止点 cutoff_ts
        if (sStarted) return;
        sStarted = true;
        sHandler = new Handler(Looper.getMainLooper());
        sHandler.post(new Runnable() {
            @Override public void run() {
                try {
                    tick();
                } catch (Throwable t) {
                    logErr(t);
                }
                Handler h = sHandler;
                if (h != null) h.postDelayed(this, SAMPLE_MS);
            }
        });
    }

    private static void tick() throws Throwable {
        Context ctx = sAppCtx;
        if (ctx == null) return;
        if (!bindRefs()) return;

        Object svc = fSvcH0.get(null);
        if (svc == null) {
            flushIfNeeded(ctx);
            return;
        }
        Object y12 = fCtrlU.get(svc);
        if (y12 == null) {
            flushIfNeeded(ctx);
            return;
        }
        long pos = ((Number) mPos.invoke(y12)).longValue();
        long dur = ((Number) mDur.invoke(y12)).longValue();
        long idx = ((Number) mIdx.invoke(y12)).intValue();
        Object t94 = mCurT94.invoke(y12);
        if (t94 == null || dur <= 0L || pos < 0L) {
            flushIfNeeded(ctx);
            return;
        }
        String mediaId = readMediaId(t94);
        String trackKey = (mediaId != null && mediaId.length() > 0) ? mediaId : (idx + "#" + curTitleOf(t94));

        boolean switched = sT94 != null && (!trackKey.equals(sTrackKey) || idx != sIdx);
        if (sT94 == null || switched) {
            if (sT94 != null) settleCurrent(ctx);
            beginNew(t94, mediaId, idx, pos, dur);
            writeDebug(ctx, "START idx=" + idx + " title=" + sTitle + " dur=" + dur + " mediaId=" + mediaId, false);
            return;
        }

        // 单曲循环/重头播放：同曲但 pos 从高位跳回接近 0
        if (sDurMs > 0L && sLastPos > Math.max(15000L, sDurMs * 0.20f) && pos < sLastPos - 5000L && pos < 6000L) {
            settleCurrent(ctx);
            beginNew(t94, mediaId, idx, pos, dur);
            writeDebug(ctx, "LOOP_RESTART title=" + sTitle, false);
            return;
        }

        long delta = pos - sLastPos;
        boolean isSeek = pos < sLastPos || Math.abs(delta - SAMPLE_MS) > 1500L;
        if (!isSeek && delta > 0L && delta < 3000L) {
            sListenedMs += delta;
        }
        sLastPos = pos;
        if (dur > 0L) sDurMs = dur;
        if (sDurMs > 0L && (double) pos >= THRESH * (double) sDurMs) {
            sReached = true;
        }
        if ((System.currentTimeMillis() / 1000L) % 30L == 0L) {
            writeDebug(ctx, "PLAYING title=" + sTitle + " pos=" + pos + "/" + sDurMs
                    + " listenedMs=" + sListenedMs + " reached=" + sReached, true);
        }
    }

    private static void beginNew(Object t94, String mediaId, long idx, long pos, long dur) {
        sT94 = t94;
        sMediaId = mediaId == null ? "" : mediaId;
        sTrackKey = (mediaId != null && mediaId.length() > 0) ? mediaId : (idx + "#" + curTitleOf(t94));
        sIdx = idx;
        sStartTs = System.currentTimeMillis();
        sDurMs = dur > 0L ? dur : 0L;
        sLastPos = pos;
        sListenedMs = 0L;
        sReached = pos > 0L && dur > 0L && pos >= THRESH * dur;
        readMeta(t94, mediaId);
    }

    private static void flushIfNeeded(Context ctx) {
        // 当前无有效播放源但还挂着未结算记录时保留（暂停中不结算；进度器长时间为空再结算）
        if (sT94 != null && sStartTs > 0L) {
            long idleGap = System.currentTimeMillis() - sLastWallTick;
            if (idleGap > 15000L) settleCurrent(ctx);
        }
        sLastWallTick = System.currentTimeMillis();
    }

    private static long sLastWallTick = 0L;

    private static void settleCurrent(Context ctx) {
        try {
            boolean keep = sReached && sDurMs > 0L && sDurMs < 24L * 3600L * 1000L;
            if (keep) {
                long listened = sListenedMs;
                if (listened <= 0L) listened = Math.min(sDurMs, 30000L);
                boolean ok = ListenStatStore.insertEvent(ctx, sStartTs, sSongKey, sTitle, sArtist,
                        sArtistsJson, sAlbum, sSource, sMid, sArtwork, sDurMs, listened);
                writeDebug(ctx, "SETTLE keep=" + keep + " ok=" + ok + " title=" + sTitle
                        + " sec=" + (listened / 1000L) + "/" + (sDurMs / 1000L), false);
            } else {
                writeDebug(ctx, "DROP dur=" + sDurMs + " reached=" + sReached + " title=" + sTitle, false);
            }
        } catch (Throwable t) {
            logErr(t);
        } finally {
            sT94 = null;
            sReached = false;
            sListenedMs = 0L;
        }
    }

    private static void readMeta(Object t94, String mediaId) {
        sTitle = ""; sArtist = ""; sAlbum = ""; sArtwork = ""; sMid = "";
        sSource = "local";
        try {
            Object meta = fT94D.get(t94);
            if (meta != null) {
                Object tv = fAa4Title.get(meta);
                Object av = fAa4Artist.get(meta);
                Object al = fAa4Album.get(meta);
                sTitle = tv != null ? tv.toString().trim() : "";
                sArtist = av != null ? av.toString().trim() : "";
                sAlbum = al != null ? al.toString().trim() : "";
                try {
                    Object ex = fAa4Extras.get(meta);
                    if (ex instanceof Bundle) {
                        String artistsExtra = ((Bundle) ex).getString("artists");
                        if (artistsExtra != null && artistsExtra.trim().startsWith("[")) {
                            JSONArray arr = new JSONArray(artistsExtra);
                            StringBuilder sb = new StringBuilder();
                            for (int i = 0; i < arr.length(); i++) {
                                String n = arr.optString(i, "").trim();
                                if (n.length() == 0) continue;
                                if (sb.length() > 0) sb.append(" / ");
                                sb.append(n);
                            }
                            if (sb.length() > 0) sArtist = sb.toString();
                        }
                        Object albumId = ((Bundle) ex).get("albumRemoteId");
                        if (albumId != null && sAlbum.length() == 0) sAlbum = String.valueOf(albumId);
                    }
                } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}

        String mId = mediaId == null ? "" : mediaId;
        String stripped = mId;
        if (mId.startsWith("cloud:qq:")) { sSource = "qq"; stripped = mId.substring(9); }
        else if (mId.startsWith("cloud:kugou:")) { sSource = "kugou"; stripped = mId.substring(12); }
        else if (mId.startsWith("cloud:netease:")) { sSource = "netease"; stripped = mId.substring(15); }
        else if (mId.startsWith("cloud:")) {
            sSource = "netease";
            stripped = mId.substring(6);
            int colon = stripped.indexOf(':');
            if (colon > 0 && colon < 12) stripped = stripped.substring(colon + 1);
        } else if (mId.startsWith("local:")) { sSource = "local"; stripped = mId.substring(6); }
        sMid = mId; // 完整 mediaId（如 cloud:qq:123 / cloud:456 / local:...），可直接用于 song_credits: 路由
        if (sTitle.length() == 0) sTitle = "未知歌曲";

        sSongKey = StatDedupe.songKey(sTitle, sArtist);
        List<String> artists = StatDedupe.splitArtists(sArtist);
        JSONArray ja = new JSONArray();
        for (String a : artists) ja.put(a);
        sArtistsJson = ja.toString();

        // 封面 Uri（可选，失败静默）
        try {
            Object fObj = t94.getClass().getField("d").get(t94);
            Object uriObj = null;
            try { uriObj = fObj.getClass().getField("m").get(fObj); } catch (Throwable ignored) {}
            if (uriObj != null) sArtwork = String.valueOf(uriObj);
        } catch (Throwable ignored) {}
    }

    private static String sTrackKey = "";

    private static String curTitleOf(Object t94) {
        try {
            Object meta = fT94D.get(t94);
            Object tv = meta != null ? fAa4Title.get(meta) : null;
            return tv != null ? tv.toString() : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static String readMediaId(Object t94) {
        try {
            Object v = fT94A.get(t94);
            return v != null ? String.valueOf(v) : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static synchronized boolean bindRefs() {
        if (mCurT94 != null && fSvcH0 != null) return true;
        try {
            Class<?> svcCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
            fSvcH0 = svcCls.getDeclaredField("H0");
            fSvcH0.setAccessible(true);
            fCtrlU = svcCls.getDeclaredField("u");
            fCtrlU.setAccessible(true);
            Class<?> y12Cls = Class.forName("y12");
            mPos = y12Cls.getMethod("K0");
            mDur = y12Cls.getMethod("getDuration");
            mIdx = y12Cls.getMethod("n0");
            mCurT94 = y12Cls.getMethod("M0");
            Class<?> t94Cls = Class.forName("t94");
            fT94A = t94Cls.getField("a");
            fT94D = t94Cls.getField("d");
            Class<?> aa4Cls = Class.forName("aa4");
            fAa4Title = aa4Cls.getField("a");
            fAa4Artist = aa4Cls.getField("b");
            fAa4Album = aa4Cls.getField("c");
            fAa4Extras = aa4Cls.getField("I");
            return true;
        } catch (Throwable t) {
            logErr(t);
            return false;
        }
    }

    private static void writeDebug(Context ctx, String msg, boolean statusOnly) {
        File f = new File(ctx.getFilesDir(), "aura_listen_stat_debug.txt");
        try {
            StringBuilder tail = new StringBuilder();
            if (f.exists() && f.length() < 65536L) {
                FileInputStream in = new FileInputStream(f);
                byte[] buf = new byte[(int) f.length()];
                int off = 0, n;
                while (off < buf.length && (n = in.read(buf, off, buf.length - off)) > 0) off += n;
                in.close();
                String old = new String(buf, 0, off, Charset.forName("UTF-8"));
                String[] lines = old.split("\n");
                int from = Math.max(0, lines.length - 80);
                for (int i = from; i < lines.length; i++) {
                    if (!statusOnly || !lines[i].startsWith("PLAYING ")) {
                        tail.append(lines[i]).append('\n');
                    }
                }
            } else if (f.length() >= 65536L) {
                // 超限时只保留空状态
            }
            String entry = (statusOnly ? "PLAYING " : "") + new java.text.SimpleDateFormat("MM-dd HH:mm:ss", java.util.Locale.US)
                    .format(new java.util.Date()) + " " + msg + "\n";
            tail.append(entry);
            FileOutputStream out = new FileOutputStream(f, false);
            out.write(tail.toString().getBytes(Charset.forName("UTF-8")));
            out.close();
        } catch (Throwable ignored) {}
    }

    private static void logErr(Throwable t) {
        try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
    }
}
