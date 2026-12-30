package aurabuyfix;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.Choreographer;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;

public final class AuraProgress {
    private static final String SP_NAME = "aura_qq_progress";
    private static final String KEY_STYLE = "style";
    private static final List<String> OPTIONS = Arrays.asList("经典细线", "流光炫影", "圆润胶囊", "音浪律动", "刻度点阵");

    private static volatile boolean sInit = false;
    private static volatile int sStyle = 0;
    private static int sLastStyle = -1;
    private static Object styleStateState;

    private static Class<?> clsCt1, clsKh, clsZ7, clsV45, clsX45, clsXq6, clsXd5;
    private static Field fJ, fN, fK, fL, fP, fQ, fR;
    private static Method mDrawCtx, mCanvas, mGetCanvas, mSize, mColA0, mIq6Get, mX45H, mIq6Set, mIq6Val;
    private static Class<?> clsL50;
    private static Method mActivityCheck;

    private static float density = 2.75f;

    // Animation state
    private static float sPhaseSec = 0f;
    private static float sFlowScanPhase = 0f;
    private static float sActivitySmooth = 0f;
    private static float sDragSmooth = 0f;
    private static float sDragVel = 0f;
    private static float sDragSmoothMax = 1f;
    private static float sLevelSmooth = 0f;
    private static float sKnobAlpha = 1f;
    private static long sLastInteractMs = 0L;
    private static long sLastFrameMs = 0L;
    private static long sLastDrawMs = 0L;
    private static float sLastProgress = -1f;
    private static boolean sWasDragging = false;
    private static boolean sDraggingNow = false;
    private static Object sFrameState;
    private static boolean sFrameLoopPosted = false;

    private static final Paint PILL = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint PILL2 = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_RING = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_KNOB = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_LINE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF RECT = new RectF();

    private AuraProgress() {
    }

    public static List<String> options() {
        return OPTIONS;
    }

    public static boolean pcmNeeded() {
        ensureInit();
        try {
            return sStyle == 3 || ProgressEnhance.waveEnabled() || ProgressEnhance.chapterEnabled();
        } catch (Throwable t) {
            return sStyle == 3;
        }
    }

    private static synchronized void ensureInit() {
        if (sInit) return;
        try {
            density = android.content.res.Resources.getSystem().getDisplayMetrics().density;
            if (density <= 0f) density = 2.75f;
        } catch (Throwable ignored) {
        }
        try {
            clsXd5 = Class.forName("xd5");
            fJ = clsXd5.getField("j");
            fN = clsXd5.getField("n");
            fK = clsXd5.getField("k");
            fL = clsXd5.getField("l");
            fP = clsXd5.getField("p");
            fQ = clsXd5.getField("q");
            fR = clsXd5.getField("r");
            clsCt1 = Class.forName("ct1");
            mDrawCtx = clsCt1.getMethod("D0");
            mSize = clsCt1.getMethod("b");
            clsKh = Class.forName("kh");
            mCanvas = clsKh.getMethod("L");
            clsZ7 = Class.forName("z7");
            mGetCanvas = clsZ7.getMethod("a", Class.forName("rj0"));
            clsV45 = Class.forName("v45");
            mColA0 = clsV45.getMethod("a0", long.class);
            clsX45 = Class.forName("x45");
            mX45H = clsX45.getMethod("h");
            clsXq6 = Class.forName("iq6");
            mIq6Get = clsXq6.getMethod("getValue");
            mIq6Set = clsXq6.getMethod("setValue", Object.class);
            clsL50 = Class.forName("l50");
            mIq6Val = clsL50.getMethod("a", Class.forName("yd2"));
            try {
                Class<?> av = Class.forName("aurabuyfix.AudioViz");
                mActivityCheck = av.getMethod("isAudioActive");
            } catch (Throwable ignored2) {
            }
        } catch (Throwable t) {
            android.util.Log.w("AuraProgress", "initRefl failed: " + t);
        }
        try {
            android.content.Context ctx = appContext();
            if (ctx != null) {
                sStyle = clampStyle(ctx.getSharedPreferences(SP_NAME, 0).getInt(KEY_STYLE, 0));
            }
        } catch (Throwable ignored) {
        }
        sInit = true;
    }

    private static int clampStyle(int s) {
        return s < 0 ? 0 : (s > 4 ? 4 : s);
    }

    private static android.content.Context appContext() {
        try {
            Method m = Class.forName("aurabuyfix.Bridge").getMethod("getAppContext");
            return (android.content.Context) m.invoke(null);
        } catch (Throwable t) {
            try {
                Method m2 = Class.forName("aurabuyfix.HubEnv").getMethod("appContext");
                return (android.content.Context) m2.invoke(null);
            } catch (Throwable ignored) {
                return null;
            }
        }
    }

