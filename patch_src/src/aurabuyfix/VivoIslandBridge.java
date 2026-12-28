package aurabuyfix;

import android.content.Context;
import android.media.Rating;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.MediaMetadata;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import org.json.JSONObject;

import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * OriginOS vivo 原子岛 / 原子随身听 media bridge.
 * Strict device gate: every public entry point returns immediately on non-vivo/iQOO
 * devices (no metadata mutation, no extras, no custom actions, no Handler posts).
 */
public final class VivoIslandBridge {
    private static final String TAG = "VivoIsland";
    private static final Pattern LRC_TS = Pattern.compile("\\[(\\d{1,3}):(\\d{2})(?:\\.(\\d{1,3}))?\\]");
    private static final String BRIDGE_FAV_ACTION = "cn.wenyu.bodian.media.favorite";
    private static final String BRIDGE_FAV_ALT = "action_favorite";
    private static final String REQ_LRC_ACTION = "action_request_whole_lrc";
    private static final String APP_NOTIF_FAV = "btm.m.auraplayer.ACTION_NOTIFICATION_FAVORITE";

    private static volatile Boolean sIsVivo;
    private static volatile MediaSession sSession;
    private static String sLrcCache = "";
    private static String sLrcTitle = "";
    private static String sLastSig = "";
    private static volatile boolean sFav;
    private static volatile String sFavActionId = "";
    private static final AtomicLong sSeq = new AtomicLong(1L);
    private static final Handler sMain = new Handler(Looper.getMainLooper());

    private VivoIslandBridge() {
    }

    private static String lower(String s) {
        return s == null ? "" : s.toLowerCase(Locale.US);
    }

    private static String getProp(String name) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            Method m = cls.getMethod("get", String.class);
            Object r = m.invoke(null, name);
            return r instanceof String ? (String) r : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    public static boolean isVivo() {
        Boolean c = sIsVivo;
        if (c != null) return c.booleanValue();
        boolean ok = false;
        try {
            String brand = lower(Build.BRAND);
            String manu = lower(Build.MANUFACTURER);
            boolean brandOk = brand.contains("vivo") || brand.contains("iqoo")
                    || manu.contains("vivo") || manu.contains("iqoo");
            if (brandOk) {
                String osName = getProp("ro.vivo.os.name");
                String osVer = getProp("ro.vivo.os.version");
                String vVer = getProp("ro.vivo.version");
                ok = (osName != null && osName.length() > 0)
                        || (osVer != null && osVer.length() > 0)
                        || (vVer != null && vVer.length() > 0);
            }
        } catch (Throwable ignored) {
            ok = false;
        }
        sIsVivo = Boolean.valueOf(ok);
        Log.i(TAG, "vivo bridge active=" + ok);
        return ok;
    }

    /** ColorOS lyricInfo JSON -> standard LRC with 2-digit centiseconds (vivo parser fix). */
    private static String normalizeLrcFromLyricJson(String json) {
        if (json == null || json.length() == 0) return "";
        try {
            String body = json;
            if (json.trim().startsWith("{")) {
                JSONObject obj = new JSONObject(json);
                if (obj.optBoolean("noLyric", false)) return "";
                body = obj.optString("lyric", "");
            }
            if (body == null) return "";
            Matcher m = LRC_TS.matcher(body);
            StringBuffer sb = new StringBuffer();
            while (m.find()) {
                long min = Long.parseLong(m.group(1));
                long sec = Long.parseLong(m.group(2));
                String frac = m.group(3);
                long ms = 0L;
                if (frac != null) {
                    ms = Long.parseLong(frac);
                    if (frac.length() == 1) ms *= 100L;
                    else if (frac.length() == 2) ms *= 10L;
                }
                long cs = (ms / 10L) % 100L;
                String rep = String.format(Locale.US, "[%02d:%02d.%02d]", min, sec, cs);
                m.appendReplacement(sb, Matcher.quoteReplacement(rep));
            }
            m.appendTail(sb);
            String out = sb.toString();
            if (out.length() > 60000) out = out.substring(0, 60000);
            return out;
        } catch (Throwable t) {
            return "";
        }
    }

