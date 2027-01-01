package aurabuyfix;

import android.content.Context;
import android.net.Uri;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Pre-probe healer for Kugou smart-swap candidates. Runs synchronously at the very entry of
 * PlaybackService.m(PlaybackService, MediaItem) BEFORE any state read and BEFORE CloudResolve timer.
 * All context comes from method parameters or Android parameter types; never blocks on network.
 */
public final class KugouHeal {
    private static final Map<String, Long> sClearedKeys = new ConcurrentHashMap<String, Long>();
    private static volatile long sLastWarmPortLog = 0L;

    private KugouHeal() {}

    public static void beforeProbe(Object svc, Object mediaItem) {
        try {
            if (svc == null || mediaItem == null) return;
            Object b = readField(mediaItem, "b");
            if (b == null) return;
            Object uObj = readField(b, "a");
            if (!(uObj instanceof Uri)) return;
            Uri uri = (Uri) uObj;
            String scheme = uri.getScheme();
            if (!"aura".equals(scheme) || !"kugou".equals(uri.getHost())) return;

            Context ctx = (Context) svc.getClass().getMethod("getApplicationContext").invoke(svc);
            String hash = uri.getLastPathSegment();
            if (hash == null || hash.length() == 0) return;

            // 1) Pre-warm local Kugou server (vb3.l()) OUTSIDE the probe timeout budget.
            try {
                Object app = svc.getClass().getMethod("getApplication").invoke(svc);
                Object vb3 = app.getClass().getMethod("n").invoke(app);
                Object port = vb3.getClass().getMethod("l").invoke(vb3);
                long now = System.currentTimeMillis();
                if (now - sLastWarmPortLog > 10000L) {
                    sLastWarmPortLog = now;
                    Log.i("KugouHeal", "warm kugou local server port=" + port + " hash=" + hash);
                }
            } catch (Throwable tWarm) {
                Log.w("KugouHeal", "warm err " + tWarm);
            }

            // 2) Clear in-memory negative cache (z0) entries for this hash and Kugou breaker (A0).
            try {
                Field fA0 = svc.getClass().getField("A0");
                fA0.setLong(svc, 0L);
            } catch (Throwable ignored) {}
            try {
                Object z0 = svc.getClass().getField("z0").get(svc);
                if (z0 instanceof Map) {
                    Map<?, ?> zm = (Map<?, ?>) z0;
                    String prefix = hash + "|";
                    Object[] keys = zm.keySet().toArray();
                    for (Object k : keys) {
                        if (k != null && k.toString().startsWith(prefix)) {
                            zm.remove(k);
                        }
                    }
                }
            } catch (Throwable ignored) {}

            // 3) Compute exact cacheKey via PlaybackService.P(uri) -> fa5.d, then clear stale trial flags & disk clip.
            Method mP = svc.getClass().getMethod("P", Uri.class);
            Object fa5 = mP.invoke(svc, uri);
            if (fa5 != null) {
                String key = null;
                try { key = (String) readField(fa5, "d"); } catch (Throwable ignored) {}
                if (key != null && key.length() > 0) {
                    Long last = sClearedKeys.get(key);
                    long now = System.currentTimeMillis();
                    if (last == null || now - last.longValue() > 20000L) {
                        if (sClearedKeys.size() > 256) sClearedKeys.clear();
                        sClearedKeys.put(key, Long.valueOf(now));
                        // Evict possibly cached 30s clip BEFORE clearing trial flags (same qf6 cache used by PS.m).
                        try {
                            Object r95Inst = readStaticField("r95", "a");
                            if (r95Inst != null) {
                                Object qf6 = r95Inst.getClass().getMethod("c", Context.class).invoke(r95Inst, ctx);
                                if (qf6 != null) {
                                    Method mL = qf6.getClass().getMethod("l", String.class);
                                    mL.invoke(qf6, key);
                                    try {
                                        Class<?> cSCK = Class.forName("aurabuyfix.StreamCacheKey");
                                        Object ck = cSCK.getMethod("canon", String.class).invoke(null, key);
                                        if (ck instanceof String && !ck.equals(key)) mL.invoke(qf6, ck);
                                    } catch (Throwable ignored2) {}
                                }
                            }
                        } catch (Throwable ignored) {}
                        ClassLoader cl = KugouHeal.class.getClassLoader();
                        Class<?> cR95 = Class.forName("r95", true, cl);
                        Method mClearTrial = cR95.getMethod("a", Context.class, String.class);
                        Method mClearInfo = cR95.getMethod("j", Context.class, String.class);
                        mClearTrial.invoke(null, ctx, key);
                        mClearInfo.invoke(null, ctx, key);
                        Log.i("KugouHeal", "cleared stale trial/neg cache for kugou#" + hash + " key=" + key);
                    }
                }
            }
        } catch (Throwable t) {
            Log.w("KugouHeal", "beforeProbe skip: " + t);
        }
    }

    private static Object readField(Object obj, String name) {
        try {
            Field f = obj.getClass().getField(name);
            return f.get(obj);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Object readStaticField(String clsName, String field) {
        try {
            Class<?> c = Class.forName(clsName, true, KugouHeal.class.getClassLoader());
            Field f = c.getField(field);
            return f.get(null);
        } catch (Throwable t) {
            return null;
        }
    }

}
