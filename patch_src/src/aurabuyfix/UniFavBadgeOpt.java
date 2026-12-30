package aurabuyfix;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.Log;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;

/**
 * Cache-preserving fast path for UniFav badge modifier & drawBadge.
 * Pixel-identical output; reuses Paint/RectF/FontMetrics and caches platform modifiers.
 */
public final class UniFavBadgeOpt {
    private UniFavBadgeOpt() {}

    private static final String L_QQ = "QQ\u97f3\u4e50";
    private static final String L_NE = "\u7f51\u6613\u4e91";
    private static final String L_KG = "\u9177\u72d7";

    private static final Method M_PLATFORM;
    private static final Constructor<?> C_BADGE4;
    private static final Method M_CREF_F1;
    private static final Method M_DW_METHOD;

    private static final Object[] sMod = new Object[3];
    private static final Object[] sOut = new Object[3];

    private static final Paint sText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint sBg = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint sDot = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF sRect = new RectF();
    private static final Paint.FontMetrics sFm = new Paint.FontMetrics();
    private static volatile Method sNativeMethod;
    private static float sLastDensity = -1f;
    private static float sTwQq, sTwNe, sTwKg;

    static {
        Method mPlat = null;
        Constructor<?> c4 = null;
        Method mF1 = null;
        Method mDw = null;
        try {
            Class<?> uniFav = Class.forName("aurabuyfix.UniFav");
            mPlat = uniFav.getDeclaredMethod("platformOfKey", String.class);
            mPlat.setAccessible(true);
            Class<?> cls4 = Class.forName("aurabuyfix.UniFav$4");
            c4 = cls4.getDeclaredConstructor(String.class);
            c4.setAccessible(true);
            Class<?> cref = Class.forName("aurabuyfix.CRef");
            Class<?> cb1 = Class.forName("aurabuyfix.CRef$Cb1");
            mF1 = cref.getDeclaredMethod("f1", cb1);
            mF1.setAccessible(true);
            mDw = uniFav.getDeclaredMethod("dwMethod");
            mDw.setAccessible(true);
        } catch (Throwable t) {
            Log.w("UniFav", "badge opt init fallback", t);
        }
        M_PLATFORM = mPlat;
        C_BADGE4 = c4;
        M_CREF_F1 = mF1;
        M_DW_METHOD = mDw;

        sText.setColor(0xFFFFFFFF);
        sText.setFakeBoldText(true);
        sBg.setColor(0x66000000);
    }

    public static Object badgeModifier(Object mod, Object entry) {
        try {
            String key;
            if (entry instanceof String) {
                key = (String) entry;
            } else {
                Object raw = UniFavPerf.fieldGet(entry, "a");
                key = raw instanceof String ? (String) raw : "";
            }
            String plat = M_PLATFORM != null ? (String) M_PLATFORM.invoke(null, key) : null;
            if (plat == null || mod == null) return mod;

            int idx = "qq".equals(plat) ? 0 : "netease".equals(plat) ? 1 : "kugou".equals(plat) ? 2 : -1;
            if (idx >= 0 && sMod[idx] == mod && sOut[idx] != null) {
                return sOut[idx];
            }
            Object cb = C_BADGE4.newInstance(plat);
            Object wrapped = M_CREF_F1.invoke(null, cb);
            Method dw = (Method) M_DW_METHOD.invoke(null);
            Object out = dw.invoke(null, mod, wrapped);
            if (out != null && idx >= 0) {
                sMod[idx] = mod;
                sOut[idx] = out;
            }
            return out;
        } catch (Throwable t) {
            Log.w("UniFav", "badgeModifier fallback to original modifier", t);
            return mod;
        }
    }

    public static void drawBadge(Object scope, String plat) {
        try {
            if (scope == null) return;
            Class<?> sc = scope.getClass();
            Method mB = UniFavPerf.getMethodCached(sc, "b", null);
            Method mA = UniFavPerf.getMethodCached(sc, "a", null);
            Method mD0 = UniFavPerf.getMethodCached(sc, "D0", null);

            long size = ((Number) mB.invoke(scope, (Object[]) null)).longValue();
            float w = Float.intBitsToFloat((int) (size >> 32));
            float h = Float.intBitsToFloat((int) (size & 0xffffffffL));
            float d = ((Number) mA.invoke(scope, (Object[]) null)).floatValue();
            Object dc = mD0.invoke(scope, (Object[]) null);
            if (dc == null) return;
            Method mL = UniFavPerf.getMethodCached(dc.getClass(), "L", null);
            Object composeCanvas = mL.invoke(dc, (Object[]) null);
            if (composeCanvas == null) return;

            Method mNative = sNativeMethod;
            if (mNative == null) {
                mNative = UniFavPerf.getMethodCached(Class.forName("z7"), "a",
                        new Class<?>[]{Class.forName("rj0")});
                sNativeMethod = mNative;
            }
            Object nativeObj = mNative.invoke(null, composeCanvas);
            Canvas c = nativeObj instanceof Canvas ? (Canvas) nativeObj : null;
            if (c == null || w <= 0 || h <= 0 || d <= 0f) return;

            boolean isQq = "qq".equals(plat);
            boolean isNe = "netease".equals(plat);
            String label = isQq ? L_QQ : isNe ? L_NE : L_KG;
            int color = isQq ? 0xFF3FD698 : isNe ? 0xFFFF6F82 : 0xFF55B0FF;

            if (d != sLastDensity) {
                sText.setTextSize(8f * d);
                sTwQq = sText.measureText(L_QQ);
                sTwNe = sText.measureText(L_NE);
                sTwKg = sText.measureText(L_KG);
                sLastDensity = d;
            }
            float tw = isQq ? sTwQq : isNe ? sTwNe : sTwKg;
            float padH = 4.5f * d, bh = 15f * d, m = 6f * d, dot = 5f * d, gap = 3f * d;
            float bw = padH + dot + gap + tw + padH;
            sRect.set(m, h - m - bh, m + bw, h - m);

            float rad = bh / 2f;
            c.drawRoundRect(sRect, rad, rad, sBg);

            sDot.setColor(color);
            c.drawCircle(sRect.left + padH + dot / 2f, sRect.centerY(), dot / 2f, sDot);

            sText.getFontMetrics(sFm);
            float base = sRect.centerY() - (sFm.ascent + sFm.descent) / 2f;
            c.drawText(label, sRect.left + padH + dot + gap, base, sText);
        } catch (Throwable ignored) {}
    }
}
