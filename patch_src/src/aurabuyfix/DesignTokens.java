package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Locale;

/**
 * Single design-token source for Compose-external UI (native View overlays, glass bars,
 * swipe card, visualizer accents, in-app toast and H5 purchased page).
 */
public final class DesignTokens {
    private DesignTokens() {}

    // Unified shape tokens (dp, before ui_scale)
    public static final float RADIUS_CARD = 24.0f;
    public static final float RADIUS_INNER = 12.0f;
    // Unified blur & glass tokens
    public static final float BLUR_BAR_DP = 18.0f;
    public static final float BLUR_TAB_DP = 12.0f;
    // Unified motion tokens
    public static final long PRESS_IN_MS = 120L;
    public static final long PRESS_OUT_MS = 180L;
    public static final float PRESS_SCALE = 0.96f;
    private static final PathInterpolator FAST_OUT_SLOW_IN = new PathInterpolator(0.4f, 0.0f, 0.2f, 1.0f);

    private static volatile Object sTheme;           // xz0 instance
    private static volatile float sComposeDensity = 0f;
    private static volatile float sComposeFontScale = 1.0f;
    private static volatile float sUiScale = 1.0f;
    private static volatile boolean sSkipOuterTopBar = false;

    private static Field fDensityI, fDensityJ;
    private static Field fDy0A;
    private static Method mStateGetValue, mToArgb;
    private static boolean sColorReflInit = false;

    private static Method mColBg, mColCard, mColAccent, mColTextSec, mColTextPri, mColOutline;
    private static volatile long sLastAccentArgb = 0;
    private static volatile long sLastPageBgArgb = 0;
    private static volatile long sLastCardArgb = 0;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static View sToastView;
    private static Runnable sToastHide;

    // ------------------------------------------------------------------
    // Capture hooks (called from smali on main thread)
    // ------------------------------------------------------------------
    public static void onTheme(Object xz0) {
        if (xz0 != null) sTheme = xz0;
    }

    public static void onDensity(Object densityObj) {
        if (densityObj == null) return;
        try {
            if (fDensityI == null) {
                fDensityI = densityObj.getClass().getField("i");
                fDensityJ = densityObj.getClass().getField("j");
            }
            float d = fDensityI.getFloat(densityObj);
            float fs = fDensityJ.getFloat(densityObj);
            if (d > 0.5f && d < 8.0f) {
                sComposeDensity = d;
            }
            if (fs > 0.5f && fs < 3.0f) {
                sComposeFontScale = fs;
            }
        } catch (Throwable ignored) {}
    }

    public static void setSkipOuterTopBar(boolean skip) {
        sSkipOuterTopBar = skip;
    }

    public static boolean shouldSkipOuterTopBar() {
        return sSkipOuterTopBar;
    }

    // Identity-keyed skip set: keyed by the exact title String reference passed to ku2.a.
    // Survives Compose subcomposition (ut2 runs during layout slot composition, after zy returns)
    // without touching the visible title string or affecting other ku2.a callers.
    private static final java.util.IdentityHashMap<Object, Boolean> sSkipTitles = new java.util.IdentityHashMap<>();
    private static final java.util.ArrayList<Object> sSkipOrder = new java.util.ArrayList<>();

    public static synchronized void markSkipOuterTopBar(Object titleObj, boolean skip) {
        if (titleObj == null) return;
        if (skip) {
            if (!sSkipTitles.containsKey(titleObj)) {
                sSkipTitles.put(titleObj, Boolean.TRUE);
                sSkipOrder.add(titleObj);
            }
            while (sSkipOrder.size() > 48) {
                Object oldest = sSkipOrder.remove(0);
                sSkipTitles.remove(oldest);
            }
        } else {
            sSkipTitles.remove(titleObj);
            for (int i = sSkipOrder.size() - 1; i >= 0; i--) {
                if (sSkipOrder.get(i) == titleObj) sSkipOrder.remove(i);
            }
        }
    }

    public static synchronized boolean shouldSkipOuterTopBarTitle(Object titleObj) {
        return titleObj != null && sSkipTitles.containsKey(titleObj);
    }

    // ------------------------------------------------------------------
    // Density / scaling
    // ------------------------------------------------------------------
    private static float sysDensity(Context c) {
        try {
            if (c != null) return c.getResources().getDisplayMetrics().density;
        } catch (Throwable ignored) {}
        try {
            return android.content.res.Resources.getSystem().getDisplayMetrics().density;
        } catch (Throwable ignored2) {
            return 2.75f;
        }
    }

    public static float uiScale(Context c) {
        float ratio = sUiScale;
        float cd = sComposeDensity;
        if (cd > 0.5f) {
            float sd = sysDensity(c);
            if (sd > 0.5f) {
                float r = cd / sd;
                if (r > 0.6f && r < 1.8f) ratio = r;
            }
        }
        if (ratio < 0.65f || ratio > 1.8f) ratio = 1.0f;
        sUiScale = ratio;
        return ratio;
    }

    public static int dp(Context c, float dp) {
        return Math.round(dp * sysDensity(c) * uiScale(c));
    }

