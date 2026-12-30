package aurabuyfix;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;

import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Collections;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * A1: real next-track audio preheating + existing cover prefetch.
 * Audio preheat reads through the host's own jf1 DataSource.Factory (backed by qf6 disk cache and
 * aura:// stream resolution), so resolved URLs land in the stream cache and initial audio bytes land
 * in the on-disk media cache. Rapid track cuts invalidate older jobs immediately via sCutSeq.
 */
public final class CutSpeed {
    private static final Object LOCK = new Object();
    private static volatile long sCutSeq = 0L;
    private static ExecutorService sAudioPool = null;
    private static Method sJf1Open, sLf1Open, sLf1Close, sGf1Read;
    private static Constructor<?> sSf1Ctor;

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
            if (sAudioPool == null) {
                synchronized (LOCK) {
                    if (sAudioPool == null) sAudioPool = Executors.newSingleThreadExecutor();
                }
            }
            sAudioPool.execute(new Runnable() {
                @Override public void run() {
                    try {
                        Thread.sleep(1200L);
                        if (seq != sCutSeq || !prefetchEnabled()) return;
                        preheatNextAudio(seq);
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

    private static Object getPlaybackService() throws Throwable {
        Class<?> psCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
        Field hf = psCls.getDeclaredField("H0");
        hf.setAccessible(true);
        return hf.get(null);
    }

    private static void preheatNextAudio(long seq) {
        Object ds = null;
        try {
            Object svc = getPlaybackService();
            if (svc == null || seq != sCutSeq) return;

            // Locate jf1 DataSource.Factory (host field v0; fallback by interface type name).
            Object factory = null;
            try {
                Field vf = svc.getClass().getDeclaredField("v0");
                vf.setAccessible(true);
                Object o = vf.get(svc);
                if (o != null && Class.forName("jf1").isInstance(o)) factory = o;
            } catch (Throwable ignored) {}
            if (factory == null) {
                for (Field f : svc.getClass().getDeclaredFields()) {
                    try {
                        if (f.getType().getName().equals("jf1")) {
                            f.setAccessible(true);
                            Object o = f.get(svc);
                            if (o != null) { factory = o; break; }
                        }
                    } catch (Throwable ignored) {}
                }
            }
            if (factory == null) return;

            Field uf = svc.getClass().getDeclaredField("u");
            uf.setAccessible(true);
            Object u = uf.get(svc);
            if (u == null) return;
            int n = ((Integer) u.getClass().getMethod("P0").invoke(u)).intValue();
            if (n <= 1) return;
            int cur = ((Integer) u.getClass().getMethod("n0").invoke(u)).intValue();
            if (cur < 0 || cur >= n) cur = 0;

            boolean weak = isWeakNetwork();
            int items = weak ? 1 : 2;
            ensureAudioMethods();

            for (int k = 1; k <= items; k++) {
                if (seq != sCutSeq) return;
                int idx = (cur + k) % n;
                Object item = u.getClass().getMethod("N0", int.class).invoke(u, Integer.valueOf(idx));
                if (item == null) continue;
                Field bf = item.getClass().getField("b");
                Object o94 = bf.get(item);
                if (o94 == null) continue;
                Field uf2 = o94.getClass().getField("a");
                Object uo = uf2.get(o94);
                if (!(uo instanceof Uri)) continue;
                Uri uri = (Uri) uo;
                long targetBytes = weak ? (24L * 1024L) : (k == 1 ? (768L * 1024L) : (256L * 1024L));
                ds = sJf1Open.invoke(factory);
                if (ds == null) continue;
                Object req = sSf1Ctor.newInstance(uri, Long.valueOf(0L), Integer.valueOf(1), null,
                        Collections.EMPTY_MAP, Long.valueOf(-1L), Long.valueOf(0L), null, Integer.valueOf(0));
                try {
                    sLf1Open.invoke(ds, req);
                } catch (Throwable openFail) {
                    try { sLf1Close.invoke(ds); } catch (Throwable ignored) {}
                    ds = null;
                    continue;
                }
                byte[] buf = new byte[65536];
                long total = 0L;
                while (total < targetBytes && seq == sCutSeq) {
                    Object r = sGf1Read.invoke(ds, buf, Integer.valueOf(0), Integer.valueOf(buf.length));
                    int nr = r instanceof Integer ? ((Integer) r).intValue() : -1;
                    if (nr <= 0) break;
                    total += nr;
                    if (weak) break; // mobile/weak network: resolve + first block only, do not burn traffic
                }
                try { sLf1Close.invoke(ds); } catch (Throwable ignored) {}
                ds = null;
            }
        } catch (Throwable ignored) {
            if (ds != null) {
                try { sLf1Close.invoke(ds); } catch (Throwable ignored2) {}
            }
        }
    }

    private static synchronized void ensureAudioMethods() throws Exception {
        if (sJf1Open != null && sSf1Ctor != null) return;
        sJf1Open = Class.forName("jf1").getMethod("y");
        sLf1Open = Class.forName("lf1").getMethod("b", Class.forName("sf1"));
        sLf1Close = Class.forName("lf1").getMethod("close");
        sGf1Read = Class.forName("gf1").getMethod("read", byte[].class, int.class, int.class);
        sSf1Ctor = Class.forName("sf1").getConstructor(Uri.class, long.class, int.class, byte[].class,
                Map.class, long.class, long.class, String.class, int.class);
    }

    private static void prefetchNextCover(long seq) {
        try {
            Object svc = getPlaybackService();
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