    private static android.content.SharedPreferences prefs() {
        android.content.Context c = appContext();
        return c == null ? null : c.getSharedPreferences(SP_NAME, 0);
    }

    public static int getStyleFast() {
        if (!sInit) ensureInit();
        if (SystemClock.uptimeMillis() - sLastPrefsCheckMs > 1500L) {
            sLastPrefsCheckMs = SystemClock.uptimeMillis();
            try {
                android.content.SharedPreferences sp = prefs();
                if (sp != null) sStyle = clampStyle(sp.getInt(KEY_STYLE, sStyle));
            } catch (Throwable ignored) {
            }
        }
        return sStyle;
    }

    private static long sLastPrefsCheckMs = 0L;

    public static void setStyle(int i) {
        sStyle = clampStyle(i);
        try {
            android.content.SharedPreferences sp = prefs();
            if (sp != null) sp.edit().putInt(KEY_STYLE, sStyle).apply();
        } catch (Throwable ignored) {
        }
        try {
            if (styleStateState != null) CRef.stSet(styleStateState, Integer.valueOf(sStyle));
        } catch (Throwable ignored) {
        }
        syncNativeOff(styleObj, sStyle == 0);
        scheduleFrames();
    }

    private static Object styleObj;

    public static int styleState() {
        if (styleStateState != null) {
            try {
                Object v = CRef.stGet(styleStateState);
                if (v instanceof Number) return ((Number) v).intValue();
            } catch (Throwable ignored) {
            }
        }
        return getStyleFast();
    }

    public static int styleState(Object obj) {
        styleObj = obj;
        int cur = getStyleFast();
        if (styleStateState == null) {
            try {
                styleStateState = CRef.mutableState(Integer.valueOf(cur));
            } catch (Throwable ignored) {
            }
        } else {
            try {
                Object v = CRef.stGet(styleStateState);
                if (v instanceof Number) cur = clampStyle(((Number) v).intValue());
            } catch (Throwable ignored) {
            }
        }
        syncNativeOff(obj, cur == 0);
        return cur;
    }

    public static Object onSelect() {
        return onSelect(styleObj);
    }

    public static Object onSelect(final Object obj) {
        styleObj = obj;
        if (styleStateState == null) {
            try {
                styleStateState = CRef.mutableState(Integer.valueOf(getStyleFast()));
            } catch (Throwable ignored) {
            }
        }
        try {
            return CRef.f1(new CRef.Cb1() {
                @Override
                public Object run(Object arg) {
                    int idx = -1;
                    if (arg instanceof Number) {
                        idx = ((Number) arg).intValue();
                    } else if (arg instanceof String) {
                        String s = (String) arg;
                        idx = OPTIONS.indexOf(s);
                        if (idx < 0) {
                            try {
                                idx = Integer.parseInt(s.trim());
                            } catch (Throwable ignored) {
                            }
                        }
                    }
                    if (idx >= 0) {
                        setStyle(idx);
                    }
                    return CRef.unit();
                }
            });
        } catch (Throwable t) {
            return null;
        }
    }

    private static java.lang.ref.WeakReference<Object> sLi0Ref;
    private static boolean sNativeSynced = false;
    private static java.lang.reflect.Constructor<?> cGn4;
    private static Field fGn4J;
    private static Method mLi0M;

    public static void syncNativeOff(Object obj, boolean z) {
        if (obj == null && sLi0Ref != null) obj = sLi0Ref.get();
        if (obj != null) sLi0Ref = new java.lang.ref.WeakReference<Object>(obj);
        if (obj == null) return;
        if (!sNativeSynced || z) {
            try {
                if (cGn4 == null) {
                    Class<?> cls = CRef.cls("gn4");
                    java.lang.reflect.Constructor<?> ctor = cls.getConstructor(int.class);
                    ctor.setAccessible(true);
                    cGn4 = ctor;
                    fGn4J = cls.getField("j");
                    Method method = obj.getClass().getMethod("M", CRef.cls("nc2"));
                    method.setAccessible(true);
                    mLi0M = method;
                }
                Object inst = cGn4.newInstance(Integer.valueOf(14));
                fGn4J.setInt(inst, 0);
                mLi0M.invoke(obj, inst);
                sNativeSynced = true;
            } catch (Throwable th) {
                android.util.Log.w("AuraProgress", "syncNativeOff err: " + th);
            }
        }
    }

    public static void scheduleFrames() {
        if (sFrameLoopPosted) return;
        sFrameLoopPosted = true;
        try {
            Choreographer.getInstance().postFrameCallback(new Choreographer.FrameCallback() {
                @Override
                public void doFrame(long frameTimeNanos) {
                    sFrameLoopPosted = false;
                    long now = SystemClock.uptimeMillis();
                    if (now - sLastDrawMs > 900L) {
                        return;
                    }
                    stepAnimations();
                    try {
                        if (sFrameState != null) {
                            float v = ((Number) CRef.stGet(sFrameState)).floatValue();
                            CRef.stSet(sFrameState, Float.valueOf(v + 0.0001f));
                            if (v > 100000f) CRef.stSet(sFrameState, Float.valueOf(0f));
                        }
                    } catch (Throwable ignored) {
                    }
                    scheduleFrames();
                }
            });
        } catch (Throwable t) {
            sFrameLoopPosted = false;
        }
    }

