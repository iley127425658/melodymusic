package aurabuyfix;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Shader;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Lyric line render styles hooked at the head of j14.a (draws one lyric line's StaticLayout).
 *
 * Verified native contract (j14.a / iy3 / rh5):
 *  - iy3.a   : lyric text String
 *  - iy3.g/h : per-word start/end times in ms
 *  - iy3.i   : per-word cumulative char end index
 *  - iy3.b(I): fractional char position in [0, text.length]
 *  - rh5.v(alpha, mix, tr) : packed android.graphics.Color long -> Paint.setColor(long)
 *  - rh5.B(alpha)          : current/highlight accent color as packed Color long
 * Every pass draws a whole wrapped sub-line [ls, le) in ONE drawTextRun call and uses horizontal
 * clipRect for partial progress, so glyph positions and kerning match StaticLayout pixel-for-pixel
 * (no per-word seams, no missing punctuation, no overlapping double draws).
 */
public final class LyricStyleFx {
    private static final String TAG = "AuraLyricStyle";
    private static final String PREF_FILE = "aura_lyric_style_fx";
    private static final String PREF_KEY = "mode";

    private static volatile int sCachedMode = 0;
    private static volatile long sModeLoadedMs = 0L;
    private static SharedPreferences sPrefs = null;

    private static boolean sReflectOk = false;
    private static Method mIyPos;        // iy3.b(int): float char position
    private static Method mRh5V;         // rh5.v(float, float, boolean): long packed Color
    private static Method mRh5B;         // rh5.B(float): long packed Color
    private static Field fText;          // iy3.a String
    private static Field fStarts;        // iy3.g int[] (ms)
    private static Field fEnds;          // iy3.h int[] (ms)
    private static Field fOffsets;       // iy3.i int[] (char end index)
    private static Field fLineStart;     // iy3.d int ms
    private static Field fLineEnd;       // iy3.e int ms
    private static Field fDensity;       // hi5.J float
    private static Field fTheme;         // hi5.D d14
    private static Field fAccentC;       // d14.c int
    private static Field fAccentD;       // d14.d int
    private static Field fRh5View;       // rh5.j hi5

    // Cached shaders (reused across frames)
    private static LinearGradient sFillGrad = null;
    private static float sFillX0, sFillX1;
    private static int sFillC0, sFillC1, sFillAlpha = -1;

    private static LinearGradient sSheenGrad = null;
    private static int sSheenTint = -1;
    private static int sSheenCoreCol = -1;
    private static final Matrix sSheenMat = new Matrix();
    private static final float[] sSheenPos = {0.0f, 0.34f, 0.5f, 0.66f, 1.0f};

    private LyricStyleFx() {
    }

    private static Context appContext() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getDeclaredMethod("currentApplication");
            m.setAccessible(true);
            Object app = m.invoke(null);
            if (app instanceof Context) {
                return ((Context) app).getApplicationContext();
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static SharedPreferences prefs() {
        SharedPreferences p = sPrefs;
        if (p != null) return p;
        Context ctx = appContext();
        if (ctx != null) {
            p = ctx.getSharedPreferences(PREF_FILE, Context.MODE_PRIVATE);
            sPrefs = p;
        }
        return p;
    }

    public static int readMode() {
        SharedPreferences p = prefs();
        if (p != null) {
            try {
                return clamp(p.getInt(PREF_KEY, 0), 0, 4);
            } catch (Throwable ignored) {
            }
        }
        return 0;
    }

    private static int currentMode() {
        long now = System.currentTimeMillis();
        if (now - sModeLoadedMs > 350L) {
            sModeLoadedMs = now;
            sCachedMode = readMode();
        }
        return sCachedMode;
    }

    public static void saveMode(int mode) {
        int m = clamp(mode, 0, 4);
        sCachedMode = m;
        sModeLoadedMs = System.currentTimeMillis();
        try {
            SharedPreferences p = prefs();
            if (p != null) p.edit().putInt(PREF_KEY, m).commit();
        } catch (Throwable t) {
            Log.w(TAG, "saveMode err: " + t);
        }
    }

    private static void initReflect() throws Throwable {
        if (sReflectOk) return;
        Class<?> cIy3 = Class.forName("iy3");
        fText = cIy3.getField("a");
        fStarts = cIy3.getField("g");
        fEnds = cIy3.getField("h");
        fOffsets = cIy3.getField("i");
        fLineStart = cIy3.getField("d");
        fLineEnd = cIy3.getField("e");
        mIyPos = cIy3.getMethod("b", Integer.TYPE);

        Class<?> cHi5 = Class.forName("hi5");
        fTheme = cHi5.getField("D");
        fDensity = cHi5.getField("J");

        Class<?> cD14 = Class.forName("d14");
        fAccentC = cD14.getField("c");
        fAccentD = cD14.getField("d");

        Class<?> cRh5 = Class.forName("rh5");
        mRh5V = cRh5.getMethod("v", Float.TYPE, Float.TYPE, Boolean.TYPE);
        mRh5B = cRh5.getMethod("B", Float.TYPE);
        fRh5View = cRh5.getField("j");
        sReflectOk = true;
    }

    public static boolean onWordDraw(Object selfJ14, Canvas canvas, Object iy3Obj, StaticLayout layout,
                                     TextPaint paint, float[] xs, float active, float sungAlpha,
                                     float unsungAlpha, float animScale, int isTr, int timeMs,
                                     Object cm2Obj, Object rh5Obj) {
        try {
            int mode = currentMode();
            if (mode < 1 || mode > 4) return false;
            if (canvas == null || layout == null || paint == null || iy3Obj == null || rh5Obj == null) return false;
            initReflect();

            String text = (String) fText.get(iy3Obj);
            if (text == null || text.length() == 0 || layout.getLineCount() == 0) return false;

            float density = readDensity(rh5Obj);
            Object viewObj = fRh5View.get(rh5Obj);
            int accentC = fAccentC.getInt(fTheme.get(viewObj));
            int accentD = fAccentD.getInt(fTheme.get(viewObj));

            float charPos = fractionalCharPos(iy3Obj, timeMs, text.length());
            boolean tr = isTr == 1;
            float uAlpha = clamp(unsungAlpha, 0.0f, 1.0f);
            float sAlpha = clamp(sungAlpha, 0.0f, 1.0f);

            int lineCount = layout.getLineCount();
            for (int li = 0; li < lineCount; li++) {
                int ls = layout.getLineStart(li);
                int le = layout.getLineEnd(li);
                if (le <= ls) continue;
                float baseline = layout.getLineBaseline(li);
                float xLeft = layout.getLineLeft(li);
                float xRight = layout.getLineRight(li);
                float top = layout.getLineTop(li);
                float bot = layout.getLineBottom(li);
                float lineW = Math.max(1f, xRight - xLeft);
                float fillX = lineProgressX(layout, li, ls, le, charPos, xLeft, xRight);

                if (mode == 1) {
                    drawUnsungLine(canvas, text, paint, rh5Obj, uAlpha, tr, ls, le, xLeft, baseline);
                    if (fillX > xLeft + 0.5f) {
                        int save = canvas.save();
                        canvas.clipRect(Math.min(xLeft, fillX) - 1f, top - 2f, Math.max(xLeft, fillX) + 0.5f, bot + 2f);
                        paint.setStyle(Paint.Style.FILL);
                        paint.setShader(getFillGrad(xLeft, xRight, accentC, accentD, Math.round(sAlpha * 255f)));
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        paint.setShader(null);
                        canvas.restoreToCount(save);
                    }
                } else if (mode == 2) {
                    drawUnsungLine(canvas, text, paint, rh5Obj, uAlpha, tr, ls, le, xLeft, baseline);
                    if (fillX > xLeft + 0.5f) {
                        int save = canvas.save();
                        canvas.clipRect(xLeft - 1f, top - 2f, fillX + 0.5f, bot + 2f);
                        setNativeColor(paint, rh5Obj, sAlpha, clamp01(active), tr, withAlpha(accentC, Math.round(sAlpha * 255f)));
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        canvas.restoreToCount(save);
                    }
                    drawCharPop(canvas, iy3Obj, text, layout, paint, rh5Obj, charPos, timeMs, ls, le, baseline,
                            sAlpha, accentC);
                } else if (mode == 3) {
                    drawUnsungLine(canvas, text, paint, rh5Obj, uAlpha, tr, ls, le, xLeft, baseline);
                    if (fillX > xLeft + 0.5f) {
                        float pulse = 0.90f + 0.10f * (float) Math.sin(timeMs * 0.0065);
                        float glowR = (5.5f + 3.5f * clamp01(active)) * density * pulse;
                        int glowAlpha = Math.round(clamp(95f + 60f * clamp01(active), 60f, 165f) * sAlpha);
                        int glowCol = withAlpha(accentC, glowAlpha);

                        int save = canvas.save();
                        canvas.clipRect(xLeft - density * 10f, top - density * 6f,
                                fillX + density * 4f, bot + density * 6f);
                        paint.setShader(null);
                        paint.setStyle(Paint.Style.FILL);
                        Long accentLong = invokeRh5B(rh5Obj, sAlpha);
                        if (accentLong != null) paint.setColor(accentLong.longValue());
                        else paint.setColor(withAlpha(accentC, Math.round(sAlpha * 255f)));
                        paint.setShadowLayer(glowR, 0f, 0f, glowCol);
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        paint.clearShadowLayer();

                        setNativeColor(paint, rh5Obj, sAlpha, Math.max(clamp01(active), 0.35f), tr,
                                withAlpha(accentC, Math.round(sAlpha * 255f)));
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        canvas.restoreToCount(save);
                    }
                } else {
                    drawUnsungLine(canvas, text, paint, rh5Obj, uAlpha, tr, ls, le, xLeft, baseline);
                    if (fillX > xLeft + 0.5f) {
                        int save = canvas.save();
                        canvas.clipRect(xLeft - 1f, top - 2f, fillX + 0.5f, bot + 2f);
                        setNativeColor(paint, rh5Obj, sAlpha, 0.12f, tr, withAlpha(accentC, Math.round(sAlpha * 255f)));
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        canvas.restoreToCount(save);
                    }
                    if (active > 0.02f) {
                        float strength = clamp01(active);
                        paint.setStyle(Paint.Style.FILL);
                        paint.setShader(getSheenGrad(lineW, accentC, density, timeMs, strength));
                        float sheenLimit = Math.min(xRight, Math.max(fillX, xLeft + lineW * 0.35f * strength));
                        int save = canvas.save();
                        canvas.clipRect(xLeft - 1f, top - 2f, sheenLimit + 1f, bot + 2f);
                        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
                        canvas.restoreToCount(save);
                        paint.setShader(null);
                    }
                }
            }

            paint.setShader(null);
            paint.clearShadowLayer();
            paint.setStyle(Paint.Style.FILL);
            return true;
        } catch (Throwable t) {
            try {
                StartupGuard.logHookError(t);
            } catch (Throwable ignored) {
            }
            try {
                paint.setShader(null);
                paint.clearShadowLayer();
                paint.setStyle(Paint.Style.FILL);
            } catch (Throwable ignored) {
            }
            return false;
        }
    }

    private static void drawUnsungLine(Canvas canvas, String text, TextPaint paint, Object rh5Obj,
                                       float uAlpha, boolean tr, int ls, int le, float xLeft, float baseline) {
        paint.setShader(null);
        paint.clearShadowLayer();
        paint.setStyle(Paint.Style.FILL);
        setNativeColor(paint, rh5Obj, uAlpha, 0.0f, tr, Color.argb(Math.round(uAlpha * 255f), 210, 210, 210));
        canvas.drawTextRun(text, ls, le, ls, le, xLeft, baseline, false, paint);
    }

    private static void setNativeColor(TextPaint paint, Object rh5Obj, float alpha, float mix,
                                       boolean tr, int fallbackArgb) {
        try {
            Object res = mRh5V.invoke(rh5Obj, Float.valueOf(clamp01(alpha)),
                    Float.valueOf(clamp01(mix)), Boolean.valueOf(tr));
            if (res instanceof Long) {
                paint.setColor(((Long) res).longValue());
                return;
            }
        } catch (Throwable ignored) {
        }
        paint.setColor(fallbackArgb);
    }

    private static Long invokeRh5B(Object rh5Obj, float alpha) {
        try {
            Object res = mRh5B.invoke(rh5Obj, Float.valueOf(clamp01(alpha)));
            if (res instanceof Long) return (Long) res;
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static float lineProgressX(StaticLayout layout, int li, int ls, int le,
                                       float charPos, float xLeft, float xRight) {
        if (charPos <= ls) return xLeft;
        if (charPos >= le) return xRight;
        int i0 = (int) Math.floor(charPos);
        if (i0 < ls) i0 = ls;
        if (i0 >= le) return xRight;
        float frac = clamp01(charPos - i0);
        float xa = primaryX(layout, i0, xLeft);
        float xb = (i0 + 1 >= le) ? xRight : primaryX(layout, i0 + 1, xRight);
        float f = xa + (xb - xa) * frac;
        return clamp(f, Math.min(xLeft, xRight), Math.max(xLeft, xRight));
    }

    private static float primaryX(StaticLayout layout, int offset, float fallback) {
        try {
            int max = layout.getText() != null ? layout.getText().length() : offset;
            if (offset < 0) offset = 0;
            if (offset > max) offset = max;
            return layout.getPrimaryHorizontal(offset);
        } catch (Throwable t) {
            return fallback;
        }
    }

    private static void drawCharPop(Canvas canvas, Object iy3Obj, String text, StaticLayout layout,
                                    TextPaint paint, Object rh5Obj, float charPos, int timeMs,
                                    int ls, int le, float baseline, float sAlpha, int accentC) {
        if (charPos <= ls || charPos >= le) return;
        int ci = (int) Math.floor(charPos);
        if (ci < ls || ci >= le) return;

        float t = charPos - ci;
        try {
            int[] offs = (int[]) fOffsets.get(iy3Obj);
            int[] starts = (int[]) fStarts.get(iy3Obj);
            int[] ends = (int[]) fEnds.get(iy3Obj);
            if (offs != null && starts != null && ends != null && offs.length == starts.length && offs.length == ends.length) {
                for (int w = 0; w < offs.length; w++) {
                    int c0 = w == 0 ? 0 : offs[w - 1];
                    int c1 = offs[w];
                    if (ci >= c0 && ci < c1) {
                        int ws = starts[w], we = ends[w];
                        if (timeMs >= ws && timeMs < we && we > ws) {
                            t = (timeMs - ws) / (float) (we - ws);
                        }
                        break;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        t = clamp01(t);
        float env = (1f - t) * (float) Math.sin(t * Math.PI);
        float scale = 1f + 0.52f * env;

        int lineIdx = layout.getLineForOffset(ci);
        float fallbackX = layout.getLineLeft(lineIdx);
        float x0 = primaryX(layout, ci, fallbackX);
        float x1 = primaryX(layout, ci + 1, x0 + paint.getTextSize());
        float charW = Math.max(8f, x1 - x0);
        float cx = (x0 + x1) * 0.5f;
        float cy = baseline - paint.getTextSize() * 0.32f;
        float halfSpan = charW * 0.56f;

        int lStart = layout.getLineStart(lineIdx);
        int lEnd = layout.getLineEnd(lineIdx);
        float lineLeft = layout.getLineLeft(lineIdx);

        int save = canvas.save();
        canvas.clipRect(cx - halfSpan * scale, baseline - paint.getTextSize() * 1.6f,
                cx + halfSpan * scale, baseline + paint.getTextSize() * 0.45f);
        canvas.scale(scale, scale, cx, cy);
        paint.setShader(null);
        paint.setStyle(Paint.Style.FILL);
        Long cLong = invokeRh5B(rh5Obj, Math.max(sAlpha, 0.85f));
        if (cLong != null) paint.setColor(cLong.longValue());
        else paint.setColor(withAlpha(accentC, 255));
        canvas.drawTextRun(text, lStart, lEnd, lStart, lEnd, lineLeft, baseline, false, paint);
        canvas.restoreToCount(save);
    }

    private static LinearGradient getFillGrad(float x0, float x1, int accentC, int accentD, int alpha) {
        int a = clamp(alpha, 0, 255);
        int c0 = withAlpha(lerpColor(accentC, -1, 0.10f), a);
        int c1 = withAlpha(lerpColor(accentC, accentD, 0.45f), a);
        if (sFillGrad == null || sFillAlpha != a || sFillC0 != c0 || sFillC1 != c1
                || Math.abs(sFillX0 - x0) > 0.5f || Math.abs(sFillX1 - x1) > 0.5f) {
            sFillGrad = new LinearGradient(x0, 0f, Math.max(x0 + 1f, x1), 0f, c0, c1, Shader.TileMode.CLAMP);
            sFillX0 = x0; sFillX1 = x1; sFillC0 = c0; sFillC1 = c1; sFillAlpha = a;
        }
        return sFillGrad;
    }

    private static LinearGradient getSheenGrad(float lineW, int accentC, float density,
                                              int timeMs, float strength) {
        int coreCol = withAlpha(lerpColor(accentC, -1, 0.82f), Math.round(205f * strength));
        if (sSheenGrad == null || sSheenTint != accentC || sSheenCoreCol != coreCol) {
            int edge = withAlpha(accentC, 0);
            int soft = withAlpha(lerpColor(accentC, -1, 0.55f), Math.round(85f * strength));
            sSheenGrad = new LinearGradient(-1f, 0f, 1f, 0f,
                    new int[]{edge, soft, coreCol, soft, edge}, sSheenPos, Shader.TileMode.CLAMP);
            sSheenTint = accentC;
            sSheenCoreCol = coreCol;
        }
        float bandHalf = Math.max(density * 46f, lineW * 0.34f);
        long period = 2700L;
        float phase = (((long) timeMs % period) + period) % period / (float) period;
        float center = -bandHalf + phase * (lineW + bandHalf * 2f);
        sSheenMat.reset();
        sSheenMat.setScale(bandHalf, 1f);
        sSheenMat.postTranslate(center, 0f);
        sSheenGrad.setLocalMatrix(sSheenMat);
        return sSheenGrad;
    }

    private static float readDensity(Object rh5Obj) {
        try {
            Object view = fRh5View.get(rh5Obj);
            if (view != null) {
                float j = fDensity.getFloat(view);
                if (j > 0.1f && j < 10.0f) return j;
            }
        } catch (Throwable ignored) {
        }
        return 3.0f;
    }

    private static float fractionalCharPos(Object iy3Obj, int timeMs, int len) {
        try {
            Object r = mIyPos.invoke(iy3Obj, Integer.valueOf(timeMs));
            if (r instanceof Float) {
                float f = ((Float) r).floatValue();
                if (!Float.isNaN(f)) return clamp(f, 0.0f, (float) len);
            }
        } catch (Throwable ignored) {
        }
        try {
            int d = fLineStart.getInt(iy3Obj);
            int e = Math.max(d + 1, fLineEnd.getInt(iy3Obj));
            float p = (timeMs - d) / (float) (e - d);
            return clamp(p, 0.0f, 1.0f) * len;
        } catch (Throwable t) {
            return 0.0f;
        }
    }

    private static int lerpColor(int a, int b, float t) {
        float f = clamp01(t);
        int r = Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * f);
        int g = Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * f);
        int bl = Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * f);
        return Color.rgb(r, g, bl);
    }

    private static int withAlpha(int color, int alpha) {
        return Color.argb(clamp(alpha, 0, 255), Color.red(color), Color.green(color), Color.blue(color));
    }

    private static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static float clamp01(float v) {
        return clamp(v, 0.0f, 1.0f);
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }
}
