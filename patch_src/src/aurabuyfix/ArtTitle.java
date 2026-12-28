package aurabuyfix;

import android.graphics.Typeface;
import android.util.Log;

import java.lang.reflect.Method;

public final class ArtTitle {
    private static Typeface sTypeface;
    private static Object sFontFamilyObj;
    private static Method sD9N;
    private static long sLastLogMs;

    public static synchronized Typeface typeface() {
        if (sTypeface != null) return sTypeface;
        Typeface tf = null;
        try {
            tf = Typeface.createFromFile("/system/fonts/DancingScript-Regular.ttf");
        } catch (Throwable t) {
            Log.w("ArtTitle", "createFromFile failed, fallback cursive", t);
        }
        if (tf == null) {
            try {
                tf = Typeface.create("cursive", Typeface.NORMAL);
            } catch (Throwable ignored) {
            }
        }
        if (tf == null) tf = Typeface.DEFAULT;
        sTypeface = tf;
        Log.i("ArtTitle", "typeface ready");
        return tf;
    }

    /**
     * Build Compose FontFamily object (Lia2) wrapping our script Typeface via d9.n(Typeface).
     * Returns Object to avoid compile-time dependency on obfuscated classes.
     */
    public static synchronized Object fontFamily() {
        if (sFontFamilyObj != null) return sFontFamilyObj;
        try {
            if (sD9N == null) {
                ClassLoader cl = ArtTitle.class.getClassLoader();
                Class<?> c = Class.forName("d9", true, cl);
                sD9N = c.getMethod("n", Typeface.class);
                sD9N.setAccessible(true);
            }
            sFontFamilyObj = sD9N.invoke(null, typeface());
            Log.i("ArtTitle", "FontFamily object ready: " + sFontFamilyObj.getClass().getName());
            return sFontFamilyObj;
        } catch (Throwable t) {
            Log.e("ArtTitle", "fontFamily() failed", t);
            return null;
        }
    }

    public static float spOf(long unit) {
        return Float.intBitsToFloat((int) unit);
    }

    /**
     * Called from an2.f final resolved fontFamily slot (v15), covering both TextStyle and Lz17 paths.
     * Only overrides exact "MelodyMusic" with fontSize >= 20sp (home big title), leaves small labels alone.
     */
    public static Object pickFontFamily(String text, Object origFontFamily, long fontSizeUnit) {
        if (!"MelodyMusic".equals(text)) return origFontFamily;
        float sp = Float.intBitsToFloat((int) fontSizeUnit);
        if (sp < 20f) return origFontFamily;
        Object ff = fontFamily();
        if (ff != null) {
            long now = System.currentTimeMillis();
            if (now - sLastLogMs > 3000L) {
                sLastLogMs = now;
                Log.i("ArtTitle", "an2.f override applied for MelodyMusic sp=" + sp);
            }
            return ff;
        }
        return origFontFamily;
    }
}