    private static String extractLrc(MediaMetadata md) {
        if (md == null) return "";
        try {
            String raw = md.getString("lyricInfo");
            if (raw != null && raw.length() > 0) {
                String lrc = normalizeLrcFromLyricJson(raw);
                if (lrc.length() > 0) {
                    sLrcCache = lrc;
                    String title = md.getString(MediaMetadata.METADATA_KEY_TITLE);
                    sLrcTitle = title != null ? title : "";
                    return lrc;
                }
            }
            String std = md.getString("android.media.metadata.LYRIC");
            if (std == null || std.length() == 0) std = md.getString("lyric");
            if (std != null && std.length() > 0) {
                String lrc = normalizeLrcFromLyricJson(std);
                if (lrc.length() > 0) {
                    sLrcCache = lrc;
                    return lrc;
                }
            }
        } catch (Throwable ignored) {
        }
        String curTitle = md != null ? md.getString(MediaMetadata.METADATA_KEY_TITLE) : null;
        if (sLrcCache.length() > 0 && (curTitle == null || sLrcTitle.length() == 0 || curTitle.equals(sLrcTitle))) {
            return sLrcCache;
        }
        return "";
    }

    private static boolean favFromMeta(MediaMetadata md) {
        try {
            if (md != null) {
                Rating r = md.getRating(MediaMetadata.METADATA_KEY_USER_RATING);
                if (r != null && r.getRatingStyle() == Rating.RATING_HEART) {
                    return r.hasHeart();
                }
            }
        } catch (Throwable ignored) {
        }
        return sFav;
    }

    public static MediaMetadata enrichMetadata(MediaMetadata md) {
        if (!isVivo() || md == null) return md;
        try {
            String lrc = extractLrc(md);
            sFav = favFromMeta(md);
            MediaMetadata.Builder b = new MediaMetadata.Builder(md);
            if (lrc.length() > 0) {
                b.putString("android.media.metadata.LYRIC", lrc);
                b.putString("lyric", lrc);
            }
            return b.build();
        } catch (Throwable t) {
            Log.w(TAG, "enrichMetadata failed", t);
            return md;
        }
    }

