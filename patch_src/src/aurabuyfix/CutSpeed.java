package aurabuyfix;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;

import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.net.HttpURLConnection;
import java.net.URL;

/** Cover prefetch after track transition; stale tasks are discarded on rapid skipping. */
public final class CutSpeed {
    private static final Object LOCK = new Object();
    private static volatile long sCutSeq = 0L;

    private CutSpeed() {}

    public static void onTransition(int reason, Object mediaItem) {
        try {
            final long seq;
            synchronized (LOCK) {
                sCutSeq++;
                seq = sCutSeq;
            }
            HubEnv.io().execute(new Runnable() {
                @Override public void run() {
                    try {
                        Thread.sleep(320L);
                        if (seq != sCutSeq || !prefetchEnabled()) return;
                        prefetchNextCover(seq);
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static boolean prefetchEnabled() {
        try { return HubEnv.prefBool("cut_prefetch_enabled", true); } catch (Throwable t) { return true; }
    }

    private static boolean isWeakNetwork() {
        try {
            Context c = HubEnv.appContext();
            if (c == null) return false;
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            NetworkInfo ni = cm == null ? null : cm.getActiveNetworkInfo();
            if (ni == null || !ni.isConnected()) return true;
            int t = ni.getType();
            return t != ConnectivityManager.TYPE_WIFI && t != ConnectivityManager.TYPE_ETHERNET;
        } catch (Throwable ignored) { return false; }
    }

    private static void prefetchNextCover(long seq) {
        try {
            Class<?> psCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
            Field hf = psCls.getDeclaredField("H0");
            hf.setAccessible(true);
            Object svc = hf.get(null);
            if (svc == null) return;
            Field uf = svc.getClass().getDeclaredField("u");
            uf.setAccessible(true);
            Object u = uf.get(svc);
            if (u == null) return;
            int n = ((Integer) u.getClass().getMethod("P0").invoke(u)).intValue();
            if (n <= 1) return;
            int cur = ((Integer) u.getClass().getMethod("n0").invoke(u)).intValue();
            if (cur < 0 || cur >= n) cur = 0;
            int ahead = isWeakNetwork() ? 1 : 2;
            for (int k = 1; k <= ahead; k++) {
                if (seq != sCutSeq) return;
                int idx = (cur + k) % n;
                Object item = u.getClass().getMethod("N0", int.class).invoke(u, Integer.valueOf(idx));
                String artUrl = findArtworkUrl(item);
                if (artUrl != null && artUrl.startsWith("http")) prefetchImage(artUrl);
            }
        } catch (Throwable ignored) {}
    }

    private static String findArtworkUrl(Object obj) {
        if (obj == null) return null;
        try {
            Class<?> c = obj.getClass();
            for (Field f : c.getFields()) {
                if (f.getType() == String.class) {
                    String n = f.getName().toLowerCase();
                    if (n.contains("art") || n.contains("img") || n.contains("pic") || n.contains("cover")) {
                        Object v = f.get(obj);
                        if (v instanceof String && ((String) v).startsWith("http")) return (String) v;
                    }
                }
            }
            for (Field f : c.getFields()) {
                Object v = f.get(obj);
                if (v != null && v != obj) {
                    String s = v.toString();
                    if (s != null && s.startsWith("http") && (s.contains("image") || s.contains("pic") || s.contains("cover") || s.contains("album"))) {
                        return s;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static void prefetchImage(String urlStr) {
        try {
            Context ctx = HubEnv.appContext();
            if (ctx == null) return;
            File dir = new File(ctx.getCacheDir(), "cut_prefetch");
            if (!dir.exists()) dir.mkdirs();
            String name = Integer.toHexString(urlStr.hashCode()) + ".img";
            File out = new File(dir, name);
            if (out.exists() && out.length() > 0) return;
            HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(2500);
            conn.setReadTimeout(3500);
            conn.setInstanceFollowRedirects(true);
            try {
                if (conn.getResponseCode() != 200) return;
                File tmp = new File(dir, name + ".tmp");
                FileOutputStream fos = new FileOutputStream(tmp);
                try {
                    byte[] buf = new byte[8192];
                    int r;
                    long total = 0;
                    while ((r = conn.getInputStream().read(buf)) != -1) {
                        total += r;
                        if (total > 6 * 1024 * 1024) break;
                        fos.write(buf, 0, r);
                    }
                } finally { fos.close(); }
                if (tmp.length() > 0) {
                    out.delete();
                    tmp.renameTo(out);
                } else tmp.delete();
                File[] all = dir.listFiles();
                if (all != null && all.length > 32) {
                    for (int i = 0; i < all.length - 32; i++) { try { all[i].delete(); } catch (Throwable ignored) {} }
                }
            } finally { conn.disconnect(); }
        } catch (Throwable ignored) {}
    }
}
