package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.widget.Toast;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * Swipe right on a song row root Row (tk3.p root containers before qr5.B materializeModifier).
 * Reveals a stationary purple "下一首播放" block underneath while the row slides right.
 * Release past threshold -> xk6 case 0 (exact native Play Next pipeline).
 */
public final class SwipeNext {
    private static final int GROUP_KEY_BASE = 0x5A17C100;

    private static boolean sRefsTried = false;
    private static boolean sBroken = false;

    private static Method mModThen;
    private static Method mDrawBehind;
    private static Method mGraphicsLayer;
    private static Method mDraggable;
    private static Method mRememberDraggable;
    private static Object sHorizontal;

    private static Method mDrawCtx;
    private static Method mKhL;
    private static Method mToCanvas;
    private static Method mSize;
    private static Method mTransX;

    private static Class<?> clsXk6;
    private static Method mXk6A;
    private static Field fXk6J;
    private static Field fXk6K;
    private static Field fXk6L;
    private static Field fV50App;
    private static Toast sToast;
    private static long sLastToastMs = 0L;

    private static Object sNoopLc2;
    private static Object sNoopStartCd2;
    private static Class<?> clsCd2;
    private static Class<?> clsLc2;

    private static Paint sPaintBg;
    private static Paint sPaintRim;
    private static Paint sPaintBadge;
    private static Paint sPaintIcon;
    private static Paint sPaintText;
    private static Path sIconPath;
    private static final RectF sRect = new RectF();
    private static LinearGradient sBgGrad;
    private static float sBgGradW = -1f;
    private static int sBgGradC0;
    private static int sBgGradC1;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static final class Holder {
        Object offState;
        Method mGetVal;
        Method mSetVal;
        Object song;
        Object v50;
        Object boundSong;
        Object bgMod;
        Object layerMod;
        Object deltaCb;
        Object stopCd2;
        float rowW = 0f;
        float density = 1f;
        ValueAnimator anim;

        float getOff() {
            try {
                Object v = mGetVal.invoke(offState);
                return v instanceof Float ? ((Float) v).floatValue() : 0f;
            } catch (Throwable ignored) {
                return 0f;
            }
        }

        void setOff(float v) {
            try {
                mSetVal.invoke(offState, Float.valueOf(v));
            } catch (Throwable ignored) {
            }
        }

        float dp(float v) {
            return v * density;
        }
    }

    private SwipeNext() {
    }

    private static synchronized void initRefs() {
        if (sRefsTried) return;
        sRefsTried = true;
        try {
            Class<?> kf4 = CRef.cls("kf4");
            mModThen = kf4.getMethod("d", kf4);
            mDrawBehind = CRef.cls("d9").getMethod("F", kf4, CRef.cls("nc2"));
            mGraphicsLayer = CRef.cls("t97").getMethod("z", kf4, CRef.cls("nc2"));
            Class<?> cd2 = CRef.cls("cd2");
            mDraggable = CRef.cls("xr1").getMethod("a", kf4, CRef.cls("zh1"), CRef.cls("a25"),
                    boolean.class, CRef.cls("vu6"), cd2, cd2, boolean.class, int.class);
            mRememberDraggable = CRef.cls("xr1").getMethod("b", CRef.cls("nc2"), CRef.cls("yd2"));
            sHorizontal = CRef.cls("a25").getField("j").get(null);
            clsCd2 = cd2;
            clsLc2 = CRef.cls("lc2");

            Class<?> ct1 = CRef.cls("ct1");
            mDrawCtx = ct1.getMethod("D0");
            mKhL = CRef.cls("kh").getMethod("L");
            mToCanvas = CRef.cls("z7").getMethod("a", CRef.cls("rj0"));
            mSize = ct1.getMethod("b");
            mTransX = CRef.cls("qz5").getMethod("O0", float.class);

            clsXk6 = CRef.cls("xk6");
            mXk6A = clsXk6.getMethod("a");
            fXk6J = clsXk6.getField("j");
            fXk6K = clsXk6.getField("k");
            fXk6L = clsXk6.getField("l");

            fV50App = CRef.cls("v50").getField("b");

            sNoopLc2 = newNoopProxy(clsLc2, "SwipeNextNoop");
            sNoopStartCd2 = makeCd2Proxy("SwipeNextStart", null);

            sPaintBg = new Paint(Paint.ANTI_ALIAS_FLAG);
            sPaintRim = new Paint(Paint.ANTI_ALIAS_FLAG);
            sPaintRim.setStyle(Paint.Style.STROKE);
            sPaintBadge = new Paint(Paint.ANTI_ALIAS_FLAG);
            sPaintIcon = new Paint(Paint.ANTI_ALIAS_FLAG);
            sPaintIcon.setColor(0xFFFFFFFF);
            sPaintIcon.setStyle(Paint.Style.FILL);
            sPaintText = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
            sPaintText.setColor(0xE3ECF8);
            sPaintText.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            sPaintText.setTextAlign(Paint.Align.LEFT);
            sIconPath = new Path();
        } catch (Throwable t) {
            sBroken = true;
        }
    }