    public static void onLyricJson(String lyricJson) {
        if (!isVivo() || lyricJson == null) return;
        try {
            String lrc = normalizeLrcFromLyricJson(lyricJson);
            if (lrc.length() > 0) {
                sLrcCache = lrc;
                MediaSession s = sSession;
                if (s != null) {
                    sMain.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            if (!isVivo()) return;
                            publishExtras(sSession, null, false);
                        }
                    }, 250L);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    public static void onMetaUpdated(MediaSession session, MediaMetadata meta) {
        if (!isVivo() || session == null || meta == null) return;
        try {
            sSession = session;
            sFav = favFromMeta(meta);
            publishExtras(session, meta, false);
        } catch (Throwable t) {
            Log.w(TAG, "onMetaUpdated failed", t);
        }
    }

    private static void publishExtras(MediaSession session, MediaMetadata meta, boolean force) {
        if (!isVivo() || session == null) return;
        try {
            if (meta == null) {
                try {
                    meta = session.getController().getMetadata();
                } catch (Throwable ignored) {
                }
            }
            String title = meta != null ? meta.getString(MediaMetadata.METADATA_KEY_TITLE) : "";
            if (title == null) title = "";
            String artist = meta != null ? meta.getString(MediaMetadata.METADATA_KEY_ARTIST) : "";
            if (artist == null) artist = "";
            String id = meta != null ? meta.getString(MediaMetadata.METADATA_KEY_MEDIA_ID) : null;
            if (id == null || id.length() == 0) id = meta != null ? meta.getString(MediaMetadata.METADATA_KEY_MEDIA_URI) : null;
            if (id == null || id.length() == 0) id = title + " - " + artist;
            String lrc = extractLrc(meta);
            String sig = id + "|" + title + "|" + sFav + "|" + lrc.length() + "|" + lrc.hashCode();
            if (!force && sig.equals(sLastSig)) return;
            sLastSig = sig;

            Bundle out = new Bundle();
            out.putString("ofm.song_id", id);
            out.putString("ofm.title", title);
            out.putBoolean("ofm.favorite", sFav);
            out.putString("ofm.lrc", lrc);
            out.putLong("ofm.seq", sSeq.incrementAndGet());
            session.setExtras(out);
        } catch (Throwable t) {
            Log.w(TAG, "publishExtras failed", t);
        }
    }

    public static void onPlaybackUpdated(MediaSession session, PlaybackState state) {
        if (!isVivo() || session == null) return;
        try {
            sSession = session;
            if (state != null) {
                List<PlaybackState.CustomAction> actions = state.getCustomActions();
                boolean hasFavIdAction = false;
                boolean hasBridgeAction = false;
                boolean labelSaysLiked = false;
                String nativeFav = "";
                if (actions != null) {
                    for (PlaybackState.CustomAction ca : actions) {
                        if (ca == null || ca.getAction() == null) continue;
                        String aid = ca.getAction();
                        String al = lower(aid);
                        CharSequence cs = ca.getName();
                        String label = cs != null ? cs.toString() : "";
                        if (al.contains("favorite") || al.contains("like")) {
                            hasFavIdAction = true;
                        }
                        if (aid.equals(BRIDGE_FAV_ACTION)) hasBridgeAction = true;
                        if (nativeFav.length() == 0 && !aid.equals(BRIDGE_FAV_ACTION) && !aid.equals(BRIDGE_FAV_ALT)) {
                            if (al.contains("favorite") || al.contains("like") || label.contains("喜欢") || label.contains("收藏")) {
                                nativeFav = aid;
                            }
                        }
                        if (label.contains("取消喜欢") || label.contains("取消收藏") || al.contains("unfavorite")) {
                            labelSaysLiked = true;
                        }
                    }
                }
                if (nativeFav.length() > 0) sFavActionId = nativeFav;
                sFav = labelSaysLiked || sFav;

                if (!hasBridgeAction && !hasFavIdAction) {
                    PlaybackState.Builder b = new PlaybackState.Builder(state);
                    String label = sFav ? "取消喜欢" : "喜欢";
                    b.addCustomAction(new PlaybackState.CustomAction.Builder(BRIDGE_FAV_ACTION, label, android.R.drawable.btn_star_big_on).build());
                    session.setPlaybackState(b.build());
                }
            }
            publishExtras(session, null, false);
        } catch (Throwable t) {
            Log.w(TAG, "onPlaybackUpdated failed", t);
        }
    }

    private static String findNativeFavActionId(MediaSession s) {
        try {
            PlaybackState ps = s.getController().getPlaybackState();
            List<PlaybackState.CustomAction> list = ps != null ? ps.getCustomActions() : null;
            if (list != null) {
                for (PlaybackState.CustomAction ca : list) {
                    if (ca == null || ca.getAction() == null) continue;
                    String aid = ca.getAction();
                    if (aid.equals(BRIDGE_FAV_ACTION) || aid.equals(BRIDGE_FAV_ALT)) continue;
                    String al = lower(aid);
                    CharSequence cs = ca.getName();
                    String label = cs != null ? cs.toString() : "";
                    if (al.contains("favorite") || al.contains("like") || label.contains("喜欢") || label.contains("收藏")) {
                        return aid;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return sFavActionId.length() > 0 ? sFavActionId : APP_NOTIF_FAV;
    }

    public static boolean onCustomAction(String action, Bundle args) {
        if (!isVivo() || action == null) return false;
        try {
            if (REQ_LRC_ACTION.equals(action)) {
                publishExtras(sSession, null, true);
                return false;
            }
            if (BRIDGE_FAV_ACTION.equals(action) || BRIDGE_FAV_ALT.equals(action)) {
                final MediaSession s = sSession;
                if (s != null) {
                    String target = findNativeFavActionId(s);
                    if (!BRIDGE_FAV_ACTION.equals(target) && !BRIDGE_FAV_ALT.equals(target)) {
                        s.getController().getTransportControls().sendCustomAction(target, null);
                    }
                    sFav = !sFav;
                    publishExtras(s, null, true);
                    sMain.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            if (!isVivo()) return;
                            publishExtras(sSession, null, true);
                        }
                    }, 500L);
                }
                return true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "onCustomAction failed", t);
        }
        return false;
    }
}
