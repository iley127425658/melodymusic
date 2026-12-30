package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;

public final class PrivateRadioCardView extends View {
    private static Bitmap sGlow;
    private static Bitmap sIc;
    private static Bitmap sPause;
    private static Bitmap sPlay;
    private static boolean sTriedAssets = false;
    private static Bitmap sVinyl;

    private boolean attached;
    private final Paint borderPaint;
    private boolean busy;
    private final Path clip;
    private long downAt;
    private int downMode;
    private float downX;
    private float downY;
    private final float dp;
    private boolean hasCustomColor;
    private final int labelColor;
    private Listener listener;
    private final Paint p;
    private int pendingDir;
    private boolean playing;
    private final RectF rCard;
    private final RectF rEnd;
    private final RectF rPlay;
    private boolean radioActive;
    private final Paint ringPaint;
    private float rotDeg;
    private int seedColor;
    private String seedLine;
    private final float sp;
    private ValueAnimator spin;
    private boolean spinPaused;
    private boolean spinStarted;
    private final int subColor;
    private boolean swipeReady;
    private float discOffsetX;
    private float swipeExtraDeg;
    private ValueAnimator swipeAnim;
    private final TextPaint textPaint;
    private final int titleColor;

    // Transition & animation state (private only)
    private boolean outDiscActive;
    private float outDiscOffsetX;
    private float outDiscExtraDeg;
    private int outDiscColor;
    private int inDiscColor;
    private boolean hasInDiscColor;
    private ValueAnimator transAnim;
    private float morphT = 0.0f;
    private boolean lastPlayTarget = false;
    private boolean stateInited = false;
    private ValueAnimator morphAnim;
    private float dragBaseOff = 0.0f;
    private float dragBaseEx = 0.0f;

    private final Path morphP1 = new Path();
    private final Path morphP2 = new Path();

    public interface Listener {
        void onEndRadio();
        void onStartOrToggle();
        void onSwipeTrack(int i);
    }

    public PrivateRadioCardView(Context context, boolean z) {
        super(context);
        this.p = new Paint(3);
        this.textPaint = new TextPaint(1);
        this.borderPaint = new Paint(1);
        this.ringPaint = new Paint(1);
        this.rCard = new RectF();
        this.rEnd = new RectF();
        this.rPlay = new RectF();
        this.clip = new Path();
        this.rotDeg = 0.0f;
        this.spin = null;
        this.spinStarted = false;
        this.spinPaused = false;
        this.attached = false;
        this.radioActive = false;
        this.playing = false;
        this.busy = false;
        this.seedLine = "";
        this.seedColor = -2581910;
        this.hasCustomColor = false;
        this.downMode = 0;
        this.downX = 0.0f;
        this.downY = 0.0f;
        this.downAt = 0L;
        this.swipeReady = false;
        this.pendingDir = 0;
        this.discOffsetX = 0.0f;
        this.swipeExtraDeg = 0.0f;
        this.swipeAnim = null;
        this.outDiscActive = false;
        this.outDiscOffsetX = 0.0f;
        this.outDiscExtraDeg = 0.0f;
        this.outDiscColor = -2581910;
        this.inDiscColor = -2581910;
        this.hasInDiscColor = false;
        this.transAnim = null;
        this.morphT = 0.0f;
        this.morphAnim = null;
        this.dp = getResources().getDisplayMetrics().density;
        this.sp = getResources().getDisplayMetrics().scaledDensity;
        setLayerType(2, null);
        setClickable(true);
        setContentDescription("私人电台");
        if (!sTriedAssets) {
            sTriedAssets = true;
            loadAssets(context);
        }
        this.borderPaint.setStyle(Paint.Style.STROKE);
        this.borderPaint.setStrokeWidth(Math.max(1.0f, this.dp));
        this.borderPaint.setColor(-1711276033);
        this.ringPaint.setStyle(Paint.Style.STROKE);
        this.ringPaint.setStrokeWidth(Math.max(1.0f, this.dp * 0.8f));
        this.ringPaint.setColor(872415231);
        this.labelColor = z ? -5855572 : -9737360;
        this.titleColor = z ? -855308 : -15658733;
        this.subColor = z ? -7434604 : -8750464;
    }