    public static void stepAnimations() {
        long now = SystemClock.uptimeMillis();
        float dt = sLastFrameMs == 0L ? 0.016f : Math.min(0.05f, Math.max(0.001f, (now - sLastFrameMs) / 1000f));
        sLastFrameMs = now;
        sPhaseSec += dt;
        if (sPhaseSec > 10000f) sPhaseSec -= 10000f;
        sFlowScanPhase = (sFlowScanPhase + dt * (0.5f + 0.35f * sActivitySmooth)) % 1f;

        float actTarget = isAudioActive() ? 1f : 0f;
        sActivitySmooth += (actTarget - sActivitySmooth) * (1f - (float) Math.exp(-dt / 0.3));

        float lv = 0.12f * sActivitySmooth;
        try {
            if (AudioLevelHolder.mLevel != null) {
                lv = ((Number) AudioLevelHolder.mLevel.invoke(null)).floatValue();
            }
        } catch (Throwable ignored) {
        }
        lv = Math.max(0f, Math.min(1f, lv));
        sLevelSmooth += (lv - sLevelSmooth) * (1f - (float) Math.exp(-dt / 0.1));

        if (sDraggingNow) {
            sDragSmooth += (1f - sDragSmooth) * (1f - (float) Math.exp(-dt / 0.07));
            sDragVel = 0f;
            sDragSmoothMax = Math.max(sDragSmoothMax, sDragSmooth);
        } else {
            float k = 34f * 34f;
            float c = 2f * 0.65f * 34f;
            sDragVel += ((0f - sDragSmooth) * k - sDragVel * c) * dt;
            sDragSmooth += sDragVel * dt;
            sDragSmoothMax = sDragSmoothMax * (1f - dt * 4f);
            if (sDragSmooth < -0.07f) sDragSmooth = -0.07f;
            if (sDragSmooth > 1.08f) sDragSmooth = 1.08f;
        }

        float minAlpha = (sStyle == 0 || sStyle == 2 || sStyle == 4) ? 0.35f : 0f;
        float targetAlpha = (sDraggingNow || !isAudioActive() || (now - sLastInteractMs) < 2000L) ? 1f : minAlpha;
        float tau = targetAlpha > sKnobAlpha ? 0.035f : 0.22f;
        sKnobAlpha += (targetAlpha - sKnobAlpha) * (1f - (float) Math.exp(-dt / tau));
        if (Math.abs(targetAlpha - sKnobAlpha) < 0.004f) sKnobAlpha = targetAlpha;
    }

    private static boolean isAudioActive() {
        try {
            if (mActivityCheck != null) return Boolean.TRUE.equals(mActivityCheck.invoke(null));
        } catch (Throwable ignored) {
        }
        return true;
    }

    private static final class AudioLevelHolder {
        static final Method mLevel = findLevel();
        static Method findLevel() {
            try {
                return Class.forName("aurabuyfix.AudioViz").getMethod("levelNow");
            } catch (Throwable t) {
                return null;
            }
        }
    }

