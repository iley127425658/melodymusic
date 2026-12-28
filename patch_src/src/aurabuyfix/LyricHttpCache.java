package aurabuyfix;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Short-lived in-memory response cache for lyric HTTP requests (10 minutes TTL, max 64 entries).
 * Eliminates duplicate Kugou/MC lyric HTTP requests for the same search/download URL during playback.
 */
public final class LyricHttpCache {
    private LyricHttpCache() {}

    private static final long TTL_MS = 10L * 60L * 1000L;
    private static final int MAX_ENTRIES = 64;

    private static final Map<String, Object[]> CACHE = new LinkedHashMap<String, Object[]>(64, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, Object[]> eldest) {
            return size() > MAX_ENTRIES;
        }
    };

    public static String get(String url) {
        try {
            if (url == null || url.length() == 0) return null;
            synchronized (CACHE) {
                Object[] e = CACHE.get(url);
                if (e == null) return null;
                long ts = (Long) e[0];
                if (System.currentTimeMillis() - ts > TTL_MS) {
                    CACHE.remove(url);
                    return null;
                }
                String body = (String) e[1];
                return (body != null && body.length() > 0) ? body : null;
            }
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void put(String url, String body) {
        try {
            if (url == null || url.length() == 0 || body == null || body.length() == 0 || body.length() > 2097152) return;
            synchronized (CACHE) {
                CACHE.put(url, new Object[]{Long.valueOf(System.currentTimeMillis()), body});
            }
        } catch (Throwable ignored) {}
    }
}
