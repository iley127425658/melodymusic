package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.animation.LinearInterpolator;
import android.widget.Toast;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * Swipe right on a song row root Row (tk3.p root containers before qr5.B materializeModifier).
 * V4.1.0-b4: slight overshoot spring, single threshold tick haptic, lighter rounded reveal strip,
 * 320ms hold + fade on trigger, and duplicate next-song guard.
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

    // Duplicate next-song local fallback (only valid for same session, same queue signature, short window).
    private static String sLastNextKey = null;
    private static String sLastNextQueueSig = null;
    private static long sLastNextAtMs = 0L;

    // Queue reflection cache
    private static boolean sQueueRefsTried = false;
    private static Field fSvcH0;
    private static Field fSvcU;
    private static Method mY12Idx;
    private static Method mY12Count;
    private static Method mY12Item;
    private static Field fT94Id;
    private static Field fT94Meta;
    private static Field fMetaTitle;
    private static Field fMetaArtist;
    private static Field fNk6Id;
    private static Field fNk6Title;
    private static Field fNk6Artist;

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
    private static Path sStripPath;
    private static final RectF sRect = new RectF();
    private static final RectF sRoundRect = new RectF();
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
        ValueAnimator holdAnim;
        float revealAlpha = 1f;
        int gen = 0;
        boolean hapticFired = false;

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
                // Clamp negative overshoot to >= -6dp so row never travels past the left edge.
                float minNeg = -6f * density;
                if (v < minNeg) v = minNeg;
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
            sStripPath = new Path();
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
                float off = h.getOff();
                if (off < -h.dp(6f)) off = -h.dp(6f);
                mTransX.invoke(scope, Float.valueOf(off));
                return null;
            }
        });
        h.bgMod = mDrawBehind.invoke(null, CRef.hf4(), drawCb);
        h.layerMod = mGraphicsLayer.invoke(null, CRef.hf4(), layerCb);
        h.deltaCb = CRef.f1(new CRef.Cb1() {
            @Override
            public Object run(Object arg) throws Throwable {
                if (arg instanceof Number) {
                    // User actively dragging: cancel any pending hold/springback immediately (generation guard).
                    if (h.anim != null || h.holdAnim != null) {
                        h.gen++;
                        cancelAnim(h);
                        h.revealAlpha = 1f;
                    }
                    float cur = h.getOff();
                    float maxOff = pillWidth(h);
                    float next = cur + ((Number) arg).floatValue();
                    if (next < 0f) next = 0f;
                    if (next > maxOff) next = maxOff;
                    if (next != cur) h.setOff(next);
                    // Single haptic preview when first crossing 52% threshold.
                    float threshold = maxOff * 0.52f;
                    if (!h.hapticFired && next >= threshold) {
                        h.hapticFired = true;
                        try {
                            HapticFx.tick();
                        } catch (Throwable ignored) {
                        }
                    }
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
                        h.gen++;
                        cancelAnim(h);
                        h.revealAlpha = 1f;
                        h.hapticFired = false;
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
            // Off is <=1.5 (including negative overshoot) -> strip naturally hidden, no flash.
            if (off <= 1.5f || height <= 2f) return;

            Object dc = mDrawCtx.invoke(drawScope);
            Object cvObj = mKhL.invoke(dc);
            Object canvasObj = mToCanvas.invoke(null, cvObj);
            if (!(canvasObj instanceof Canvas)) return;
            Canvas canvas = (Canvas) canvasObj;

            float maxW = pillWidth(h);
            if (off > maxW) off = maxW;
            float ra = Math.max(0f, Math.min(1f, h.revealAlpha));
            if (ra <= 0.01f) return;

            // High-contrast reveal strip: derive a deep accent tone that always contrasts with white icon/label.
            int stripColorDark;
            int baseAcc = DesignTokens.accent(false);
            float yLum = 0.299f * Color.red(baseAcc) + 0.587f * Color.green(baseAcc) + 0.114f * Color.blue(baseAcc);
            if (yLum > 105f) {
                float k = 95f / Math.max(1f, yLum);
                stripColorDark = Color.argb(255, (int) (Color.red(baseAcc) * k), (int) (Color.green(baseAcc) * k), (int) (Color.blue(baseAcc) * k));
            } else {
                stripColorDark = Color.argb(255, Color.red(baseAcc), Color.green(baseAcc), Color.blue(baseAcc));
            }
            int stripColor = stripColorDark;

            final String label = "下一首播放";
            sPaintText.setTextSize(h.dp(13.5f));
            float textW = sPaintText.measureText(label);

            // Translucent strip with rounded right corners (10dp) and square left edge flush with row.
            sPaintBg.setShader(null);
            sPaintBg.setColor(stripColor);
            float bgFade = Math.min(1f, off / h.dp(14f));
            sPaintBg.setAlpha((int) (240f * ra * bgFade));
            sRoundRect.set(0f, 0f, off, height);
            float cr = h.dp(10f);
            float[] radii = new float[]{0f, 0f, cr, cr, cr, cr, 0f, 0f};
            sStripPath.reset();
            sStripPath.addRoundRect(sRoundRect, radii, Path.Direction.CW);
            canvas.drawPath(sStripPath, sPaintBg);
            sPaintBg.setAlpha(255);

            // Draw icon+label strictly inside [8dp, off-2dp] so text never overlaps the sliding song row.
            float groupW = groupWidth(h, textW);
            float padR = h.dp(10f);
            float groupRight = off - padR;
            float groupLeft = groupRight - groupW;

            int save = canvas.save();
            canvas.clipRect(h.dp(8f), 0f, off - h.dp(2f), height);

            float alphaF = Math.min(1f, off / h.dp(12f));
            int alpha = (int) (255f * Math.max(0f, alphaF) * ra);

            float cy = height * 0.5f;
            float isIconHalf = h.dp(7.2f);
            float barW = h.dp(2.2f);
            float triLeft = groupLeft;
            float triRight = triLeft + h.dp(11.4f);
            float barLeft = triRight + h.dp(1.5f);

            sPaintBadge.setColor(0xFFFFFFFF);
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
            sPaintText.setColor(0xFFFFFFFF);
            sPaintText.setAlpha(alpha);
            Paint.FontMetrics fm = sPaintText.getFontMetrics();
            float textY = cy - (fm.ascent + fm.descent) * 0.5f;
            canvas.drawText(label, textX, textY, sPaintText);
            sPaintText.setAlpha(255);
            canvas.restoreToCount(save);
        } catch (Throwable ignored) {
        }
    }

    /** Standard easeOutBack: returns 0 at t=0, 1 at t=1, slight overshoot >1 near the end. */
    private static float easeOutBack(float t, float overshoot) {
        if (t <= 0f) return 0f;
        if (t >= 1f) return 1f;
        double x = (double) t - 1.0d;
        double c3 = (double) overshoot + 1.0d;
        double v = 1.0d + c3 * x * x * x + (double) overshoot * x * x;
        return (float) v;
    }

    private static void startSpringBack(final Holder h, final float fromOff, long durationMs, final int myGen) {
        try {
            cancelAnim(h);
            h.revealAlpha = 1f;
            ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
            va.setInterpolator(new LinearInterpolator());
            va.setDuration(durationMs);
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator animation) {
                    if (myGen != h.gen) return;
                    Object v = animation.getAnimatedValue();
                    if (!(v instanceof Float)) return;
                    float t = ((Float) v).floatValue();
                    // Overshoot dip <= startOff * 6% (s=1.12 gives ~5.7% peak negative factor) and <= 6dp via setOff clamp.
                    float factor = 1f - easeOutBack(t, 1.12f);
                    float off = fromOff * factor;
                    float minNeg = Math.max(-h.dp(6f), -Math.abs(fromOff) * 0.06f);
                    if (off < minNeg) off = minNeg;
                    h.setOff(off);
                    // Fade out reveal strip along with springback tail when it is a held trigger strip.
                    if (durationMs >= 230L) {
                        h.revealAlpha = Math.max(0f, 1f - t * 1.05f);
                    } else {
                        h.revealAlpha = 1f;
                    }
                }
            });
            va.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    if (myGen == h.gen) {
                        h.setOff(0f);
                        h.revealAlpha = 1f;
                        h.anim = null;
                    }
                }

                @Override
                public void onAnimationCancel(Animator animation) {
                    if (h.anim == animation) h.anim = null;
                }
            });
            h.anim = va;
            va.start();
        } catch (Throwable ignored) {
            h.setOff(0f);
            h.revealAlpha = 1f;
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
            final int myGen = ++h.gen;
            h.hapticFired = false; // reset per-gesture haptic flag at gesture end
            float startOff = h.getOff();
            float maxOff = pillWidth(h);
            float threshold = maxOff * 0.52f;
            boolean trigger = startOff >= threshold || velocity > h.dp(700f);
            cancelAnim(h);
            if (trigger) {
                final Object song = h.song;
                final Object v50 = h.v50;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        playNext(song, v50);
                    }
                });
                // 2.4: hold reveal strip in place ~320ms, then fade + 230ms springback.
                h.revealAlpha = 1f;
                ValueAnimator hold = ValueAnimator.ofFloat(0f, 1f);
                hold.setInterpolator(new LinearInterpolator());
                hold.setDuration(320L);
                hold.addListener(new AnimatorListenerAdapter() {
                    @Override
                    public void onAnimationEnd(Animator animation) {
                        if (myGen != h.gen) return;
                        h.holdAnim = null;
                        startSpringBack(h, h.getOff(), 230L, myGen);
                    }
                });
                h.holdAnim = hold;
                hold.start();
            } else {
                // Not triggered: immediate 190ms springback with same slight overshoot feel.
                startSpringBack(h, startOff, 190L, myGen);
            }
        } catch (Throwable ignored) {
        }
    }

    private static float groupWidth(Holder h, float textW) {
        // icon slot(16.5) + icon-text gap(6.5) + text
        return h.dp(16.5f) + h.dp(6.5f) + textW;
    }

    private static float pillWidth(Holder h) {
        sPaintText.setTextSize(h.dp(13.5f));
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
        try {
            if (h.holdAnim != null) {
                h.holdAnim.cancel();
                h.holdAnim = null;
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

    private static void showLimitedToast(Object v50, String msg) {
        long now = SystemClock.uptimeMillis();
        if (now - sLastToastMs < 1600L) return;
        sLastToastMs = now;
        try {
            Object app = fV50App != null ? fV50App.get(v50) : null;
            if (app instanceof Context) {
                DesignTokens.showToast((Context) app, msg);
            }
        } catch (Throwable ignored) {
        }
    }

    private static synchronized void initQueueRefs() {
        if (sQueueRefsTried) return;
        sQueueRefsTried = true;
        try {
            Class<?> svcCls = Class.forName("btm.m.auraplayer.playback.PlaybackService");
            fSvcH0 = svcCls.getDeclaredField("H0");
            fSvcH0.setAccessible(true);
            fSvcU = svcCls.getDeclaredField("u");
            fSvcU.setAccessible(true);
            Class<?> y12Cls = Class.forName("y12");
            mY12Idx = y12Cls.getMethod("n0");
            mY12Count = y12Cls.getMethod("P0");
            mY12Item = y12Cls.getMethod("N0", int.class);
            Class<?> t94Cls = Class.forName("t94");
            fT94Id = t94Cls.getField("a");
            fT94Meta = t94Cls.getField("d");
            Class<?> aa4Cls = Class.forName("aa4");
            fMetaTitle = aa4Cls.getField("a");
            fMetaArtist = aa4Cls.getField("b");
            Class<?> nk6Cls = Class.forName("nk6");
            fNk6Id = nk6Cls.getField("a");
            fNk6Title = nk6Cls.getField("b");
            fNk6Artist = nk6Cls.getField("c");
        } catch (Throwable t) {
            fSvcH0 = null;
        }
    }

    private static Object sLastQueueItem = null;

    /**
     * Returns true ONLY when confident target song is already the next item in queue
     * (or local short-window fallback matches on queue read failure). Never blocks on doubt.
     */
    private static boolean isAlreadyNext(Object song) {
        // Local fallback signature first
        String localKey = null;
        String qSig = null;
        try {
            initQueueRefs();
            if (fNk6Id != null && song != null) localKey = String.valueOf(fNk6Id.getLong(song));

            Object y12 = null;
            if (fSvcH0 != null && fSvcU != null) {
                Object svc = fSvcH0.get(null);
                if (svc != null) y12 = fSvcU.get(svc);
            }
            if (y12 != null && mY12Idx != null && mY12Count != null) {
                int idx = ((Number) mY12Idx.invoke(y12)).intValue();
                int count = ((Number) mY12Count.invoke(y12)).intValue();
                qSig = idx + "/" + count;
                sLastQueueItem = null;
                if (idx + 1 < count) {
                    Object nextItem = mY12Item.invoke(y12, Integer.valueOf(idx + 1));
                    if (nextItem != null) {
                        sLastQueueItem = nextItem;
                        // Compare by numeric song id (nk6.a long vs t94.a mediaId digits)
                        long targetId = fNk6Id.getLong(song);
                        Object idObj = fT94Id.get(nextItem);
                        if (idObj != null) {
                            long qId = parseMediaId(idObj.toString());
                            if (qId != Long.MIN_VALUE && qId == targetId) return true;
                        }
                        // Fallback title + artist match via MediaMetadata
                        if (fT94Meta != null && fMetaTitle != null && fNk6Title != null) {
                            Object meta = fT94Meta.get(nextItem);
                            if (meta != null) {
                                Object t1 = fMetaTitle.get(meta);
                                Object t2 = fNk6Title.get(song);
                                if (t1 != null && t2 != null
                                        && normStr(t1.toString()).equals(normStr(t2.toString()))) {
                                    Object a1 = fMetaArtist.get(meta);
                                    Object a2 = fNk6Artist.get(song);
                                    if (a1 == null || a2 == null || a1.toString().length() == 0
                                            || normStr(a1.toString()).equals(normStr(a2.toString()))) {
                                        return true;
                                    }
                                }
                            }
                        }
                        // Queue read succeeded and clearly a different song -> NOT duplicate.
                        return false;
                    }
                } else if (count > 0) {
                    // Queue end: native playNext handles wrap/repeat semantics, do not intercept.
                    return false;
                }
            }
        } catch (Throwable t) {
            // Queue read exception: fall back to local anti-double-tap only (do not over-block).
        }

        // Fallback local check: same target + same queue signature within 8s means repeated action on same next item.
        try {
            if (localKey != null && qSig != null && qSig.equals(sLastNextQueueSig)
                    && localKey.equals(sLastNextKey)
                    && (SystemClock.uptimeMillis() - sLastNextAtMs) < 8000L) {
                return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static long parseMediaId(String raw) {
        if (raw == null) return Long.MIN_VALUE;
        String s = raw.trim();
        String[] prefixes = {"cloud:qq:", "cloud:kugou:", "cloud:netease:", "cloud:", "local:", "qq:", "kugou:"};
        for (String p : prefixes) {
            if (s.startsWith(p)) {
                s = s.substring(p.length());
                break;
            }
        }
        try {
            return Long.parseLong(s);
        } catch (Throwable t) {
            // Last path/query digits fallback (e.g. qq mid is alphanumeric -> not numeric id)
            try {
                int end = 0;
                while (end < s.length() && Character.isDigit(s.charAt(end))) end++;
                if (end >= 4) return Long.parseLong(s.substring(0, end));
            } catch (Throwable ignored) {
            }
            return Long.MIN_VALUE;
        }
    }

    private static String normStr(String s) {
        return s == null ? "" : s.replaceAll("\\s+", " ").trim().toLowerCase();
    }

    private static void playNext(Object song, Object v50) {
        if (song == null || v50 == null) return;
        try {
            boolean already = isAlreadyNext(song);
            if (already) {
                // Duplicate: skip xk6 call, toast on shared throttled channel, row still did hold+springback.
                showLimitedToast(v50, "已是下一首");
                return;
            }

            Object cb = clsXk6.getConstructor(int.class).newInstance(Integer.valueOf(0));
            fXk6J.set(cb, v50);
            fXk6K.set(cb, song);
            fXk6L.set(cb, sNoopLc2);
            mXk6A.invoke(cb);

            // Remember inserted next target so repeated insert of same target is caught even if queue insert is async.
            try {
                if (fNk6Id != null) {
                    sLastNextKey = String.valueOf(fNk6Id.getLong(song));
                    if (fSvcH0 != null) {
                        Object svc = fSvcH0.get(null);
                        Object y12 = svc != null ? fSvcU.get(svc) : null;
                        if (y12 != null && mY12Idx != null && mY12Count != null) {
                            int idx = ((Number) mY12Idx.invoke(y12)).intValue();
                            int count = ((Number) mY12Count.invoke(y12)).intValue();
                            // Predict post-insert queue signature so consecutive same target still matches.
                            sLastNextQueueSig = idx + "/" + (count + 1);
                        }
                    }
                    sLastNextAtMs = SystemClock.uptimeMillis();
                }
            } catch (Throwable ignored) {
            }

            showLimitedToast(v50, "已设为下一首播放");
        } catch (Throwable ignored) {
        }
    }
}