    public static boolean onDraw(Object obj, Object obj2) {
        ensureInit();
        if (obj == null || obj2 == null) return false;
        Canvas canvas = null;
        float fw = 0f, fh = 0f;
        int fbColA = 0xFF3B85F5;
        try {
            // Observe frame state so Compose invalidates draw on Choreographer ticks.
            if (sFrameState == null) {
                try { sFrameState = CRef.mutableState(Float.valueOf(0f)); } catch (Throwable ignored) {}
            }
            try { if (sFrameState != null) CRef.stGet(sFrameState); } catch (Throwable ignored) {}

            Object dc = mDrawCtx.invoke(obj2, new Object[0]);
            if (dc == null) return false;
            Object rj = mCanvas.invoke(dc, new Object[0]);
            if (rj == null) return false;
            canvas = (Canvas) mGetCanvas.invoke(null, rj);
            if (canvas == null) return false;

            long sz = ((Number) mSize.invoke(obj2, new Object[0])).longValue();
            float f1 = Float.intBitsToFloat((int) (sz >> 32));
            float f2 = Float.intBitsToFloat((int) sz);
            if (f1 <= 0f || f2 <= 0f) {
                f1 = canvas.getWidth();
                f2 = canvas.getHeight();
            }
            fw = f1;
            fh = f2;
            if (f1 <= 1f || f2 <= 1f) return false;

            float f3 = Math.max(0f, Math.min(1f, fJ.getFloat(obj)));
            float f4 = Math.max(f3, Math.min(1f, fN.getFloat(obj)));
            boolean hasBuf = f4 > f3 + 0.002f;

            int colA = colorToInt(mColA0.invoke(null, Long.valueOf(fK.getLong(obj))));
            int colB = colorToInt(mColA0.invoke(null, Long.valueOf(fL.getLong(obj))));
            colA = opaqueIfZero(colA, 0xFF3B85F5);
            colB = opaqueIfZero(colB, colA);
            fbColA = colA;

            boolean dragging = false;
            try {
                Object pv = mIq6Get.invoke(fP.get(obj), new Object[0]);
                dragging = Boolean.TRUE.equals(pv);
            } catch (Throwable ignored) {
            }
            sDraggingNow = dragging;
            long now = SystemClock.uptimeMillis();
            if (dragging || sWasDragging || Math.abs(f3 - sLastProgress) > 0.08f) {
                sLastInteractMs = now;
            }
            sLastProgress = f3;
            sWasDragging = dragging;

            try {
                mX45H.invoke(fR.get(obj), new Object[0]);
            } catch (Throwable ignored) {
            }

            int style = styleState();
            if (style != sLastStyle) {
                sLastStyle = style;
                try {
                    syncNativeOff(obj, style == 0);
                } catch (Throwable ignored) {
                }
            }

            sLastDrawMs = now;
            stepAnimations();
            scheduleFrames();

            float centerY = f2 * 0.5f;
            float pad = Math.min(dp(4.8f), Math.max(dp(3.2f), Math.min(dp(11f), centerY - dp(0.8f)))) + dp(1.5f);
            float left = Math.max(0f, Math.min(pad, f1 * 0.12f));
            float right = f1 - left;
            if (right - left < f1 * 0.4f) {
                left = 0f;
                right = f1;
            }
            float prog = f3;
            float buf = f4;
            float sd = Math.max(0f, Math.min(1.06f, sDragSmooth));

            canvas.save();
            canvas.translate(0f, -dp(1.5f) * sd);
            try {
                try {
                    if (ProgressEnhance.waveEnabled()) {
                        ProgressEnhance.drawWaveform(canvas, left, right, centerY, Math.min(dp(38f), f2 * 0.85f), prog, buf, hasBuf, colA, colB, sLevelSmooth, sd);
                    }
                } catch (Throwable tw) {
                    android.util.Log.w("AuraProgress", "wave draw: " + tw);
                }

                switch (style) {
                    case 0:
                        drawClassic(canvas, left, right, centerY, prog, buf, hasBuf, colA, colB, sd);
                        break;
                    case 1:
                        drawFlowGlow(canvas, left, right, centerY, prog, buf, hasBuf, colA, colB, sd);
                        break;
                    case 2:
                        drawCapsule(canvas, left, right, centerY, prog, buf, hasBuf, colA, colB, sd);
                        break;
                    case 3:
                        drawRhythm(canvas, left, right, centerY, f2, prog, buf, hasBuf, colA, colB, sd, dragging);
                        break;
                    case 4:
                        drawTicks(canvas, left, right, centerY, prog, buf, hasBuf, colA, colB, sd);
                        break;
                    default:
                        drawClassic(canvas, left, right, centerY, prog, buf, hasBuf, colA, colB, sd);
                        break;
                }

                try {
                    if (ProgressEnhance.chapterEnabled()) {
                        float th = currentTrackThickness(style, f2, sd);
                        ProgressEnhance.drawChapters(canvas, left, right, centerY, th, prog, colA, colB);
                    }
                } catch (Throwable tc) {
                    android.util.Log.w("AuraProgress", "chap draw: " + tc);
                }

                if (sd > 0.02f || dragging) {
                    drawDragLanding(canvas, left, right, centerY, prog, colA, colB, sd);
                }
            } finally {
                canvas.restore();
            }
            return true;
        } catch (Throwable t) {
            android.util.Log.w("AuraProgress", "onDraw err: " + t);
            if (canvas != null && fw > 1f && fh > 1f) {
                try { drawEmergency(canvas, fw, fh, progFromField(obj), fbColA); } catch (Throwable ignored2) {}
                return true;
            }
            return false;
        }
    }

    private static float progFromField(Object obj) {
        try {
            if (obj != null && fJ != null) {
                float p = fJ.getFloat(obj);
                if (!Float.isNaN(p)) return Math.max(0f, Math.min(1f, p));
            }
        } catch (Throwable ignored) {}
        return 0f;
    }