    private static Object newNoopProxy(Class<?> iface, final String label) {
        return Proxy.newProxyInstance(iface.getClassLoader(), new Class<?>[]{iface}, new InvocationHandler() {
            @Override
            public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String n = method.getName();
                if ("equals".equals(n)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                if ("hashCode".equals(n)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("toString".equals(n)) return label;
                return CRef.unit();
            }
        });
    }

    private static Object makeCd2Proxy(final String label, final Holder h) {
        return Proxy.newProxyInstance(clsCd2.getClassLoader(), new Class<?>[]{clsCd2}, new InvocationHandler() {
            @Override
            public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String n = method.getName();
                if ("equals".equals(n)) return Boolean.valueOf(proxy == (args != null && args.length > 0 ? args[0] : null));
                if ("hashCode".equals(n)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("toString".equals(n)) return label;
                if (h != null) {
                    float vel = 0f;
                    if (args != null && args.length >= 2 && args[1] instanceof Number) {
                        vel = ((Number) args[1]).floatValue();
                    }
                    handleDragEnd(h, vel);
                }
                return CRef.unit();
            }
        });
    }

    private static Holder createHolder() throws Exception {
        final Holder h = new Holder();
        h.density = android.content.res.Resources.getSystem().getDisplayMetrics().density;
        h.offState = CRef.mutableState(Float.valueOf(0f));
        Class<?> sc = h.offState.getClass();
        h.mGetVal = sc.getMethod("getValue");
        h.mSetVal = sc.getMethod("setValue", Object.class);

        Object drawCb = CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object drawScope) throws Throwable {
                drawReveal(h, drawScope);
                return null;
            }
        });
        Object layerCb = CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object scope) throws Throwable {
                mTransX.invoke(scope, Float.valueOf(h.getOff()));
                return null;
            }
        });
        h.bgMod = mDrawBehind.invoke(null, CRef.hf4(), drawCb);
        h.layerMod = mGraphicsLayer.invoke(null, CRef.hf4(), layerCb);
        h.deltaCb = CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object arg) throws Throwable {
                if (arg instanceof Number) {
                    float cur = h.getOff();
                    float maxOff = pillWidth(h);
                    float next = cur + ((Number) arg).floatValue();
                    if (next < 0f) next = 0f;
                    if (next > maxOff) next = maxOff;
                    if (next != cur) h.setOff(next);
                }
                return null;
            }
        });
        h.stopCd2 = makeCd2Proxy("SwipeNextStop", h);
        return h;
    }

    public static Object wrap(final Object mod, final Object song, final Object v50, final Object composer) {
        try {
            if (sBroken || song == null || v50 == null || composer == null) return mod;
            initRefs();
            if (sBroken) return mod;

            final Object[] out = new Object[1];
            CRef.group(composer, GROUP_KEY_BASE, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    // Slot 1: unconditional remember
                    final Holder h = (Holder) CRef.remember(composer, new CRef.Factory() {
                        @Override
                        public Object create() throws Throwable {
                            return createHolder();
                        }
                    });
                    // Slots consumed inside rememberDraggableState: MUST run on EVERY recomposition!
                    Object zh1 = mRememberDraggable.invoke(null, h.deltaCb, composer);
                    Object dragMod = mDraggable.invoke(null, CRef.hf4(), zh1, sHorizontal,
                            Boolean.valueOf(true), null, sNoopStartCd2, h.stopCd2,
                            Boolean.valueOf(false), Integer.valueOf(0));

                    h.song = song;
                    h.v50 = v50;
                    if (h.boundSong != song) {
                        h.boundSong = song;
                        cancelAnim(h);
                        h.setOff(0f);
                    }

                    Object base = mod != null ? mod : CRef.hf4();
                    Object res = mModThen.invoke(base, h.bgMod);
                    res = mModThen.invoke(res, h.layerMod);
                    res = mModThen.invoke(res, dragMod);
                    out[0] = res;
                }
            });
            return out[0] != null ? out[0] : mod;
        } catch (Throwable t) {
            return mod;
        }
    }

    private static void drawReveal(Holder h, Object drawScope) {
        try {
            if (h == null || drawScope == null) return;
            long sz = ((Long) mSize.invoke(drawScope)).longValue();
            float w = Float.intBitsToFloat((int) (sz >>> 32));
            float height = Float.intBitsToFloat((int) (sz & 0xffffffffL));
            if (w > 4f) h.rowW = w;
            float off = h.getOff();
            if (off <= 1.5f || height <= 2f) return;

            Object dc = mDrawCtx.invoke(drawScope);
            Object cvObj = mKhL.invoke(dc);
            Object canvasObj = mToCanvas.invoke(null, cvObj);
            if (!(canvasObj instanceof Canvas)) return;
            Canvas canvas = (Canvas) canvasObj;

            // Integrated row extension: full-height strip + accent icon & text attached to the song row.
            float maxW = pillWidth(h);
            if (off > maxW) off = maxW;

            int acc = DesignTokens.accentForContext(null);
            int card = DesignTokens.cardBgForContext(null);
            boolean darkCard = DesignTokens.relLuminance(card) < 0.4f;
            int stripColor = DesignTokens.blend(card, acc, darkCard ? 0.22f : 0.14f);

            final String label = "下一首播放";
            sPaintText.setTextSize(h.dp(13f));
            float textW = sPaintText.measureText(label);

            // Semi-transparent full-height strip flush with song row (background shows through).
            sRect.set(0f, 0f, off, height);
            sPaintBg.setShader(null);
            sPaintBg.setColor(stripColor);
            sPaintBg.setAlpha(135); // ~53% opacity so the strip is translucent while label stays crisp
            canvas.drawRect(sRect, sPaintBg);
            sPaintBg.setAlpha(255);

            // Draw icon+label strictly inside the revealed strip [8dp, off] via clipRect so they can NEVER
            // overlap the transparent-background song row during drag or snap-back animation.
            float groupW = groupWidth(h, textW);
            float padR = h.dp(10f);
            float groupRight = off - padR;
            float groupLeft = groupRight - groupW;

            int save = canvas.save();
            canvas.clipRect(h.dp(8f), 0f, off - h.dp(2f), height);

            float alphaF = Math.min(1f, off / h.dp(36f));
            int alpha = (int) (255f * Math.max(0f, alphaF));

            float cy = height * 0.5f;
            float isIconHalf = h.dp(6.8f);
            float barW = h.dp(2f);
            float triLeft = groupLeft;
            float triRight = triLeft + h.dp(11f);
            float barLeft = triRight + h.dp(1.5f);

            sPaintBadge.setColor(acc);
            sPaintBadge.setAlpha(alpha);
            sIconPath.reset();
            sIconPath.moveTo(triLeft, cy - isIconHalf);
            sIconPath.lineTo(triRight, cy);
            sIconPath.lineTo(triLeft, cy + isIconHalf);
            sIconPath.close();
            canvas.drawPath(sIconPath, sPaintBadge);
            canvas.drawRoundRect(barLeft, cy - isIconHalf, barLeft + barW, cy + isIconHalf,
                    barW * 0.5f, barW * 0.5f, sPaintBadge);

            float textX = groupLeft + h.dp(16.5f) + h.dp(6.5f);
            sPaintText.setColor(acc);
            sPaintText.setAlpha(alpha);
            Paint.FontMetrics fm = sPaintText.getFontMetrics();
            float textY = cy - (fm.ascent + fm.descent) * 0.5f;
            canvas.drawText(label, textX, textY, sPaintText);
            sPaintText.setAlpha(255);
            canvas.restoreToCount(save);
        } catch (Throwable ignored) {
        }
    }

    private static void handleDragEnd(final Holder h, final float velocity) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    handleDragEnd(h, velocity);
                }
            });
            return;
        }
        try {
            float startOff = h.getOff();
            float maxOff = pillWidth(h);
            float threshold = maxOff * 0.52f;
            boolean trigger = startOff >= threshold || velocity > h.dp(700f);
            if (trigger) {
                final Object song = h.song;
                final Object v50 = h.v50;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        playNext(song, v50);
                    }
                });
            }
            cancelAnim(h);
            ValueAnimator va = ValueAnimator.ofFloat(startOff, 0f);
            va.setDuration(trigger ? 220L : 170L);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    Object v = animation.getAnimatedValue();
                    if (v instanceof Float) h.setOff(((Float) v).floatValue());
                }
            });
            h.anim = va;
            va.start();
        } catch (Throwable ignored) {
        }
    }

    private static float groupWidth(Holder h, float textW) {
        // icon slot(16.5) + icon-text gap(6.5) + text
        return h.dp(16.5f) + h.dp(6.5f) + textW;
    }

    private static float pillWidth(Holder h) {
        sPaintText.setTextSize(h.dp(13f));
        float textW = sPaintText.measureText("下一首播放");
        // left clip margin(8) + group width + right breathing room to song row(10)
        return h.dp(8f) + groupWidth(h, textW) + h.dp(10f);
    }

    private static void cancelAnim(Holder h) {
        try {
            if (h.anim != null) {
                h.anim.cancel();
                h.anim = null;
            }
        } catch (Throwable ignored) {
        }
    }

    private static int lerpColor(int c1, int c2, float t) {
        if (t <= 0f) return c1;
        if (t >= 1f) return c2;
        int a = (int) (((c1 >>> 24) & 0xff) + ((((c2 >>> 24) & 0xff) - ((c1 >>> 24) & 0xff)) * t));
        int r = (int) (((c1 >>> 16) & 0xff) + ((((c2 >>> 16) & 0xff) - ((c1 >>> 16) & 0xff)) * t));
        int g = (int) (((c1 >>> 8) & 0xff) + ((((c2 >>> 8) & 0xff) - ((c1 >>> 8) & 0xff)) * t));
        int b = (int) ((c1 & 0xff) + (((c2 & 0xff) - (c1 & 0xff)) * t));
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    private static void playNext(Object song, Object v50) {
        if (song == null || v50 == null) return;
        try {
            Object cb = clsXk6.getConstructor(int.class).newInstance(Integer.valueOf(0));
            fXk6J.set(cb, v50);
            fXk6K.set(cb, song);
            fXk6L.set(cb, sNoopLc2);
            mXk6A.invoke(cb);

            // Non-blocking auto-dismissing lightweight Toast (never the modal O4 dialog).
            long now = SystemClock.uptimeMillis();
            if (now - sLastToastMs >= 1600L) {
                sLastToastMs = now;
                try {
                    Object app = fV50App != null ? fV50App.get(v50) : null;
                    if (app instanceof Context) {
                        DesignTokens.showToast((Context) app, "已设为下一首播放");
                    }
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