    public static float dpf(Context c, float dp) {
        return dp * sysDensity(c) * uiScale(c);
    }

    public static int cardRadiusPx(Context c) {
        return Math.max(4, dp(c, RADIUS_CARD));
    }

    public static int innerRadiusPx(Context c) {
        return Math.max(4, dp(c, RADIUS_INNER));
    }

    public static float cardRadiusF(Context c) {
        return cardRadiusPx(c);
    }

    public static float blurBarPx(Context c) {
        return BLUR_BAR_DP;
    }

    /** Normalize superellipse/rounded radius into 24dp card or 12dp inner radius (px). */
    public static float normRadPx(Context c, float px) {
        float sys = sysDensity(c) * uiScale(c);
        float dpVal = sys > 0.1f ? px / sys : 24.0f;
        return (dpVal < 14.0f) ? innerRadiusPx(c) : cardRadiusPx(c);
    }

    public static float normRadPxNoCtx(float px) {
        float sd = sysDensity(null) * sUiScale;
        return (px / Math.max(0.5f, sd) < 14.0f) ? (RADIUS_INNER * sd) : (RADIUS_CARD * sd);
    }

    /** Normalize text size: eliminate half-pixel sizes, enforce >=11sp floor, follow ui_scale & fontScale. */
    public static float sp(float sp) {
        float base = sp;
        if (base < 11.0f) base = 11.0f;
        else if (base < 11.75f) base = 12.0f;
        else base = Math.round(base);
        float fs = sComposeFontScale;
        if (fs < 0.8f || fs > 2.0f) fs = 1.0f;
        return base * sUiScale * fs;
    }

    // ------------------------------------------------------------------
    // Compose color palette reading (xz0 via reflection -> v45.a0 -> ARGB)
    // ------------------------------------------------------------------
    private static boolean ensureColorRefl() {
        if (sColorReflInit) return mToArgb != null;
        try {
            mStateGetValue = Class.forName("b55").getMethod("getValue");
            fDy0A = Class.forName("dy0").getField("a");
        } catch (Throwable ignored) {}
        try {
            mToArgb = Class.forName("v45").getMethod("a0", long.class);
            mToArgb.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            Class<?> xz0 = Class.forName("xz0");
            mColBg = xz0.getMethod("I");        // background, returns packed color J
            mColCard = xz0.getMethod("J");      // container / surface variant
            mColAccent = xz0.getMethod("q");    // selected tab accent
            mColTextSec = xz0.getMethod("y");   // unselected tab label
            mColTextPri = xz0.getMethod("u");   // onBackground candidate
            mColOutline = xz0.getMethod("z");   // border/divider color
            Method[] ms = {mColBg, mColCard, mColAccent, mColTextSec, mColTextPri, mColOutline};
            for (Method m : ms) if (m != null) m.setAccessible(true);
        } catch (Throwable ignored) {}
        sColorReflInit = true;
        return mToArgb != null;
    }

    private static Method mBg() { ensureColorRefl(); return mColBg; }
    private static Method mCard() { ensureColorRefl(); return mColCard; }
    private static Method mAcc() { ensureColorRefl(); return mColAccent; }
    private static Method mTextSec() { ensureColorRefl(); return mColTextSec; }
    private static Method mTextPri() { ensureColorRefl(); return mColTextPri; }
    private static Method mOutline() { ensureColorRefl(); return mColOutline; }

    private static int readMethodColor(Method m, int fallback) {
        try {
            Object th = sTheme;
            if (th == null || m == null) return fallback;
            if (!ensureColorRefl() || mToArgb == null) return fallback;
            Object res = m.invoke(th);
            long packed;
            if (m.getReturnType() == long.class) {
                packed = ((Long) res).longValue();
            } else {
                if (res == null || mStateGetValue == null || fDy0A == null) return fallback;
                Object boxed = mStateGetValue.invoke(res);
                if (boxed == null) return fallback;
                packed = fDy0A.getLong(boxed);
            }
            return ((Integer) mToArgb.invoke(null, packed)).intValue();
        } catch (Throwable t) {
            return fallback;
        }
    }

    public static float relLuminance(int argb) {
        double r = Color.red(argb) / 255.0;
        double g = Color.green(argb) / 255.0;
        double b = Color.blue(argb) / 255.0;
        r = r <= 0.04045 ? r / 12.92 : Math.pow((r + 0.055) / 1.055, 2.4);
        g = g <= 0.04045 ? g / 12.92 : Math.pow((g + 0.055) / 1.055, 2.4);
        b = b <= 0.04045 ? b / 12.92 : Math.pow((b + 0.055) / 1.055, 2.4);
        return (float) (0.2126 * r + 0.7152 * g + 0.0722 * b);
    }

    private static int withOpaque(int c) {
        return c | 0xFF000000;
    }