    private static void drawEmergency(Canvas c, float w, float h, float p, int col) {
        PILL.setShader(null);
        PILL.setStyle(Paint.Style.FILL);
        float cy = h * 0.5f;
        float th = Math.max(dp(2f), Math.min(dp(3.2f), h * 0.2f));
        solid(PILL, withAlpha(col, 56));
        c.drawRoundRect(0f, cy - th * 0.5f, w, cy + th * 0.5f, th * 0.5f, th * 0.5f, PILL);
        solid(PILL, col);
        float endX = Math.max(th, Math.min(w, w * p));
        c.drawRoundRect(0f, cy - th * 0.5f, endX, cy + th * 0.5f, th * 0.5f, th * 0.5f, PILL);
        PILL.setColor(Color.WHITE);
        c.drawCircle(endX, cy, th * 0.55f, PILL);
    }

    private static float currentTrackThickness(int style, float f2, float sd) {
        float base;
        switch (style) {
            case 1:
                base = Math.min(dp(3.2f), f2 * 0.1f);
                break;
            case 2:
                base = Math.min(dp(5.6f), f2 * 0.2f);
                break;
            case 3:
                base = Math.min(dp(3f), f2 * 0.1f);
                break;
            case 4:
                base = dp(1.5f);
                break;
            default:
                base = Math.min(dp(2.2f), f2 * 0.08f);
                break;
        }
        return base * (1f + 0.22f * sd);
    }

    private static int opaqueIfZero(int c, int fallback) {
        if (c == 0 || (c >>> 24) == 0) {
            return fallback | 0xFF000000;
        }
        return c;
    }

    private static int colorToInt(Object o) {
        if (o instanceof Number) return ((Number) o).intValue();
        return 0;
    }

    private static float dp(float v) {
        return v * density;
    }

    private static int withAlpha(int color, int alpha) {
        int a = Math.max(0, Math.min(255, alpha));
        return Color.argb(a, Color.red(color), Color.green(color), Color.blue(color));
    }

    private static int lerpColor(int c1, int c2, float t) {
        t = Math.max(0f, Math.min(1f, t));
        int r = (int) (Color.red(c1) + (Color.red(c2) - Color.red(c1)) * t + 0.5f);
        int g = (int) (Color.green(c1) + (Color.green(c2) - Color.green(c1)) * t + 0.5f);
        int b = (int) (Color.blue(c1) + (Color.blue(c2) - Color.blue(c1)) * t + 0.5f);
        return Color.argb(255, Math.min(255, r), Math.min(255, g), Math.min(255, b));
    }

    private static void solid(Paint p, int color) {
        p.setShader(null);
        p.setStyle(Paint.Style.FILL);
        p.setColor(color);
    }

    private static void drawRound(Canvas c, float x0, float x1, float y, float h, int color) {
        if (x1 <= x0 + 0.2f || h <= 0.2f) return;
        solid(PILL, color);
        RECT.set(x0, y - h * 0.5f, x1, y + h * 0.5f);
        c.drawRoundRect(RECT, h * 0.5f, h * 0.5f, PILL);
    }

    private static void drawGradPill(Canvas c, float x0, float x1, float y, float h, int cStart, int cEnd) {
        if (x1 <= x0 + 0.2f || h <= 0.2f) return;
        solid(PILL2, cStart);
        PILL2.setShader(new LinearGradient(x0, y, Math.max(x0 + 1f, x1), y, cStart, cEnd, Shader.TileMode.CLAMP));
        RECT.set(x0, y - h * 0.5f, x1, y + h * 0.5f);
        c.drawRoundRect(RECT, h * 0.5f, h * 0.5f, PILL2);
        PILL2.setShader(null);
    }

    private static void drawOutlineRing(Canvas c, float x0, float x1, float y, float h, int color, float strokePx) {
        if (x1 <= x0 + 0.2f || h <= 0.2f) return;
        P_RING.setShader(null);
        P_RING.setStyle(Paint.Style.STROKE);
        P_RING.setStrokeWidth(strokePx);
        P_RING.setColor(color);
        RECT.set(x0, y - h * 0.5f, x1, y + h * 0.5f);
        float r = Math.max(0f, h * 0.5f - strokePx * 0.5f);
        c.drawRoundRect(RECT, h * 0.5f, h * 0.5f, P_RING);
        P_RING.setStyle(Paint.Style.FILL);
    }

    private static float breathFactor() {
        return 1f + 0.04f * sActivitySmooth * (1f - Math.min(1f, sDragSmooth)) * (float) Math.sin(2.0 * Math.PI * 1.2 * sPhaseSec);
    }

    private static void drawCircleAlpha(Canvas c, float cx, float cy, float r, int color, float alphaFactor) {
        if (r <= 0.05f || alphaFactor <= 0.005f) return;
        int baseA = (color >>> 24) & 0xFF;
        int a = Math.round(baseA * Math.min(1f, alphaFactor));
        if (a <= 0) return;
        solid(P_KNOB, withAlpha(color, a));
        c.drawCircle(cx, cy, r, P_KNOB);
    }

