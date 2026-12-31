package aurabuyfix;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;

/**
 * C: Desaturate radio_glow purple-pink tint once at load time into a warm-neutral soft glow bitmap.
 */
public final class SimPlGlowFix {
    private SimPlGlowFix() {}

    public static int adjustGlowAlpha(int orig) {
        if (orig >= 200) return 190;
        if (orig >= 80 && orig < 200) return 95;
        return orig;
    }

    public static Bitmap neutralize(Bitmap src) {
        if (src == null) return null;
        try {
            Bitmap out = Bitmap.createBitmap(src.getWidth(), src.getHeight(), Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(out);
            // gray = 0.299R + 0.587G + 0.114B, then warm neutral tint (alpha preserved via bitmap draw)
            ColorMatrix cm = new ColorMatrix(new float[]{
                    0.28704f, 0.56352f, 0.10944f, 0f, 14f,
                    0.28405f, 0.55765f, 0.10830f, 0f, 12f,
                    0.27508f, 0.54004f, 0.10488f, 0f, 10f,
                    0f,       0f,       0f,       1f, 0f
            });
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColorFilter(new ColorMatrixColorFilter(cm));
            c.drawBitmap(src, 0f, 0f, p);
            return out;
        } catch (Throwable t) {
            return src;
        }
    }
}
