package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

public final class PageReqCache {
    private static final long POS_TTL = 3L * 60L * 1000L;
    private static final long NEG_TTL = 30L * 1000L;
    private static final int MAX_ENTRIES = 64;

    private static class Entry {
        final org.json.JSONObject json;
        final long time;
        final boolean neg;
        Entry(org.json.JSONObject o, long t, boolean n) { json = o; time = t; neg = n; }
    }

    private static final LinkedHashMap<String, Entry> CACHE = new LinkedHashMap<String, Entry>(32, 0.75f, true);
    private static final ConcurrentHashMap<String, FutureTask<org.json.JSONObject>> INFLIGHT = new ConcurrentHashMap<>();
    private static Method mTOrig;
    private static String sLastFingerprint = "";
    private static long sFpCheckedAt = 0L;

    private PageReqCache() {}

    private static Method origMethod() {
        if (mTOrig != null) return mTOrig;
        try {
            mTOrig = Class.forName("hq4").getDeclaredMethod("TOrig", String.class, Map.class, boolean.class);
            mTOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        return mTOrig;
    }

    private static boolean cacheableEndpoint(String ep) {
        if (ep == null || ep.length() == 0) return false;
        String e = ep.toLowerCase(Locale.US);
        if (e.contains("lyric") || e.contains("user/playlist") || e.contains("likelist") || e.contains("collect")) return false;
        return e.startsWith("recommend/") || e.startsWith("personalized/") || e.startsWith("banner")
                || e.startsWith("homepage/") || e.contains("personal_fm") || e.startsWith("toplist/");
    }

    private static String sortedParams(Map<?, ?> params) {
        if (params == null || params.isEmpty()) return "";
        try {
            Map<String, Object> m = new TreeMap<>();
            for (Map.Entry<?, ?> en : params.entrySet()) m.put(String.valueOf(en.getKey()), en.getValue());
            return m.toString();
        } catch (Throwable ignored) { return String.valueOf(params); }
    }

    private static String fingerprint() {
        long now = System.currentTimeMillis();
        if (now - sFpCheckedAt < 2000L && !sLastFingerprint.isEmpty()) return sLastFingerprint;
        sFpCheckedAt = now;
        StringBuilder sb = new StringBuilder();
        try {
            Context ctx = MotionFx.appContext();
            if (ctx != null) {
                SharedPreferences sp = ctx.getSharedPreferences("aura.settings", 0);
                for (Map.Entry<String, ?> e : sp.getAll().entrySet()) {
                    String k = e.getKey().toLowerCase(Locale.US);
                    if (k.contains("cookie") || k.contains("token") || k.contains("uin") || k.contains("uid")
                            || k.contains("account") || k.contains("login") || k.equals("cloudsource")) {
                        sb.append(e.getKey()).append('=').append(String.valueOf(e.getValue())).append(';');
                    }
                }
            }
        } catch (Throwable ignored) {}
        String raw = sb.toString();
        String fp;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] b = md.digest(raw.getBytes("UTF-8"));
            StringBuilder h = new StringBuilder(16);
            for (int i = 0; i < 8; i++) h.append(String.format(Locale.US, "%02x", b[i] & 0xff));
            fp = h.toString();
        } catch (Throwable t) { fp = String.valueOf(raw.hashCode()); }
        if (!sLastFingerprint.isEmpty() && !sLastFingerprint.equals(fp)) clearAll();
        sLastFingerprint = fp;
        return fp;
    }

    private static boolean isFailure(org.json.JSONObject j) {
        if (j == null || j.length() == 0) return true;
        try {
            if (j.has("code")) {
                int c = j.optInt("code", 200);
                if (c == 0 || (c >= 200 && c < 300)) return false;
                return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static org.json.JSONObject copyOf(org.json.JSONObject j) {
        if (j == null) return null;
        try { return new org.json.JSONObject(j.toString()); } catch (Throwable t) { return j; }
    }

    public static org.json.JSONObject getHq4(final Object repo, final String ep, final Map params, final boolean flag) {
        Method m = origMethod();
        if (!cacheableEndpoint(ep)) return callOrig(m, repo, ep, params, flag);

        String fp = fingerprint();
        String key = ep + "|" + flag + "|" + sortedParams(params) + "|" + fp;
        long now = System.currentTimeMillis();

        synchronized (CACHE) {
            Entry e = CACHE.get(key);
            if (e != null) {
                long ttl = e.neg ? NEG_TTL : POS_TTL;
                if (now - e.time < ttl) return copyOf(e.json);
                CACHE.remove(key);
            }
        }

        FutureTask<org.json.JSONObject> task = new FutureTask<>(new Callable<org.json.JSONObject>() {
            @Override public org.json.JSONObject call() {
                return callOrig(origMethod(), repo, ep, params, flag);
            }
        });
        FutureTask<org.json.JSONObject> existing = INFLIGHT.putIfAbsent(key, task);
        boolean creator = existing == null;
        FutureTask<org.json.JSONObject> use = creator ? task : existing;
        if (creator) task.run();

        org.json.JSONObject result = null;
        try { result = use.get(25L, TimeUnit.SECONDS); } catch (Throwable ignored) { result = new org.json.JSONObject(); }
        finally { if (creator) INFLIGHT.remove(key, task); }

        synchronized (CACHE) {
            while (CACHE.size() >= MAX_ENTRIES) {
                String eldest = CACHE.keySet().iterator().next();
                CACHE.remove(eldest);
            }
            CACHE.put(key, new Entry(copyOf(result), System.currentTimeMillis(), isFailure(result)));
        }
        return result;
    }

    private static org.json.JSONObject callOrig(Method m, Object repo, String ep, Map params, boolean flag) {
        if (m == null || repo == null) return new org.json.JSONObject();
        try {
            Object r = m.invoke(repo, ep, params, flag);
            return r instanceof org.json.JSONObject ? (org.json.JSONObject) r : new org.json.JSONObject();
        } catch (Throwable t) {
            return new org.json.JSONObject();
        }
    }

    public static void onManualRefresh() { synchronized (CACHE) { CACHE.clear(); } }
    public static void clearAll() { synchronized (CACHE) { CACHE.clear(); } INFLIGHT.clear(); }
}
