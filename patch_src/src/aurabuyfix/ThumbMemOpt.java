package aurabuyfix;

import android.graphics.Bitmap;
import android.util.LruCache;

public final class ThumbMemOpt {
    public static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(computeMaxKb()) {
        @Override protected int sizeOf(String key, Bitmap value) {
            if (value == null || value.isRecycled()) return 0;
            int bytes;
            try { bytes = value.getAllocationByteCount(); } catch (Throwable t) { bytes = value.getWidth() * value.getHeight() * 4; }
            return Math.max(1, (bytes + 1023) / 1024);
        }
    };

    private ThumbMemOpt() {}

    private static int computeMaxKb() {
        long heap = Runtime.getRuntime().maxMemory();
        long lim = Math.min(heap / 8L, 64L * 1024L * 1024L);
        if (lim < 8L * 1024L * 1024L) lim = 8L * 1024L * 1024L;
        return (int) (lim / 1024L);
    }

    public static void putThumb(String key, Bitmap bmp, int maxEdgePx) {
        if (key == null || bmp == null || bmp.isRecycled()) return;
        CACHE.put(key, downsample(bmp, maxEdgePx > 0 ? maxEdgePx : 512));
    }

    public static Bitmap getThumb(String key) {
        Bitmap b = CACHE.get(key);
        return (b != null && !b.isRecycled()) ? b : null;
    }

    public static Bitmap downsample(Bitmap src, int maxEdge) {
        if (src == null || src.isRecycled()) return src;
        int w = src.getWidth(), h = src.getHeight(), m = Math.max(w, h);
        if (m <= maxEdge) return src;
        float scale = maxEdge / (float) m;
        int nw = Math.max(1, Math.round(w * scale)), nh = Math.max(1, Math.round(h * scale));
        try { return Bitmap.createScaledBitmap(src, nw, nh, true); } catch (Throwable t) { return src; }
    }

    public static void clear() { try { CACHE.evictAll(); } catch (Throwable ignored) {} }
}