    public static int blend(int a, int b, float t) {
        t = Math.max(0f, Math.min(1f, t));
        int r = Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * t);
        int g = Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * t);
        int bl = Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * t);
        return Color.rgb(r, g, bl);
    }

    private static int alphaColor(int color, int alpha) {
        return Color.argb(alpha, Color.red(color), Color.green(color), Color.blue(color));
    }

    public static boolean isDark(Context c) {
        try {
            int bg = readMethodColor(mBg(), 0);
            if (bg != 0) return relLuminance(bg) < 0.5f;
        } catch (Throwable ignored) {}
        // Fallback: application theme_mode ("dark"/"light"/...) via AuraApplication.x().t().p
        try {
            Context app = c != null ? c.getApplicationContext() : null;
            if (app != null) {
                Object repo = app.getClass().getMethod("x").invoke(app);
                Object cfg = repo != null ? repo.getClass().getMethod("t").invoke(repo) : null;
                Object mode = cfg != null ? cfg.getClass().getField("p").get(cfg) : null;
                if ("dark".equals(mode)) return true;
                if ("light".equals(mode)) return false;
            }
        } catch (Throwable ignored) {}
        try {
            return (c.getResources().getConfiguration().uiMode & 48) == 32;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean effectiveDark(boolean hint) {
        try {
            Object ctx = getTopContext();
            if (ctx instanceof Context) return isDark((Context) ctx);
        } catch (Throwable ignored) {}
        return hint;
    }

    public static int accent(boolean darkHint) {
        int def = effectiveDark(darkHint) ? 0xFF62A0FF : 0xFF3482FF;
        int c = readMethodColor(mAcc(), def);
        // Guard against an accent indistinguishable from background
        int bg = readMethodColor(mBg(), darkHint ? 0xFF101216 : 0xFFF5F6F8);
        if (Math.abs(relLuminance(withOpaque(c)) - relLuminance(withOpaque(bg))) < 0.06f) c = def;
        sLastAccentArgb = withOpaque(c);
        return withOpaque(c);
    }

    public static int pageBg(boolean darkHint) {
        int def = effectiveDark(darkHint) ? 0xFF0B0C10 : 0xFFF5F6F8;
        int c = withOpaque(readMethodColor(mBg(), def));
        sLastPageBgArgb = c;
        return c;
    }

    public static int cardBg(boolean darkHint) {
        boolean d = effectiveDark(darkHint);
        int bg = pageBg(d);
        int def = d ? 0xFF1B1D24 : 0xFFFFFFFF;
        int c = withOpaque(readMethodColor(mCard(), def));
        if (Math.abs(relLuminance(c) - relLuminance(bg)) < 0.012f) {
            c = blend(bg, d ? 0xFFFFFFFF : 0xFF000000, d ? 0.07f : 0.04f);
        }
        sLastCardArgb = c;
        return c;
    }

    public static int textPrimary(boolean darkHint) {
        boolean d = effectiveDark(darkHint);
        int fallback = d ? 0xFFF2F4F8 : 0xFF171A21;
        int bg = pageBg(d);
        int c = readMethodColor(mTextPri(), fallback);
        if (Math.abs(relLuminance(withOpaque(c)) - relLuminance(bg)) < 0.25f) c = fallback;
        return withOpaque(c);
    }

    public static int textSecondary(boolean darkHint) {
        boolean d = effectiveDark(darkHint);
        int tp = textPrimary(d);
        int fallback = d ? 0xFFA6ABB8 : 0xFF5E6470;
        int c = readMethodColor(mTextSec(), fallback);
        if (Math.abs(relLuminance(withOpaque(c)) - relLuminance(pageBg(d))) < 0.12f) c = fallback;
        return withOpaque(c);
    }

    public static int sectionLabel(boolean darkHint) {
        return textSecondary(darkHint);
    }

    public static int divider(boolean darkHint) {
        int c = readMethodColor(mOutline(), textPrimary(darkHint));
        return alphaColor(withOpaque(c), 28);
    }

    public static int glassTint(boolean darkHint) {
        boolean d = effectiveDark(darkHint);
        int base = cardBg(d);
        return alphaColor(base, d ? 150 : 178);
    }

    public static int shimmerBase(boolean darkHint) {
        int card = cardBg(darkHint);
        int tp = textPrimary(darkHint);
        return blend(card, tp, darkHint ? 0.07f : 0.055f);
    }

    public static int shimmerHighlight(boolean darkHint) {
        int card = cardBg(darkHint);
        int tp = textPrimary(darkHint);
        return blend(card, tp, darkHint ? 0.14f : 0.11f);
    }

    public static int scrimColor() {
        try {
            Context ctx = (Context) getTopContext();
            boolean d = ctx != null ? isDark(ctx) : false;
            return Color.argb(d ? 110 : 90, 8, 10, 16);
        } catch (Throwable t) {
            return Color.argb(90, 8, 10, 16);
        }
    }

    public static int accentForContext(Context c) {
        return accent(isDark(c));
    }

    public static int cardBgForContext(Context c) {
        return cardBg(isDark(c));
    }

    public static int pageBgForContext(Context c) {
        return pageBg(isDark(c));
    }

    public static int glassTintForContext(Context c) {
        return glassTint(isDark(c));
    }

    public static int textPrimaryForContext(Context c) {
        return textPrimary(isDark(c));
    }

    public static int textSecondaryForContext(Context c) {
        return textSecondary(isDark(c));
    }

    /** Smali-friendly wrappers: keep original invoke args, ignore legacy color/size inside Java. */
    public static void setTextSizeScaled(TextView tv, float sp) {
        if (tv == null) return;
        try {
            tv.setTextSize(0, sp(sp) * sysDensity(tv.getContext()));
        } catch (Throwable ignored) {}
    }

    public static void setCornerRadiusScaled(GradientDrawable gd, float px) {
        if (gd == null) return;
        try {
            gd.setCornerRadius(normRadPxNoCtx(px));
        } catch (Throwable ignored) {}
    }

    public static void setGlassTintUniform(Object glassView, int ignoredColor) {
        if (!(glassView instanceof View)) return;
        Context ctx = ((View) glassView).getContext();
        callOnGlass(glassView, "setTintColor", new Class<?>[]{int.class}, glassTint(isDark(ctx)));
    }

    public static void setGlassIconUniform(Object glassView, int mode, int ignoredColor) {
        if (!(glassView instanceof View)) return;
        Context ctx = ((View) glassView).getContext();
        callOnGlass(glassView, "setIcon", new Class<?>[]{int.class, int.class}, mode, textPrimary(isDark(ctx)));
    }

    public static boolean animationsEnabled(Context context) {
        try {
            if (!ValueAnimator.areAnimatorsEnabled()) return false;
            if (context != null) {
                return Settings.Global.getFloat(context.getContentResolver(), "animator_duration_scale", 1.0f) > 0.01f;
            }
            return true;
        } catch (Throwable t) {
            return true;
        }
    }

    // ------------------------------------------------------------------
    // Unified press feedback: scale 0.96, 120ms in / 180ms out, no overshoot
    // ------------------------------------------------------------------
    public static void press(View view, float ignoredScale) {
        if (view == null) return;
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                if (!v.isEnabled()) return false;
                int action = ev.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    v.animate().cancel();
                    if (animationsEnabled(v.getContext())) {
                        v.animate().scaleX(PRESS_SCALE).scaleY(PRESS_SCALE)
                                .setDuration(PRESS_IN_MS).setInterpolator(FAST_OUT_SLOW_IN).start();
                        v.performHapticFeedback(1);
                    }
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    v.animate().cancel();
                    if (animationsEnabled(v.getContext())) {
                        v.animate().scaleX(1.0f).scaleY(1.0f)
                                .setDuration(PRESS_OUT_MS).setInterpolator(FAST_OUT_SLOW_IN).start();
                    } else {
                        v.setScaleX(1.0f);
                        v.setScaleY(1.0f);
                    }
                }
                return false;
            }
        });
    }

    // ------------------------------------------------------------------
    // Unified vector icons (24x24 canonical grid, same geometry as H5 SVG)
    // ------------------------------------------------------------------
    private static final Path ICON_PATH = new Path();
    private static final Paint ICON_PAINT = new Paint(1);
    private static final RectF ICON_RECT = new RectF();

    private static void buildBackPath() {
        ICON_PATH.reset();
        ICON_PATH.moveTo(15f, 5f);
        ICON_PATH.lineTo(8f, 12f);
        ICON_PATH.lineTo(15f, 19f);
    }

    /** Handles NativeGlassView iconMode 1 (back) and 2 (refresh); returns true when drawn. */
    public static boolean drawStandardIcon(Canvas canvas, int mode, float cx, float cy, int color, float angleDeg) {
        if (canvas == null || (mode != 1 && mode != 2)) return false;
        float baseScale = sysDensity(null) * sUiScale;
        float unit = (22.0f * baseScale) / 24.0f;
        canvas.save();
        canvas.translate(cx, cy);
        if (mode == 2 && angleDeg != 0f) canvas.rotate(angleDeg);
        canvas.scale(unit, unit);
        canvas.translate(-12f, -12f);

        ICON_PAINT.setColor(color);
        ICON_PAINT.setStyle(Paint.Style.STROKE);
        ICON_PAINT.setStrokeCap(Paint.Cap.ROUND);
        ICON_PAINT.setStrokeJoin(Paint.Join.ROUND);
        if (mode == 1) {
            ICON_PAINT.setStrokeWidth(2.4f);
            buildBackPath();
            canvas.drawPath(ICON_PATH, ICON_PAINT);
        } else {
            ICON_PAINT.setStrokeWidth(2.3f);
            // Canonical double-arrow loop matching H5 SVG d="M20 11a8... M4 13a8..." (stroke 2.3)
            ICON_RECT.set(4f, 4f, 20f, 20f);
            canvas.drawArc(ICON_RECT, -7f, -133f, false, ICON_PAINT);
            ICON_PATH.reset();
            ICON_PATH.moveTo(4f, 8f);
            ICON_PATH.lineTo(4f, 4f);
            ICON_PATH.lineTo(8f, 4f);
            canvas.drawPath(ICON_PATH, ICON_PAINT);

            canvas.drawArc(ICON_RECT, 173f, -133f, false, ICON_PAINT);
            ICON_PATH.reset();
            ICON_PATH.moveTo(20f, 16f);
            ICON_PATH.lineTo(20f, 20f);
            ICON_PATH.lineTo(16f, 20f);
            canvas.drawPath(ICON_PATH, ICON_PAINT);
        }
        canvas.restore();
        return true;
    }

    /** Unified BackArrowView drawing: same chevron geometry & 2.4 stroke as NativeGlassView icon 1. */
    public static void drawBackArrow(Canvas canvas, int w, int h, Paint paint) {
        if (canvas == null || w <= 0 || h <= 0) return;
        float baseScale = sysDensity(null) * sUiScale;
        float size = 22.0f * baseScale;
        if (paint != null) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            paint.setStrokeWidth(2.4f * baseScale);
        }
        canvas.save();
        canvas.translate((w - size) * 0.5f, (h - size) * 0.5f);
        canvas.scale(size / 24.0f, size / 24.0f);
        buildBackPath();
        if (paint != null) canvas.drawPath(ICON_PATH, paint);
        canvas.restore();
    }

    private static final class GlyphDrawable extends Drawable {
        private final int kind; // 0 play, 1 shuffle, 2 sync
        private final int color;
        private final int sizePx;
        private final Paint p = new Paint(1);
        private final Path path = new Path();

        GlyphDrawable(int kind, int color, int sizePx) {
            this.kind = kind;
            this.color = color;
            this.sizePx = sizePx;
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.width() <= 0 || b.height() <= 0) return;
            float u = Math.min(b.width(), b.height()) / 24f;
            canvas.save();
            canvas.translate(b.left + (b.width() - 24f * u) * 0.5f, b.top + (b.height() - 24f * u) * 0.5f);
            canvas.scale(u, u);
            p.setColor(color);
            p.setAntiAlias(true);
            if (kind == 0) {
                p.setStyle(Paint.Style.FILL);
                path.reset();
                path.moveTo(7.5f, 5f);
                path.lineTo(18.5f, 12f);
                path.lineTo(7.5f, 19f);
                path.close();
                canvas.drawPath(path, p);
            } else if (kind == 2) {
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(2.3f);
                p.setStrokeCap(Paint.Cap.ROUND);
                p.setStrokeJoin(Paint.Join.ROUND);
                ICON_RECT.set(4f, 4f, 20f, 20f);
                canvas.drawArc(ICON_RECT, -7f, -133f, false, p);
                path.reset();
                path.moveTo(4f, 8f);
                path.lineTo(4f, 4f);
                path.lineTo(8f, 4f);
                canvas.drawPath(path, p);
                canvas.drawArc(ICON_RECT, 173f, -133f, false, p);
                path.reset();
                path.moveTo(20f, 16f);
                path.lineTo(20f, 20f);
                path.lineTo(16f, 20f);
                canvas.drawPath(path, p);
            } else {
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(2.2f);
                p.setStrokeCap(Paint.Cap.ROUND);
                p.setStrokeJoin(Paint.Join.ROUND);
                path.reset();
                path.moveTo(4f, 7f);
                path.lineTo(8f, 7f);
                path.lineTo(16f, 17f);
                path.lineTo(20f, 17f);
                path.moveTo(17f, 14f);
                path.lineTo(20f, 17f);
                path.lineTo(17f, 20f);
                path.moveTo(4f, 17f);
                path.lineTo(8f, 17f);
                path.lineTo(10.5f, 13.5f);
                path.moveTo(13.5f, 10.5f);
                path.lineTo(16f, 7f);
                path.lineTo(20f, 7f);
                path.moveTo(17f, 4f);
                path.lineTo(20f, 7f);
                path.lineTo(17f, 10f);
                canvas.drawPath(path, p);
            }
            canvas.restore();
        }

        @Override
        public void setAlpha(int alpha) { p.setAlpha(alpha); }

        @Override
        public void setColorFilter(ColorFilter colorFilter) { p.setColorFilter(colorFilter); }

        @Override
        public int getOpacity() { return PixelFormat.TRANSLUCENT; }

        @Override
        public int getIntrinsicWidth() { return sizePx; }

        @Override
        public int getIntrinsicHeight() { return sizePx; }
    }

    /** Finish action button: icon+text layout, tonal/accent family background, unified radius & press. */
    public static void finishActionButton(TextView tv, Context ctx, int textColor) {
        if (tv == null) return;
        try {
            CharSequence cs = tv.getText();
            String label = cs != null ? cs.toString() : "";
            int acc = accentForContext(ctx);
            int card = cardBgForContext(ctx);
            boolean primary = label.startsWith("播放") && (textColor == Color.WHITE || (textColor >>> 24) == 0);
            if (label.startsWith("播放")) {
                // Keep solid accent primary button (white label)
                primary = true;
                GradientDrawable bg = new GradientDrawable();
                bg.setColor(acc);
                bg.setCornerRadius(cardRadiusPx(ctx));
                tv.setBackground(bg);
                tv.setTextColor(Color.WHITE);
            } else {
                GradientDrawable bg = new GradientDrawable();
                bg.setColor(blend(card, acc, 0.16f));
                bg.setCornerRadius(cardRadiusPx(ctx));
                tv.setBackground(bg);
                tv.setTextColor(acc);
            }
            tv.setTextSize(0, sp(14f) * sysDensity(ctx));
            int kind = label.indexOf("随机") >= 0 ? 1 : (label.startsWith("播放") ? 0 : 2);
            int iconPxTmp = Math.max(1, Math.round(17f * sysDensity(ctx) * uiScale(ctx)));
            GlyphDrawable icon = new GlyphDrawable(kind, tv.getCurrentTextColor(), iconPxTmp);
            int iconPx = Math.max(1, Math.round(17f * sysDensity(ctx) * uiScale(ctx)));
            icon.setBounds(0, 0, iconPx, iconPx);
            tv.setCompoundDrawablesWithIntrinsicBounds(icon, null, null, null);
            tv.setCompoundDrawablePadding(dp(ctx, 6f));
            tv.setGravity(Gravity.CENTER);
            tv.setMinimumHeight(0);
            tv.setPadding(tv.getPaddingLeft(), tv.getPaddingTop(), tv.getPaddingRight(), tv.getPaddingBottom());
            press(tv, PRESS_SCALE);
        } catch (Throwable ignored) {}
    }

    // ------------------------------------------------------------------
    // Glass header helpers (reflection into NativeGlassView)
    // ------------------------------------------------------------------
    private static Object newGlassView(Context ctx, View backdrop) {
        try {
            Class<?> cls = Class.forName("aurabuyfix.NativeGlassView");
            Object v = cls.getConstructor(Context.class, boolean.class).newInstance(ctx, isDark(ctx));
            if (backdrop != null) {
                try {
                    cls.getMethod("setBackdropSource", View.class).invoke(v, backdrop);
                } catch (Throwable ignored) {}
            }
            return v;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void callOnGlass(Object g, String name, Class<?>[] types, Object... args) {
        if (g == null) return;
        try {
            g.getClass().getMethod(name, types).invoke(g, args);
        } catch (Throwable ignored) {}
    }

    /** For ReportUi standalone floating header background: 24dp capsule + 18dp blur + unified tint. */
    public static void styleReportHeaderGlass(Object glassObj, Context ctx) {
        if (glassObj == null || ctx == null) return;
        callOnGlass(glassObj, "setCornerRadiusPx", new Class<?>[]{float.class}, (float) cardRadiusPx(ctx));
        callOnGlass(glassObj, "setBlurDp", new Class<?>[]{float.class}, BLUR_BAR_DP);
        callOnGlass(glassObj, "setDrawRim", new Class<?>[]{boolean.class}, Boolean.TRUE);
        callOnGlass(glassObj, "setPressScaleEnabled", new Class<?>[]{boolean.class}, Boolean.FALSE);
        callOnGlass(glassObj, "setTintColor", new Class<?>[]{int.class}, glassTint(isDark(ctx)));
        callOnGlass(glassObj, "setClickable", new Class<?>[]{boolean.class}, Boolean.FALSE);
        try {
            View v = (View) glassObj;
            ViewGroup.LayoutParams lp = v.getLayoutParams();
            if (lp instanceof FrameLayout.LayoutParams) {
                FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) lp;
                flp.leftMargin = dp(ctx, 12f);
                flp.rightMargin = dp(ctx, 12f);
                flp.topMargin = dp(ctx, 4f);
                flp.bottomMargin = dp(ctx, 4f);
                flp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                v.setLayoutParams(flp);
            }
        } catch (Throwable ignored) {}
    }

    private static final String TAG_BUY_HDR_BG = "dt_buy_hdr_backdrop";

    /** For BuyGlassNativeHeader HeaderCtl: insert a full-width frosted capsule behind buttons and tabs. */
    public static void addBuyHeaderBackdrop(FrameLayout root) {
        if (root == null) return;
        try {
            Context ctx = root.getContext();
            for (int i = 0; i < root.getChildCount(); i++) {
                if (TAG_BUY_HDR_BG.equals(root.getChildAt(i).getTag())) {
                    return;
                }
            }
            // Use grandparent as backdrop source so the glass samples page content behind the header.
            View src = root.getParent() instanceof View ? (View) root.getParent() : null;
            View src2 = src != null && src.getParent() instanceof View ? (View) src.getParent() : src;
            Object g = newGlassView(ctx, src2);
            if (!(g instanceof View)) return;
            View gv = (View) g;
            gv.setTag(TAG_BUY_HDR_BG);
            gv.setClickable(false);
            gv.setLongClickable(false);
            gv.setEnabled(false);
            styleReportHeaderGlass(g, ctx);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            lp.leftMargin = dp(ctx, 12f);
            lp.rightMargin = dp(ctx, 12f);
            lp.topMargin = dp(ctx, 4f);
            lp.bottomMargin = dp(ctx, 4f);
            gv.setLayoutParams(lp);
            root.addView(gv, 0, lp);
        } catch (Throwable ignored) {}
    }

    /** For ReportUi top scrim NativeGlassView: unified frosted blur, theme tint, 24dp capsule margins. */
    public static void styleReportTopScrim(Object glassObj) {
        if (glassObj == null) return;
        try {
            View v = (View) glassObj;
            Context ctx = v.getContext();
            callOnGlass(glassObj, "setCornerRadiusPx", new Class<?>[]{float.class}, (float) cardRadiusPx(ctx));
            callOnGlass(glassObj, "setBlurDp", new Class<?>[]{float.class}, BLUR_BAR_DP);
            callOnGlass(glassObj, "setDrawRim", new Class<?>[]{boolean.class}, Boolean.TRUE);
            callOnGlass(glassObj, "setPressScaleEnabled", new Class<?>[]{boolean.class}, Boolean.FALSE);
            callOnGlass(glassObj, "setTintColor", new Class<?>[]{int.class}, glassTint(isDark(ctx)));
            callOnGlass(glassObj, "setClickable", new Class<?>[]{boolean.class}, Boolean.FALSE);
            ViewGroup.LayoutParams lp = v.getLayoutParams();
            if (lp instanceof FrameLayout.LayoutParams) {
                FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) lp;
                flp.leftMargin = dp(ctx, 12f);
                flp.rightMargin = dp(ctx, 12f);
                flp.topMargin = dp(ctx, 4f);
                v.setLayoutParams(flp);
            }
        } catch (Throwable ignored) {}
    }

    // ------------------------------------------------------------------
    // In-app lightweight capsule toast (WindowManager NOT_TOUCHABLE overlay)
    // ------------------------------------------------------------------
    private static Context getTopContext() {
        try {
            Class<?> c = Class.forName("aurabuyfix.AuraUiKit");
            Field f = c.getDeclaredField("sTopActivity");
            f.setAccessible(true);
            Object act = f.get(null);
            if (act instanceof Context) return (Context) act;
        } catch (Throwable ignored) {}
        return null;
    }

    private static Activity unwrapActivity(Context c) {
        while (c instanceof ContextWrapper && !(c instanceof Activity)) {
            Context next = ((ContextWrapper) c).getBaseContext();
            if (next == c) break;
            c = next;
        }
        return c instanceof Activity ? (Activity) c : null;
    }

    public static void showToast(final Context context, final String message) {
        if (message == null || message.length() == 0) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                doShowToast(context, message);
            }
        });
    }

    private static void doShowToast(Context context, String message) {
        WindowManager wm = null;
        View pill = null;
        try {
            Context top = getTopContext();
            Activity act = unwrapActivity(top != null ? top : context);
            if (act == null || act.isFinishing() || act.isDestroyed()) return;

            // Remove previous toast immediately
            removeCurrentToast();

            boolean dark = isDark(act);
            TextView tv = new TextView(act);
            tv.setText(message);
            tv.setTextColor(textPrimary(dark));
            tv.setTextSize(0, sp(13f) * sysDensity(act));
            tv.setGravity(Gravity.CENTER);
            tv.setMaxLines(2);
            tv.setMaxWidth(act.getResources().getDisplayMetrics().widthPixels - dp(act, 64f));
            tv.setPadding(dp(act, 18f), dp(act, 10f), dp(act, 18f), dp(act, 10f));
            tv.setClickable(false);
            tv.setFocusable(false);

            GradientDrawable bg = new GradientDrawable();
            bg.setColor(cardBg(dark));
            bg.setCornerRadius(cardRadiusPx(act));
            bg.setStroke(Math.max(1, dp(act, 1f)), divider(dark));
            tv.setBackground(bg);

            WindowManager.LayoutParams lp = new WindowManager.LayoutParams();
            lp.width = WindowManager.LayoutParams.WRAP_CONTENT;
            lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
            lp.type = WindowManager.LayoutParams.TYPE_APPLICATION_ATTACHED_DIALOG;
            lp.token = act.getWindow().getDecorView().getWindowToken();
            lp.format = PixelFormat.TRANSLUCENT;
            lp.flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                    | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                    | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN;
            lp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
            lp.y = dp(act, 96f);

            wm = act.getWindowManager();
            wm.addView(tv, lp);
            sToastView = tv;

            final View shown = tv;
            final WindowManager wmf = wm;
            pill = tv;
            if (animationsEnabled(act)) {
                tv.setAlpha(0f);
                tv.setTranslationY(dp(act, 10f));
                tv.animate().alpha(1f).translationY(0f).setDuration(180L).setInterpolator(FAST_OUT_SLOW_IN).start();
            }

            final Runnable hide = new Runnable() {
                @Override
                public void run() {
                    try {
                        if (sToastView != shown) return;
                        if (animationsEnabled(shown.getContext())) {
                            shown.animate().alpha(0f).setDuration(150L).setInterpolator(FAST_OUT_SLOW_IN).start();
                        }
                        MAIN.postDelayed(new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    if (sToastView == shown) sToastView = null;
                                    wmf.removeViewImmediate(shown);
                                } catch (Throwable ignored) {}
                            }
                        }, animationsEnabled(shown.getContext()) ? 160L : 0L);
                    } catch (Throwable ignored) {}
                }
            };
            sToastHide = hide;
            MAIN.postDelayed(hide, 1800L);
        } catch (Throwable t) {
            try {
                if (pill != null && pill.getParent() != null) ((ViewGroup) pill.getParent()).removeView(pill);
            } catch (Throwable ignored2) {}
        }
    }

    private static void removeCurrentToast() {
        try {
            if (sToastHide != null) MAIN.removeCallbacks(sToastHide);
            sToastHide = null;
            View v = sToastView;
            sToastView = null;
            if (v != null) {
                v.animate().cancel();
                if (v.getParent() instanceof ViewGroup) {
                    ((ViewGroup) v.getParent()).removeView(v);
                } else {
                    // Was added to WindowManager directly
                    try {
                        WindowManager wm = (WindowManager) v.getContext().getSystemService(Context.WINDOW_SERVICE);
                        wm.removeViewImmediate(v);
                    } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable ignored) {}
    }

    // ------------------------------------------------------------------
    // H5 purchased page: single token set, hide duplicate H5 tabs, shimmer loading
    // ------------------------------------------------------------------
    private static String hex(int color) {
        return String.format(Locale.US, "#%06x", (color & 0xFFFFFF));
    }

    private static String rgba(int color, float alpha) {
        return "rgba(" + Color.red(color) + "," + Color.green(color) + "," + Color.blue(color)
                + "," + String.format(Locale.US, "%.2f", alpha) + ")";
    }

    public static String patchBuyHtml(String str) {
        if (str == null) return null;
        try {
            Class<?> bgc = Class.forName("aurabuyfix.BuyGlassHeader");
            Object res = bgc.getMethod("patch", String.class).invoke(null, str);
            if (res instanceof String) str = (String) res;
        } catch (Throwable ignored) {}
        try {
            boolean dark = isDark(getTopContext());
            int page = pageBg(dark);
            int card = cardBg(dark);
            int tp = textPrimary(dark);
            int ts = textSecondary(dark);
            int acc = accent(dark);
            int skB = shimmerBase(dark);
            int skH = shimmerHighlight(dark);
            Context c = getTopContext();
            float scale = uiScale(c);
            if (scale < 0.65f) scale = 1.0f;
            String radiusPx = Math.round(24f * (c != null ? sysDensity(c) : 1f)) + "px";

            String overrideCss =
                    ":root{--bg:" + hex(page) + ";--card:" + hex(card) + ";--text:" + hex(tp)
                            + ";--text2:" + hex(ts) + ";--text3:" + hex(ts) + ";--retry-bg:" + hex(acc)
                            + ";--retry-text:#ffffff;--tab-bg:" + rgba(card, 0.85f) + "}"
                            + "html,body,#qapp{background:" + hex(page) + "!important;color:" + hex(tp) + "}"
                            + "#qapp{zoom:" + String.format(Locale.US, "%.3f", scale) + "}"
                            + ".tabs{display:none!important}"
                            + ".card{border-radius:" + radiusPx + ";background:" + hex(card) + ";border:1px solid " + rgba(tp, 0.07f) + ";box-shadow:none;transition:transform .12s cubic-bezier(.4,0,.2,1)}"
                            + ".card:active{transform:scale(.96)}"
                            + ".coverbox{border-radius:12px}"
                            + ".notice{font-size:12px;border-radius:12px}"
                            + ".name{font-size:16px}.sub{font-size:13px}.sub2,.dur{font-size:12px}.foot{font-size:11px}"
                            + ".ib:active,.retry:active{transform:scale(.96)!important;background:var(--ib-active)}"
                            + ".ib,.retry{transition:transform .12s cubic-bezier(.4,0,.2,1),background-color .12s}"
                            + ".retry{border-radius:" + radiusPx + ";padding:10px 22px;background:" + hex(acc) + "!important;color:#ffffff!important}"
                            + ".skcard{background:" + hex(card) + ";border-radius:" + radiusPx + ";padding:18px;margin:0 0 12px}"
                            + ".skbar{height:12px;border-radius:7px;background:linear-gradient(90deg," + hex(skB) + " 25%," + hex(skH) + " 50%," + hex(skB) + " 75%);background-size:200% 100%;animation:auraSk 1.15s linear infinite;margin-bottom:10px}"
                            + ".skbar:last-child{margin-bottom:0}"
                            + "@keyframes auraSk{0%{background-position:200% 0}100%{background-position:-200% 0}}";

            str = str.replace("CSS + '</style>'", "CSS + '" + overrideCss + "' + '</style>'");

            String oldLoading = "'<div class=\"state\"><div class=\"ico\">♪</div><div class=\"big\">正在同步已购内容…</div><div>正在从 QQ 音乐读取你的真实订单</div></div>'";
            String skHtml = "'<div class=\"skcard\"><div class=\"skbar\" style=\"width:52%;height:16px\"></div><div class=\"skbar\" style=\"width:100%\"></div><div class=\"skbar\" style=\"width:76%\"></div><div class=\"skbar\" style=\"width:100%;height:96px\"></div></div>"
                    + "<div class=\"skcard\"><div class=\"skbar\" style=\"width:100%\"></div><div class=\"skbar\" style=\"width:58%\"></div></div>'";
            str = str.replace(oldLoading, skHtml);
            str = str.replace("stroke-width=\"2.1\"", "stroke-width=\"2.3\"");
        } catch (Throwable ignored) {}
        return str;
    }
}
