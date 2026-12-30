package aurabuyfix;

import java.util.LinkedHashMap;
import java.util.Map;

public class LyricHttpCache {
    private static final int MAX_ENTRIES = 64;
    private static final long TTL_MS = 10L * 60L * 1000L;
    private static final Map<String, Object[]> CACHE = new LinkedHashMap<String, Object[]>(64, 0.75f, true) {
        @Override protected boolean removeEldestEntry(Map.Entry<String, Object[]> eldest) {
            return size() > MAX_ENTRIES;
        }
    };

    public static String get(String url) {
        if (url == null || url.length() == 0) return null;
        long now = System.currentTimeMillis();
        synchronized (CACHE) {
            Object[] e = CACHE.get(url);
            if (e != null) {
                long t = ((Long) e[0]).longValue();
                String body = (String) e[1];
                if (body != null && now - t < TTL_MS) return body;
                CACHE.remove(url);
            }
        }
        String disk = LyricDiskCache.get(url);
        if (disk != null && LyricDiskCache.isCacheable(disk)) {
            synchronized (CACHE) { CACHE.put(url, new Object[]{Long.valueOf(now), disk}); }
            LyricDiskCache.clearNeg(url);
            return disk;
        }
        return null;
    }

    public static void put(String url, String body) {
        if (url == null || url.length() == 0) return;
        if (!LyricDiskCache.isCacheable(body)) return;
        synchronized (CACHE) { CACHE.put(url, new Object[]{Long.valueOf(System.currentTimeMillis()), body}); }
        LyricDiskCache.clearNeg(url);
        LyricDiskCache.putAsync(url, body);
    }

    public static void clearAll() {
        synchronized (CACHE) { CACHE.clear(); }
        LyricDiskCache.clearAllAsync();
    }
}