    private static void loadAssets(Context context) {
        try {
            sGlow = loadBmp(context, "radio_glow");
            sVinyl = loadBmp(context, "radio_vinyl");
            sIc = loadBmp(context, "radio_ic");
            sPlay = loadBmp(context, "radio_play");
            sPause = loadBmp(context, "radio_pause");
        } catch (Throwable th) {
        }
    }

    private static Bitmap loadBmp(Context context, String str) {
        try {
            int identifier = context.getResources().getIdentifier(str, "drawable", context.getPackageName());
            if (identifier == 0) return null;
            return BitmapFactory.decodeResource(context.getResources(), identifier);
        } catch (Throwable th) {
            return null;
        }
    }

    public void setListener(Listener listener) {
        this.listener = listener;
    }

    private int curDiscColor() {
        return this.hasCustomColor ? this.seedColor : 0xFFD89A6A;
    }

    public void setState(boolean z, boolean z2, boolean z3, String str, Integer num) {
        this.radioActive = z;
        this.playing = z2;
        this.busy = z3;
        if (str != null) this.seedLine = str;
        if (num != null) {
            int nc = num.intValue();
            if (nc != this.seedColor || !this.hasCustomColor) {
                if (this.outDiscActive) {
                    this.inDiscColor = nc;
                    this.hasInDiscColor = true;
                }
                this.seedColor = nc;
                this.hasCustomColor = true;
            }
        }
        final boolean targetPause = z && z2;
        if (!this.stateInited) {
            this.stateInited = true;
            this.morphT = targetPause ? 1.0f : 0.0f;
            this.lastPlayTarget = targetPause;
        } else if (targetPause != this.lastPlayTarget) {
            this.lastPlayTarget = targetPause;
            animatePlayMorph(targetPause ? 1.0f : 0.0f);
        }
        syncSpin();
        invalidate();
    }

