package aurabuyfix;

import android.net.Uri;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public final class TrafficSaver {
    private static final ConcurrentHashMap<String, Long> RECENT_PATH = new ConcurrentHashMap<String, Long>();
    private static volatile Field fCache = null;
    private static volatile Method mOnStream = null;
    private static volatile boolean sReflTried = false;

    private TrafficSaver() {}

    private static void ensureRefl() {
        if (sReflTried) return;
        sReflTried = true;
        try {
            Class<?> c = Class.forName("aurabuyfix.StreamHeadProbe");
            fCache = c.getDeclaredField("CACHE");
            fCache.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            Class<?> c = Class.forName("aurabuyfix.StreamHeadProbe");
            mOnStream = c.getMethod("onStreamUri", Uri.class);
        } catch (Throwable ignored) {}
    }

    public static void onStreamUri(Uri uri) {
        try {
            if (uri == null) return;
            String full = uri.toString();
            if (full == null || !(full.startsWith("http://") || full.startsWith("https://"))) return;
            ensureRefl();

            // Avoid probing same audio path repeatedly when signed URL query changes (15 min window)
            String pathKey = canonKey(uri);
            long now = System.currentTimeMillis();
            if (pathKey.length() > 0) {
                Long last = RECENT_PATH.get(pathKey);
                if (last != null && now - last.longValue() < 15 * 60_000L) {
                    // Already probed this path recently: propagate existing cached result to new signed URL key
                    try {
                        Object cv = fCache != null ? fCache.get(null) : null;
                        if (cv instanceof ConcurrentHashMap) {
                            ConcurrentHashMap<?, ?> cache = (ConcurrentHashMap<?, ?>) cv;
                            if (!cache.containsKey(full)) {
                                for (Map.Entry<?, ?> en : cache.entrySet()) {
                                    Object k = en.getKey();
                                    if (k instanceof String && canonStr((String) k).equals(pathKey)) {
                                        ((ConcurrentHashMap<Object, Object>) cache).putIfAbsent(full, en.getValue());
                                        break;
                                    }
                                }
                            }
                        }
                    } catch (Throwable ignored) {}
                    return;
                }
            }

            // Trim our own maps & probe cache bounds to avoid long-session heap growth
            if (RECENT_PATH.size() > 150) RECENT_PATH.clear();
            if (pathKey.length() > 0) RECENT_PATH.put(pathKey, Long.valueOf(now));
            trimProbeCache();

            if (mOnStream != null) {
                mOnStream.invoke(null, uri);
            }
        } catch (Throwable t) {
            // Fallback to direct original call on any unexpected error
            try {
                Class<?> c = Class.forName("aurabuyfix.StreamHeadProbe");
                c.getMethod("onStreamUri", Uri.class).invoke(null, uri);
            } catch (Throwable ignored) {}
        }
    }

    @SuppressWarnings("unchecked")
    private static void trimProbeCache() {
        try {
            Object cv = fCache != null ? fCache.get(null) : null;
            if (cv instanceof ConcurrentHashMap) {
                ConcurrentHashMap<Object, Object> c = (ConcurrentHashMap<Object, Object>) cv;
                if (c.size() > 180) {
                    int n = 0;
                    for (Object k : c.keySet()) {
                        c.remove(k);
                        if (++n >= 60) break;
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static String canonKey(Uri u) {
        try {
            String scheme = u.getScheme();
            String host = u.getHost();
            String path = u.getPath();
            if (host == null) return "";
            return (scheme != null ? scheme : "https") + "://" + host + (path != null ? path : "");
        } catch (Throwable t) { return ""; }
    }

    private static String canonStr(String url) {
        try {
            Uri u = Uri.parse(url);
            return canonKey(u);
        } catch (Throwable t) { return ""; }
    }
}
