package aurabuyfix;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Color;
import android.util.TypedValue;
import android.widget.TextView;
import java.lang.reflect.Method;

/** Shared font/density helpers so all self-built UI text follows DesignTokens scaling. */
public final class UiScale {
    private static Method mSetText;
    private static Method mSp;
    private static Method mPageBg;
    private static Method mScrim;
    private static boolean inited = false;

    private UiScale() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            Class<?> dt = Class.forName("aurabuyfix.DesignTokens");
            try {
                mSetText = dt.getMethod("setTextSizeScaled", TextView.class, float.class);
                mSetText.setAccessible(true);
            } catch (Throwable ignored) {}
            try {
                mSp = dt.getMethod("sp", float.class);
                mSp.setAccessible(true);
            } catch (Throwable ignored) {}
            try {
                mPageBg = dt.getMethod("pageBgForContext", Context.class);
                mPageBg.setAccessible(true);
            } catch (Throwable ignored) {}
            try {
                mScrim = dt.getMethod("scrimColor");
                mScrim.setAccessible(true);
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    public static void setText(TextView tv, float baseSp) {
        if (tv == null) return;
        init();
        try {
            if (mSetText != null) {
                mSetText.invoke(null, tv, Float.valueOf(baseSp));
                return;
            }
        } catch (Throwable ignored) {}
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, baseSp);
    }

    /** Pixel size for Canvas text, consistent with DesignTokens.sp * sysDensity. */
    public static float textPx(Context ctx, float baseSp) {
        init();
        float scaled = baseSp;
        try {
            if (mSp != null) scaled = ((Float) mSp.invoke(null, Float.valueOf(baseSp))).floatValue();
        } catch (Throwable ignored) {}
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 3f;
        return scaled * d;
    }

    public static int dp(Context ctx, float dp) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 3f;
        return Math.round(dp * d);
    }

    public static int pageBg(Context ctx) {
        init();
        try {
            if (mPageBg != null) return ((Integer) mPageBg.invoke(null, ctx)).intValue();
        } catch (Throwable ignored) {}
        boolean dark = ctx != null && (ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return dark ? 0xFF000000 : 0xFFFFFFFF;
    }

    public static int scrim() {
        init();
        try {
            if (mScrim != null) return ((Integer) mScrim.invoke(null)).intValue();
        } catch (Throwable ignored) {}
        return 0x52000000;
    }

    public static boolean isDark(Context ctx) {
        int bg = pageBg(ctx);
        return (Color.red(bg) * 299 + Color.green(bg) * 587 + Color.blue(bg) * 114) < 128000;
    }

    public static int lerpColor(int a, int b, float t) {
        if (t <= 0f) return a;
        if (t >= 1f) return b;
        int al = Color.alpha(a) + Math.round((Color.alpha(b) - Color.alpha(a)) * t);
        int r = Color.red(a) + Math.round((Color.red(b) - Color.red(a)) * t);
        int g = Color.green(a) + Math.round((Color.green(b) - Color.green(a)) * t);
        int bl = Color.blue(a) + Math.round((Color.blue(b) - Color.blue(a)) * t);
        return Color.argb(al, r, g, bl);
    }
}