    private static void drawSliderRingGuard(Canvas c, float cx, float cy, float r) {
        P_RING.setShader(null);
        P_RING.setStyle(Paint.Style.STROKE);
        P_RING.setStrokeWidth(dp(1.5f));
        P_RING.setColor(Color.argb(0, 255, 255, 255));
        c.drawCircle(cx, cy, r, P_RING);
        P_RING.setStyle(Paint.Style.FILL);
    }

    private static void drawDragLanding(Canvas c, float left, float right, float cy, float prog, int colA, int colB, float sd) {
        float x = left + (right - left) * prog;
        float r0 = Math.max(dp(2.2f), dp(2.8f)) * (1f + 0.35f * sd);
        float phase = (sPhaseSec % 0.7f) / 0.7f;
        float rr = r0 + dp(10f) * phase;
        int alpha = (int) (90f * (1f - phase) * Math.min(1f, Math.max(sd, 0.3f)));
        if (alpha > 2) {
            P_LINE.setShader(null);
            P_LINE.setStyle(Paint.Style.STROKE);
            P_LINE.setStrokeWidth(Math.max(1f, dp(1f)));
            P_LINE.setColor(withAlpha(colA, alpha));
            c.drawCircle(x, cy, rr, P_LINE);
            P_LINE.setStyle(Paint.Style.FILL);
        }
        drawCircleAlpha(c, x, cy, r0 * 1.65f, withAlpha(colA, 46), sd);
        drawCircleAlpha(c, x, cy, r0, lerpColor(colA, Color.WHITE, 0.25f), 1f);
        drawCircleAlpha(c, x, cy, r0 * 0.45f, Color.WHITE, 1f);
        drawSliderRingGuard(c, x, cy, r0);
    }

    // Style 0: classic thin line (full-round ends, color lerp 35% end, dual-color white heart max(1dp, r*0.5), breath 1.2Hz +-4%)
    private static void drawClassic(Canvas c, float left, float right, float cy, float prog, float buf, boolean hasBuf, int colA, int colB, float sd) {
        float th = Math.min(dp(2.2f), 10f) * (1f + 0.22f * sd);
        float trackW = right - left;
        drawRound(c, left, right, cy, th, withAlpha(colA, 56));
        if (hasBuf) {
            drawRound(c, left, left + trackW * buf, cy, th, withAlpha(lerpColor(colA, Color.WHITE, 0.4f), 96));
        }
        float endX = left + trackW * prog;
        drawGradPill(c, left, endX, cy, th, colA, lerpColor(colA, colB, 0.35f));

        float rBase = Math.max(th * 0.5f, dp(2.6f)) * (1f + 0.35f * sd) * breathFactor();
        drawSliderRingGuard(c, endX, cy, rBase);
        drawCircleAlpha(c, endX, cy, rBase, colA, sKnobAlpha);
        drawCircleAlpha(c, endX, cy, Math.max(dp(1f), rBase * 0.5f), Color.WHITE, sKnobAlpha);
    }

    // Style 1: flow glow (outer glow alpha 18/30/46 x 4.2/2.6/1.7, end lerp 85%, scan 2s & activity-accelerated, dimmer inner flow + 1px edge)
    private static void drawFlowGlow(Canvas c, float left, float right, float cy, float prog, float buf, boolean hasBuf, int colA, int colB, float sd) {
        float th = Math.min(dp(3.2f), 12f) * (1f + 0.22f * sd);
        float trackW = right - left;
        drawRound(c, left, right, cy, th, withAlpha(colA, 44));
        float endX = left + trackW * prog;
        float maxGlowH = Math.min(dp(22f), Math.max(th * 1.7f, th * 1.2f));
        drawRound(c, left, endX, cy, Math.min(maxGlowH, th * 1.7f), withAlpha(colA, 18));
        drawRound(c, left, endX, cy, Math.min(maxGlowH, th * 2.6f), withAlpha(colA, 30));
        drawRound(c, left, endX, cy, Math.min(maxGlowH, th * 1.7f * 1.2f), withAlpha(colA, 46));

        int cMid = lerpColor(colA, colB, 0.85f);
        drawGradPill(c, left, endX, cy, th, colA, cMid);

        // Inner flowing scan light (base 2.0s period + activity acceleration via integrated sFlowScanPhase)
        if (endX - left > dp(6f)) {
            float span = Math.max(dp(14f), (endX - left) * 0.42f);
            float pos = left - span + (endX - left + span * 2f) * sFlowScanPhase;
            float hx0 = Math.max(left, pos);
            float hx1 = Math.min(endX, pos + span);
            if (hx1 > hx0 + 1f) {
                int innerCol = lerpColor(colA, colB, 0.5f);
                int aIn = Math.round(46f + 36f * sActivitySmooth);
                drawRound(c, hx0, hx1, cy, th * 0.52f, withAlpha(innerCol, aIn));
            }
        }
        // 1px bright highlight rim along played fill
        drawOutlineRing(c, left, endX, cy, th, Color.argb(70, 255, 255, 255), 1f);

        float rBase = Math.max(th * 0.62f, dp(3.1f)) * (1f + 0.35f * sd);
        drawCircleAlpha(c, endX, cy, rBase * 2.2f, withAlpha(colA, 46), sKnobAlpha);
        drawCircleAlpha(c, endX, cy, rBase * 1.55f, withAlpha(cMid, 96), sKnobAlpha);
        drawCircleAlpha(c, endX, cy, rBase, lerpColor(colA, Color.WHITE, 0.42f), sKnobAlpha);
        drawCircleAlpha(c, endX, cy, rBase * 0.48f, Color.WHITE, sKnobAlpha);
        drawSliderRingGuard(c, endX, cy, rBase);
    }

