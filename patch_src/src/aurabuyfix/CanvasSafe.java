package aurabuyfix;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Safe wrapper around Compose AndroidCanvas bitmap drawing.
 * Prevents "Software rendering doesn't support hardware bitmaps" from ever
 * killing a frame if a hardware-backed bitmap reaches a non-hardware canvas.
 */
public final class CanvasSafe {
    private static final int MAX_CACHE = 24;
    private static final Map<Bitmap, Bitmap> SOFT_CACHE =
            new LinkedHashMap<Bitmap, Bitmap>(16, 0.75f, true) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<Bitmap, Bitmap> eldest) {
                    return size() > MAX_CACHE;
                }
            };

    private CanvasSafe() {
    }

    private static Bitmap toSoftware(Bitmap src) {
        if (src == null) return null;
        synchronized (SOFT_CACHE) {
            try {
                Bitmap cached = SOFT_CACHE.get(src);
                if (cached != null && !cached.isRecycled()) return cached;
            } catch (Throwable ignored) {
            }
            try {
                Bitmap copy = src.copy(Bitmap.Config.ARGB_8888, false);
                if (copy != null) {
                    SOFT_CACHE.put(src, copy);
                    return copy;
                }
            } catch (Throwable ignored) {
            }
        }
        return src;
    }

    public static void drawBitmapRect(Canvas c, Bitmap b, Rect src, Rect dst, Paint paint) {
        if (c == null || b == null) return;
        try {
            c.drawBitmap(b, src, dst, paint);
        } catch (Throwable t) {
            try {
                Bitmap soft = toSoftware(b);
                c.drawBitmap(soft, src, dst, paint);
            } catch (Throwable ignored) {
                // Never propagate a draw error to the main thread.
            }
        }
    }

    public static void drawBitmapXY(Canvas c, Bitmap b, float x, float y, Paint paint) {
        if (c == null || b == null) return;
        try {
            c.drawBitmap(b, x, y, paint);
        } catch (Throwable t) {
            try {
                Bitmap soft = toSoftware(b);
                c.drawBitmap(soft, x, y, paint);
            } catch (Throwable ignored) {
            }
        }
    }
}
