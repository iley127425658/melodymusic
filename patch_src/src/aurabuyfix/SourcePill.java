package aurabuyfix;

/**
 * Selected source pill gradient colors for source tab bar.
 * Light, soft brand palette matching the app's light pastel design:
 * 0 = 网易云音乐 (soft rose), 1 = QQ音乐 (fresh mint), 2 = 酷狗概念版 (sky blue).
 * Returns three packed sRGB color longs: [startColor, endColor, transparentEndColor].
 * Tail stop keeps exact RGB of endColor (bits 55..32) with alpha byte = 0 (bits 63..56).
 */
public final class SourcePill {
    private static final int[][] GRADIENTS = new int[][] {
            {0xFFFF6F82, 0xFFFFB3BD},
            {0xFF3FD698, 0xFFA3F0CE},
            {0xFF55B0FF, 0xFFB3DCFF}
    };

    private static int blend(int a, int b, float t) {
        int ar = (a >> 16) & 0xFF, ag = (a >> 8) & 0xFF, ab = a & 0xFF;
        int br = (b >> 16) & 0xFF, bg = (b >> 8) & 0xFF, bb = b & 0xFF;
        int r = Math.round(ar + (br - ar) * t);
        int g = Math.round(ag + (bg - ag) * t);
        int bl = Math.round(ab + (bb - ab) * t);
        return 0xFF000000 | (r << 16) | (g << 8) | bl;
    }

    public static long[] colorsJ(float pos) {
        if (Float.isNaN(pos) || pos < 0f) pos = 0f;
        if (pos > 2f) pos = 2f;
        int idx = (int) Math.floor(pos);
        if (idx < 0) idx = 0;
        if (idx > GRADIENTS.length - 2) idx = GRADIENTS.length - 2;
        float t = pos - idx;
        if (t < 0f) t = 0f;
        if (t > 1f) t = 1f;
        float s = t * t * (3f - 2f * t);
        int c0 = blend(GRADIENTS[idx][0], GRADIENTS[idx + 1][0], s);
        int c1 = blend(GRADIENTS[idx][1], GRADIENTS[idx + 1][1], s);
        long p0 = ((long) c0) << 32;
        long p1 = ((long) c1) << 32;
        long p2 = p1 & 0x00FFFFFFFF00000000L; // alpha=0, RGB identical to end color
        return new long[] { p0, p1, p2 };
    }
}