    // Style 2: capsule (base alpha 46 + bottom 1px darker stroke, end lerp 65%, top inner highlight inset 0.8dp white 16%, ring+heart+halo)
    private static void drawCapsule(Canvas c, float left, float right, float cy, float prog, float buf, boolean hasBuf, int colA, int colB, float sd) {
        float th = Math.min(dp(5.6f), 20f) * (1f + 0.22f * sd);
        float trackW = right - left;
        drawRound(c, left, right, cy, th, withAlpha(colA, 46));
        // bottom 1px darker same-hue stroke
        P_RING.setShader(null);
        P_RING.setStyle(Paint.Style.STROKE);
        P_RING.setStrokeWidth(1f);
        P_RING.setColor(Color.argb(90, Color.red(colA) / 2, Color.green(colA) / 2, Color.blue(colA) / 2));
        RECT.set(left + 0.5f, cy - th * 0.5f + 0.5f, right - 0.5f, cy + th * 0.5f - 0.5f);
        c.drawRoundRect(RECT, (th - 1f) * 0.5f, (th - 1f) * 0.5f, P_RING);
        P_RING.setStyle(Paint.Style.FILL);

        if (hasBuf) {
            drawRound(c, left, left + trackW * buf, cy, th * 0.92f, withAlpha(lerpColor(colA, Color.WHITE, 0.42f), 72));
        }
        float endX = left + trackW * prog;
        int endCol = lerpColor(colA, colB, 0.65f);
        drawGradPill(c, left, endX, cy, th, colA, endCol);

        // Top inner highlight: upper-half pill inset top by 0.8dp, white alpha 41 (~16%)
        if (endX - left > dp(4f) && th > dp(1.6f)) {
            float topY = cy - th * 0.5f + dp(0.8f);
            float botY = cy + th * 0.12f;
            if (botY - topY > 1f) {
                solid(PILL, Color.argb(41, 255, 255, 255));
                RECT.set(left, topY, endX, botY);
                float rr = (botY - topY) * 0.5f;
                c.drawRoundRect(RECT, rr, rr, PILL);
            }
        }

        float rBase = Math.max(th * 0.56f, dp(3f)) * (1f + 0.35f * sd) * breathFactor();
        float a = sKnobAlpha;
        drawCircleAlpha(c, endX, cy, rBase * 2.05f, withAlpha(colA, 48), a);
        drawCircleAlpha(c, endX, cy, rBase * 1.55f, withAlpha(colA, 36), a);
        drawCircleAlpha(c, endX, cy, rBase, Color.argb(Math.round(255 * a), 255, 255, 255), 1f);
        drawCircleAlpha(c, endX, cy, rBase * 0.64f, colA, a);
        drawCircleAlpha(c, endX, cy, rBase * 0.26f, Color.WHITE, a);
        drawSliderRingGuard(c, endX, cy, rBase);
    }