    private void animatePlayMorph(final float target) {
        try {
            if (this.morphAnim != null) this.morphAnim.cancel();
            final float start = this.morphT;
            ValueAnimator va = ValueAnimator.ofFloat(0.0f, 1.0f);
            va.setDuration(210L);
            va.setInterpolator(new android.view.animation.AccelerateDecelerateInterpolator());
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator animation) {
                    float t = ((Float) animation.getAnimatedValue()).floatValue();
                    PrivateRadioCardView.this.morphT = start + (target - start) * t;
                    PrivateRadioCardView.this.invalidate();
                }
            });
            this.morphAnim = va;
            va.start();
        } catch (Throwable th) {
            this.morphT = target;
            invalidate();
        }
    }

    @Override protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        if (size <= 0) size = getResources().getDisplayMetrics().widthPixels;
        setMeasuredDimension(size, Math.round(this.dp * 168.0f));
    }

    @Override protected void onDraw(Canvas canvas) {
        String str;
        super.onDraw(canvas);
        float width = getWidth();
        float height = getHeight();
        if (width <= 0.0f || height <= 0.0f) return;

        this.rCard.set(this.dp * 8.0f, this.dp * 4.0f, width - (this.dp * 8.0f), height - (this.dp * 4.0f));
        float f = this.dp * 30.0f;
        float width2 = this.rCard.width();
        float height2 = this.rCard.height();
        float f2 = this.rCard.left;
        for (int i = 3; i >= 1; i--) {
            this.p.setColorFilter(null);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setAlpha(255);
            this.p.setColor(100663296);
            float f3 = i;
            float f4 = 1.2f * f3;
            canvas.drawRoundRect(new RectF(this.rCard.left - (this.dp * f4), (this.rCard.top - ((0.6f * f3) * this.dp)) + (0.8f * f3 * this.dp), this.rCard.right + (f4 * this.dp), this.rCard.bottom + (1.6f * f3 * this.dp)), (this.dp * f3) + f, (f3 * this.dp) + f, this.p);
        }
        this.p.setColorFilter(null);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setAlpha(255);
        this.p.setColor(-1023410177);
        canvas.drawRoundRect(this.rCard, f, f, this.p);
        this.clip.reset();
        this.clip.addRoundRect(this.rCard, f, f, Path.Direction.CW);
        canvas.save();
        canvas.clipPath(this.clip);
        if (sGlow != null) {
            float f5 = 1.05f * height2;
            float f6 = (0.38f * width2) + f2;
            float f7 = height2 * 0.02f;
            RectF rectF = new RectF(f6, this.rCard.top + f7, (0.82f * width2) + f6, this.rCard.top + f7 + f5);
            this.p.setAlpha(255);
            canvas.drawBitmap(sGlow, (Rect) null, rectF, this.p);
        }

        // Single vinyl: 0.62w diameter, ~15% clipped on right rounded corner, vertically centered.
        float discCx = f2 + (0.78f * width2);
        float discCy = this.rCard.centerY();
        float discD = width2 * 0.62f;
        if (this.outDiscActive) {
            drawDisc(canvas, discCx + this.outDiscOffsetX, discCy, discD, this.outDiscColor, this.outDiscExtraDeg);
        }
        int mainCol = this.outDiscActive ? (this.hasInDiscColor ? this.inDiscColor : curDiscColor()) : curDiscColor();
        drawDisc(canvas, discCx + this.discOffsetX, discCy, discD, mainCol, this.swipeExtraDeg);

        this.borderPaint.setColor(-1711276033);
        canvas.drawRoundRect(this.rCard, f, f, this.borderPaint);
        canvas.restore();

        // b8: top status label row removed per design — card keeps title / pill / play button only.
        float f8 = (this.dp * 20.0f) + f2;
        float f9 = this.rCard.top + (this.dp * 16.0f);
        this.textPaint.setStyle(Paint.Style.FILL);

        if (this.radioActive) {
            float f10 = this.dp * 30.0f;
            float f11 = this.rCard.right - (this.dp * 16.0f);
            this.rEnd.set(f11 - (this.dp * 74.0f), f9 - (this.dp * 5.0f), f11, (f9 - (this.dp * 5.0f)) + f10);
            this.p.setColor(-385875969);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setAlpha(255);
            float f12 = f10 / 2.0f;
            canvas.drawRoundRect(this.rEnd, f12, f12, this.p);
            this.borderPaint.setColor(570425344);
            canvas.drawRoundRect(this.rEnd, f12, f12, this.borderPaint);
            this.borderPaint.setColor(-1711276033);
            this.textPaint.setTextSize(this.sp * 13.5f);
            this.textPaint.setColor(-12961216);
            canvas.drawText("结束电台", this.rEnd.centerX() - (this.textPaint.measureText("结束电台") / 2.0f), this.rEnd.centerY() + (this.dp * 4.7f), this.textPaint);
        } else {
            this.rEnd.setEmpty();
        }

        // b8: subtitle/seed row removed; title + play button vertically re-balanced in the card.
        this.textPaint.setStyle(Paint.Style.FILL);
        this.textPaint.setFakeBoldText(true);
        this.textPaint.setTextSize(this.sp * 26.0f);
        this.textPaint.setColor(this.titleColor);
        canvas.drawText("私人电台", f8, f9 + (this.dp * 41.0f), this.textPaint);
        this.textPaint.setFakeBoldText(false);

        float f13 = f2 + (width2 * 0.2f);
        float f14 = f9 + (this.dp * 97.0f);
        this.rPlay.set(f13 - (this.dp * 17.0f), f14 - (this.dp * 17.0f), f13 + (this.dp * 17.0f), f14 + (this.dp * 17.0f));
        this.p.setAlpha(255);
        this.p.setShader(null);
        this.p.setColorFilter(null);
        if (this.busy && !this.radioActive) {
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(this.dp * 2.7f);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(0xFF111113);
            float startA = (float) ((SystemClock.uptimeMillis() % 900L) * 360.0 / 900.0);
            float rr = this.dp * 10.2f;
            canvas.drawArc(new RectF(f13 - rr, f14 - rr, f13 + rr, f14 + rr), startA, 255.0f, false, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setStrokeCap(Paint.Cap.BUTT);
            postInvalidateOnAnimation();
        } else {
            drawMorphButton(canvas, f13, f14);
        }
    }

    private void drawDisc(Canvas canvas, float cx, float cy, float d, int col, float rotExtra) {
        float r = d / 2.0f;
        float labelR = 0.18f * d;
        this.p.setShader(null);
        this.p.setColorFilter(null);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setAlpha(255);

        if (sVinyl != null) {
            canvas.save();
            canvas.rotate(this.rotDeg + rotExtra, cx, cy);
            this.p.setColorFilter(new PorterDuffColorFilter(vinylBodyTint(col), PorterDuff.Mode.MULTIPLY));
            this.p.setAlpha(255);
            canvas.drawBitmap(sVinyl, (Rect) null, new RectF(cx - r, cy - r, cx + r, cy + r), this.p);
            this.p.setColorFilter(null);
            canvas.restore();
        } else {
            this.p.setColor(-14935008);
            canvas.drawCircle(cx, cy, r, this.p);
        }

        this.p.setAlpha(255);
        this.p.setColor(labelShade(col));
        canvas.drawCircle(cx, cy, labelR, this.p);

        this.ringPaint.setColor(989855743);
        this.ringPaint.setStrokeWidth(Math.max(1.0f, this.dp * 1.1f));
        canvas.drawCircle(cx, cy, 0.84f * labelR, this.ringPaint);
        this.ringPaint.setColor(721420288);
        canvas.drawCircle(cx, cy, 0.45f * labelR, this.ringPaint);

        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(385875967);
        float glossOff = 0.28f * labelR;
        canvas.drawCircle(cx - glossOff, cy - glossOff, labelR * 0.38f, this.p);
        this.p.setColor(0xFF26262A);
        canvas.drawCircle(cx, cy, Math.max(2.0f, d * 0.045f), this.p);
    }

    /** Bright tint for MULTIPLY blend: keeps black grooves crisp, adds a song-colored sheen to vinyl body. */
    private static int vinylBodyTint(int col) {
        float[] hsv = new float[3];
        Color.RGBToHSV(Color.red(col), Color.green(col), Color.blue(col), hsv);
        hsv[1] = Math.min(0.52f, Math.max(0.26f, hsv[1]));
        hsv[2] = 0.96f;
        return Color.HSVToColor(hsv) | 0xFF000000;
    }

    /** Original label color darkened one notch ("取主色深一档") preserving hue & natural saturation. */
    private static int labelShade(int col) {
        float[] hsv = new float[3];
        Color.RGBToHSV(Color.red(col), Color.green(col), Color.blue(col), hsv);
        hsv[2] = Math.min(1.0f, Math.max(0.16f, hsv[2] * 0.86f));
        return Color.HSVToColor(hsv) | 0xFF000000;
    }

    private void drawMorphButton(Canvas canvas, float cx, float cy) {
        float e = this.morphT;
        if (e < 0.0f) e = 0.0f;
        if (e > 1.0f) e = 1.0f;
        e = e * e * (3.0f - 2.0f * e);

        // Exact endpoints measured from radio_play.webp / radio_pause.webp; 30dp -> 34dp button scale (u)
        float u = this.dp * (17.0f / 15.0f);
        float L = cx - 4.7f * u, R = cx + 7.8f * u;
        float T = cy - 8.4f * u, B = cy + 8.4f * u, CY = cy - 0.3f * u;
        float frac = 0.45f;
        float spX = L + (R - L) * frac;
        float spT = T + (CY - T) * frac;
        float spB = B + (CY - B) * frac;
        float b1L = cx - 5.95f * u, b1R = cx - 2.8f * u;
        float b2L = cx + 2.2f * u, b2R = cx + 5.95f * u;

        float q1x0 = lerp1(L, b1L, e), q1y0 = T;
        float q1x1 = lerp1(spX, b1R, e), q1y1 = lerp1(spT, T, e);
        float q1x2 = q1x1, q1y2 = lerp1(spB, B, e);
        float q1x3 = q1x0, q1y3 = B;

        float q2x0 = lerp1(spX, b2L, e), q2y0 = q1y1;
        float q2x1 = lerp1(R, b2R, e), q2y1 = lerp1(CY, T, e);
        float q2x2 = q2x1, q2y2 = lerp1(CY, B, e);
        float q2x3 = q2x0, q2y3 = q1y2;

        this.p.setStyle(Paint.Style.FILL);
        this.p.setColorFilter(null);
        this.p.setColor(0xFF111113);
        this.p.setAlpha(255);
        this.morphP1.reset();
        this.morphP1.moveTo(q1x0, q1y0);
        this.morphP1.lineTo(q1x1, q1y1);
        this.morphP1.lineTo(q1x2, q1y2);
        this.morphP1.lineTo(q1x3, q1y3);
        this.morphP1.close();
        this.morphP2.reset();
        this.morphP2.moveTo(q2x0, q2y0);
        this.morphP2.lineTo(q2x1, q2y1);
        this.morphP2.lineTo(q2x2, q2y2);
        this.morphP2.lineTo(q2x3, q2y3);
        this.morphP2.close();
        canvas.drawPath(this.morphP1, this.p);
        canvas.drawPath(this.morphP2, this.p);
    }

    private static float lerp1(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private final Runnable gatePollRunnable = new Runnable() {
        @Override public void run() {
            if (attached) syncSpin();
        }
    };
    private final Runnable gateListenerRunnable = new Runnable() {
        @Override public void run() {
            if (attached) post(new Runnable() {
                @Override public void run() { if (attached) syncSpin(); }
            });
        }
    };

    private void syncSpin() {
        try {
            if (this.radioActive && this.playing && this.attached && isShown() && getWindowVisibility() == 0 && getVisibility() == 0 && VisibilityGate.isViewVisible(this)) {
                if (this.spin == null) {
                    this.spin = ValueAnimator.ofFloat(0.0f, 360.0f);
                    this.spin.setDuration(14000L);
                    this.spin.setRepeatCount(-1);
                    this.spin.setInterpolator(new LinearInterpolator());
                    this.spin.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                        @Override public void onAnimationUpdate(ValueAnimator valueAnimator) {
                            Object animatedValue = valueAnimator.getAnimatedValue();
                            if (animatedValue instanceof Float) {
                                PrivateRadioCardView.this.rotDeg = ((Float) animatedValue).floatValue();
                            }
                            PrivateRadioCardView.this.invalidate();
                        }
                    });
                }
                if (this.spinStarted && this.spin.isRunning()) {
                    if (this.spinPaused) {
                        this.spin.resume();
                        this.spinPaused = false;
                    }
                    return;
                }
                this.spin.start();
                this.spinStarted = true;
                this.spinPaused = false;
            } else if (this.spin != null && this.spinStarted && !this.spinPaused) {
                this.spin.pause();
                this.spinPaused = true;
            }
            if (this.attached && this.spinPaused) {
                try {
                    removeCallbacks(this.gatePollRunnable);
                    postDelayed(this.gatePollRunnable, 600L);
                } catch (Throwable ignored) {}
            }
        } catch (Throwable th) {
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.attached = true;
        try { VisibilityGate.addListener(this.gateListenerRunnable); } catch (Throwable ignored) {}
        syncSpin();
    }

    @Override protected void onDetachedFromWindow() {
        this.attached = false;
        try { VisibilityGate.removeListener(this.gateListenerRunnable); removeCallbacks(this.gatePollRunnable); } catch (Throwable ignored) {}
        try {
            if (this.spin != null) this.spin.cancel();
            if (this.swipeAnim != null) this.swipeAnim.cancel();
            if (this.transAnim != null) this.transAnim.cancel();
            if (this.morphAnim != null) this.morphAnim.cancel();
        } catch (Throwable th) {
        }
        this.swipeAnim = null;
        this.transAnim = null;
        this.morphAnim = null;
        this.outDiscActive = false;
        this.outDiscOffsetX = 0.0f;
        this.outDiscExtraDeg = 0.0f;
        this.hasInDiscColor = false;
        this.discOffsetX = 0.0f;
        this.swipeExtraDeg = 0.0f;
        this.spinStarted = false;
        this.spinPaused = false;
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        syncSpin();
    }

    @Override protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        syncSpin();
    }

    private void cancelAnimatorsOnly() {
        try {
            if (this.swipeAnim != null) this.swipeAnim.cancel();
            if (this.transAnim != null) this.transAnim.cancel();
        } catch (Throwable ignored) {
        }
        this.swipeAnim = null;
        this.transAnim = null;
    }

    private void cancelSwipeAnim() {
        cancelAnimatorsOnly();
        this.outDiscActive = false;
        this.outDiscOffsetX = 0.0f;
        this.outDiscExtraDeg = 0.0f;
        this.hasInDiscColor = false;
    }

    private void updateDragVisual(float dx) {
        float w = Math.max(this.dp * 100.0f, this.rCard.width());
        float maxOff = w * 0.38f;
        float target = this.dragBaseOff + dx;
        if (target > maxOff) target = maxOff;
        if (target < -maxOff) target = -maxOff;
        this.discOffsetX = target;
        this.swipeExtraDeg = this.dragBaseEx + dx * 0.28f;
        invalidate();
    }

    private void animateSwipeRelease(final boolean triggered, int dir, float startDx, float startExtra) {
        if (triggered) {
            startSwipeTransition(dir, startDx, startExtra);
            return;
        }
        cancelAnimatorsOnly();
        this.outDiscActive = false;
        this.hasInDiscColor = false;
        try {
            ValueAnimator va = ValueAnimator.ofFloat(0.0f, 1.0f);
            va.setDuration(300L);
            va.setInterpolator(new OvershootInterpolator(0.85f));
            final float sOff = startDx;
            final float sEx = startExtra;
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float t = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    PrivateRadioCardView.this.discOffsetX = sOff * (1.0f - t);
                    PrivateRadioCardView.this.swipeExtraDeg = sEx * (1.0f - t);
                    PrivateRadioCardView.this.invalidate();
                }
            });
            this.swipeAnim = va;
            va.start();
        } catch (Throwable ignored) {
            this.discOffsetX = 0.0f;
            this.swipeExtraDeg = 0.0f;
            invalidate();
        }
    }

    /** Outgoing disc slides out along swipe dir with old color; incoming disc slides in from opposite side and takes new song color as soon as known. */
    private void startSwipeTransition(final int dir, float startOff, float startEx) {
        cancelAnimatorsOnly();
        float w = Math.max(this.dp * 100.0f, this.rCard.width());
        this.outDiscColor = curDiscColor();
        this.outDiscOffsetX = startOff;
        this.outDiscExtraDeg = startEx;
        this.outDiscActive = true;
        this.inDiscColor = curDiscColor();
        this.hasInDiscColor = true;
        try {
            ValueAnimator va = ValueAnimator.ofFloat(0.0f, 1.0f);
            va.setDuration(420L);
            va.setInterpolator(new DecelerateInterpolator(1.4f));
            final float sOut = startOff;
            final float eOut = dir * (w * 0.62f);
            final float sIn = -dir * (w * 0.62f);
            final float sEx = startEx;
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float t = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    PrivateRadioCardView.this.outDiscOffsetX = sOut + ((eOut - sOut) * t);
                    PrivateRadioCardView.this.outDiscExtraDeg = sEx + (dir * 50.0f * t);
                    PrivateRadioCardView.this.discOffsetX = sIn * (1.0f - t);
                    PrivateRadioCardView.this.swipeExtraDeg = sEx + (dir * 45.0f * t);
                    if (t >= 1.0f) {
                        PrivateRadioCardView.this.outDiscActive = false;
                        PrivateRadioCardView.this.outDiscOffsetX = 0.0f;
                        PrivateRadioCardView.this.outDiscExtraDeg = 0.0f;
                        PrivateRadioCardView.this.discOffsetX = 0.0f;
                        PrivateRadioCardView.this.hasInDiscColor = false;
                    }
                    PrivateRadioCardView.this.invalidate();
                }
            });
            this.transAnim = va;
            va.start();
        } catch (Throwable ignored) {
            this.outDiscActive = false;
            this.outDiscOffsetX = 0.0f;
            this.hasInDiscColor = false;
            this.discOffsetX = 0.0f;
            invalidate();
        }
    }

    @Override public boolean performClick() {
        super.performClick();
        return true;
    }

    private void disallowParentIntercept(boolean z) {
        try {
            android.view.ViewParent viewParent = getParent();
            while (viewParent != null) {
                viewParent.requestDisallowInterceptTouchEvent(z);
                viewParent = viewParent.getParent();
            }
        } catch (Throwable ignored) {
        }
    }

    @Override public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        float f = x - this.rCard.left;
        float max = Math.max(1.0f, this.rCard.width());
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            // Do not snap disc position when touching mid-animation: keep current offset as drag base.
            cancelAnimatorsOnly();
            this.outDiscActive = false;
            this.hasInDiscColor = false;
            this.dragBaseOff = this.discOffsetX;
            this.dragBaseEx = this.swipeExtraDeg;
            this.downX = x;
            this.downY = y;
            this.downAt = SystemClock.uptimeMillis();
            this.swipeReady = false;
            this.pendingDir = 0;
            this.downMode = 0;
            if (this.radioActive && this.rEnd.contains(x, y)) {
                this.downMode = 2;
                return true;
            } else if (this.radioActive) {
                if (f >= max * 0.44f) {
                    this.downMode = 3;
                    return true;
                }
                this.downMode = 1;
                return true;
            } else if (f < max * 0.6f) {
                this.downMode = 1;
                return true;
            } else {
                return false;
            }
        } else if (actionMasked == 2) {
            float dx = x - this.downX;
            float dy = y - this.downY;
            float adx = Math.abs(dx);
            float ady = Math.abs(dy);
            if (this.downMode == 3) {
                if (adx < this.dp * 14.0f && ady > this.dp * 12.0f && ady > adx * 1.1f) {
                    this.downMode = 0;
                    this.swipeReady = false;
                    disallowParentIntercept(false);
                    animateSwipeRelease(false, 0, this.discOffsetX, this.swipeExtraDeg);
                    return false;
                }
                if (adx > this.dp * 6.0f) disallowParentIntercept(true);
                updateDragVisual(dx);
                this.swipeReady = adx > this.dp * 24.0f;
                if (adx > this.dp * 4.0f) this.pendingDir = dx < 0.0f ? -1 : 1;
                return true;
            }
            if (this.downMode == 1) {
                if (this.radioActive && adx > this.dp * 10.0f && adx > ady * 1.15f) {
                    this.downMode = 3;
                    disallowParentIntercept(true);
                    updateDragVisual(dx);
                    this.swipeReady = adx > this.dp * 24.0f;
                    this.pendingDir = dx < 0.0f ? -1 : 1;
                    return true;
                }
                if (Math.hypot(dx, dy) > this.dp * 6.0f) {
                    this.downMode = 0;
                    disallowParentIntercept(false);
                }
                return this.downMode != 0;
            }
            return this.downMode == 2;
        } else if (actionMasked == 1) {
            int i = this.downMode;
            this.downMode = 0;
            disallowParentIntercept(false);
            boolean z = SystemClock.uptimeMillis() - this.downAt > 1200;
            if (i == 2) {
                if (this.rEnd.contains(x, y) && this.listener != null) {
                    performClick();
                    this.listener.onEndRadio();
                }
                return true;
            } else if (i == 1) {
                if (Math.hypot(x - this.downX, y - this.downY) < this.dp * 6.0f && !z && this.listener != null) {
                    performClick();
                    this.listener.onStartOrToggle();
                }
                return true;
            } else if (i == 3) {
                float curOff = this.discOffsetX;
                float curEx = this.swipeExtraDeg;
                int dir = this.pendingDir != 0 ? this.pendingDir : (x < this.downX ? -1 : 1);
                boolean okSwipe = this.swipeReady && Math.abs(x - this.downX) > this.dp * 20.0f && Math.abs(y - this.downY) < this.dp * 60.0f && this.listener != null;
                this.swipeReady = false;
                if (okSwipe) {
                    performClick();
                    animateSwipeRelease(true, dir, curOff, curEx);
                    this.listener.onSwipeTrack(dir);
                } else {
                    animateSwipeRelease(false, 0, curOff, curEx);
                }
                return true;
            } else {
                return false;
            }
        } else if (actionMasked == 3) {
            this.downMode = 0;
            this.swipeReady = false;
            disallowParentIntercept(false);
            animateSwipeRelease(false, 0, this.discOffsetX, this.swipeExtraDeg);
            return false;
        } else {
            return super.onTouchEvent(motionEvent);
        }
    }
}