    // Style 3: rhythm (52 bars, max 0.92, freq 1.8, played alpha 232 + top 1px highlight, drag extra +10%, buffer static, unplayed alpha 54)
    private static void drawRhythm(Canvas c, float left, float right, float cy, float f2, float prog, float buf, boolean hasBuf, int colA, int colB, float sd, boolean dragging) {
        int count = 52;
        float trackW = right - left;
        float step = trackW / count;
        float bw = Math.min(dp(3.2f), step * 0.58f) * (1f + 0.22f * sd);
        float maxBarH = Math.min(dp(38f), f2 * 0.92f);
        float minBarH = dp(3.2f);
        PILL.setShader(null);
        PILL.setStyle(Paint.Style.FILL);

        for (int i = 0; i < count; i++) {
            float frac = (i + 0.5f) / count;
            float bx = left + trackW * frac;
            float h;
            int color;
            boolean played = frac <= prog;
            boolean inBuf = !played && hasBuf && frac <= buf;
            if (played) {
                float p1 = (float) Math.sin(sPhaseSec * ((1.8f * sActivitySmooth) + 0.55f) * 6.2831855f * 0.35 + i * 0.71);
                float p2 = (float) Math.sin(sPhaseSec * 4.3 + i * 1.37);
                float env = (float) (0.55 + 0.45 * Math.sin(sPhaseSec * 1.7 + i * 0.29));
                float w = 0.5f + 0.35f * p1 + 0.15f * p2;
                float lv = Math.max(w * (0.42f + 0.58f * env) * sActivitySmooth, sLevelSmooth * 0.55f * env + 0.18f * sActivitySmooth);
                h = minBarH + (maxBarH - minBarH) * Math.min(1f, lv);
                h *= (1f + 0.10f * sd);
                color = withAlpha(lerpColor(colA, colB, Math.min(1f, frac * 1.4f)), 232);
            } else if (inBuf) {
                // Static buffer bars: no time-based oscillation
                float staticProfile = 0.55f + 0.45f * (float) Math.sin(i * 0.83);
                h = minBarH + (maxBarH - minBarH) * 0.38f * staticProfile;
                h *= (1f + 0.10f * sd * 0.5f);
                color = withAlpha(lerpColor(colA, Color.WHITE, 0.28f), 92);
            } else {
                float staticProfile = 0.5f + 0.5f * (float) Math.cos(i * 0.91);
                h = minBarH * (0.85f + 0.45f * staticProfile);
                color = withAlpha(colA, 54);
            }
            h = Math.min(h, maxBarH * (1f + 0.1f * sd));
            solid(PILL, color);
            float r = Math.min(dp(1f), bw * 0.5f);
            RECT.set(bx - bw * 0.5f, cy - h * 0.5f, bx + bw * 0.5f, cy + h * 0.5f);
            c.drawRoundRect(RECT, r, r, PILL);
            if (played && h > dp(4f)) {
                // 1px bright line at bar top
                P_LINE.setShader(null);
                P_LINE.setStyle(Paint.Style.STROKE);
                P_LINE.setStrokeWidth(1f);
                P_LINE.setColor(Color.argb(95, 255, 255, 255));
                c.drawLine(bx - bw * 0.32f, cy - h * 0.5f + 1f, bx + bw * 0.32f, cy - h * 0.5f + 1f, P_LINE);
            }
        }
        // Style 3 knob only appears on drag/press (handled by drawDragLanding too)
        if (dragging) {
            float x = left + trackW * prog;
            float r = dp(2.8f) * (1f + 0.35f * sd);
            drawCircleAlpha(c, x, cy, r * 1.9f, withAlpha(colA, 48), Math.max(0f, sKnobAlpha));
        }
    }

    // Style 4: tick dot matrix (1.5dp full-round base track alpha 54, n=max(16, round(w/6dp)), unplayed r0.75dp alpha 50, buffer r0.75 alpha 78, played r1.25 gradient)
    private static void drawTicks(Canvas c, float left, float right, float cy, float prog, float buf, boolean hasBuf, int colA, int colB, float sd) {
        float lineH = dp(1.5f) * (1f + 0.22f * sd);
        float trackW = right - left;
        drawRound(c, left, right, cy, lineH, withAlpha(colA, 54));

        int n = Math.max(16, Math.round(trackW / dp(6f)));
        float rPlay = dp(1.25f) * (1f + 0.12f * sd);
        float rSmall = dp(0.75f);
        for (int i = 0; i < n; i++) {
            float f = (n <= 1) ? 0f : (float) i / (n - 1);
            float x = left + trackW * f;
            if (f <= prog) {
                solid(PILL, lerpColor(colA, colB, f));
                c.drawCircle(x, cy, rPlay, PILL);
            } else if (hasBuf && f <= buf) {
                solid(PILL, withAlpha(colA, 78));
                c.drawCircle(x, cy, rSmall, PILL);
            } else {
                solid(PILL, withAlpha(colA, 50));
                c.drawCircle(x, cy, rSmall, PILL);
            }
        }

        // Current progress highlight dot: 3.2dp core + 2 outer halo circles + breath
        float hx = left + trackW * prog;
        float rCore = dp(1.6f) * (1f + 0.35f * sd) * breathFactor();
        float haloA = Math.max(0.35f, sKnobAlpha);
        drawCircleAlpha(c, hx, cy, rCore * 3.2f, withAlpha(colA, 46), haloA);
        drawCircleAlpha(c, hx, cy, rCore * 2.1f, withAlpha(lerpColor(colA, colB, 0.5f), 48), haloA);
        drawCircleAlpha(c, hx, cy, rCore, lerpColor(colA, colB, prog), 1f);
        drawCircleAlpha(c, hx, cy, Math.max(dp(0.8f), rCore * 0.48f), Color.WHITE, 0.95f);
        drawSliderRingGuard(c, hx, cy, rCore);
    }
}
