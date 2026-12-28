package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.view.View;
import android.view.animation.LinearInterpolator;

/**
 * Pure-custom animated loading indicator for the heartbeat (心动) page.
 * Runs a single hardware-accelerated ValueAnimator driving Canvas drawing:
 *  - soft breathing ambient glow
 *  - three sonar ripple rings expanding & fading out
 *  - frosted center disc with a rotating comet gradient ring
 *  - five live equalizer bars dancing inside the disc
 *  - three staggered breathing dots underneath
 * Stops automatically when detached from window or invisible.
 */
public class HeartbeatLoadingView extends View {
    private final int mAccent;
    private final boolean mDark;
    private final Paint mGlowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mRingPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mDiscPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mShadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mArcPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mBarPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint mDotPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF mTmpRect = new RectF();
    private final RectF mArcRect = new RectF();
    private final Matrix mArcMatrix = new Matrix();
    private SweepGradient mSweepShader;
    private float mSweepCx = -1f;
    private float mSweepCy = -1f;
    private ValueAnimator mAnimator;
    private float mPhase = 0f;

    public HeartbeatLoadingView(Context context, int accent, boolean dark) {
        super(context);
        mAccent = accent;
        mDark = dark;

        mRingPaint.setStyle(Paint.Style.STROKE);
        mRingPaint.setColor(mAccent);

        mArcPaint.setStyle(Paint.Style.STROKE);
        mArcPaint.setStrokeCap(Paint.Cap.ROUND);
        mArcPaint.setStrokeWidth(dp(3.4f));

        mShadowPaint.setColor(mDark ? 0x33000000 : 0x14000000);

        setLayerType(View.LAYER_TYPE_HARDWARE, null);
        setClickable(false);
        setWillNotDraw(false);
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density + 0.5f;
    }

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        if (w <= 0) {
            w = dp(240f) > 0 ? (int) dp(240f) : 400;
        }
        setMeasuredDimension(w, (int) Math.round(dp(206f)));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth();
        float h = getHeight();
        if (w <= 0f || h <= 0f) {
            return;
        }
        float cx = w * 0.5f;
        float cy = h * 0.5f - dp(12f);
        float t = mPhase * (float) (Math.PI * 2.0);

        // 1. Breathing ambient glow
        float glowPulse = 0.5f + 0.5f * (float) Math.sin(t * 2.0 - Math.PI / 2.0);
        float glowR = dp(66f) + dp(6f) * glowPulse;
        mGlowPaint.setShader(new RadialGradient(cx, cy, glowR,
                new int[]{withAlpha(mAccent, mDark ? 42 : 34), withAlpha(mAccent, 0)},
                null, Shader.TileMode.CLAMP));
        canvas.drawCircle(cx, cy, glowR, mGlowPaint);

        // 2. Sonar ripple rings (3 staggered)
        for (int i = 0; i < 3; i++) {
            float p = (mPhase + i / 3f) % 1f;
            float eased = 1f - (1f - p) * (1f - p);
            float radius = dp(32f) + (dp(74f) - dp(32f)) * eased;
            float alphaFactor = (1f - p) * clamp01(p * 5f);
            mRingPaint.setStrokeWidth(dp(1.5f) + dp(0.8f) * (1f - p));
            mRingPaint.setColor(withAlpha(mAccent, (int) (78f * alphaFactor * (mDark ? 1.15f : 1f))));
            canvas.drawCircle(cx, cy, radius, mRingPaint);
        }

        float discR = dp(31f);

        // 3. Center frosted disc + soft elevation shadow
        canvas.drawCircle(cx, cy + dp(3f), discR + dp(1.5f), mShadowPaint);
        mDiscPaint.setColor(mDark ? 0xFF252932 : 0xFFFFFFFF);
        mDiscPaint.setStyle(Paint.Style.FILL);
        canvas.drawCircle(cx, cy, discR, mDiscPaint);
        mRingPaint.setColor(withAlpha(mAccent, mDark ? 70 : 42));
        mRingPaint.setStrokeWidth(dp(1.2f));
        canvas.drawCircle(cx, cy, discR, mRingPaint);

        // 4. Rotating comet gradient ring (sweep shader drawn around disc rim)
        if (mSweepShader == null || mSweepCx != cx || mSweepCy != cy) {
            mSweepCx = cx;
            mSweepCy = cy;
            int softAccent = withAlpha(mAccent, 0);
            int faintAccent = withAlpha(mAccent, 45);
            int midAccent = withAlpha(mAccent, 150);
            mSweepShader = new SweepGradient(cx, cy,
                    new int[]{softAccent, faintAccent, midAccent, mAccent, softAccent},
                    new float[]{0f, 0.28f, 0.62f, 0.86f, 1f});
        }
        float ringRadius = discR + dp(3.5f);
        mArcRect.set(cx - ringRadius, cy - ringRadius, cx + ringRadius, cy + ringRadius);
        mArcMatrix.setRotate(mPhase * 360f, cx, cy);
        mSweepShader.setLocalMatrix(mArcMatrix);
        mArcPaint.setShader(mSweepShader);
        canvas.drawArc(mArcRect, 0f, 360f, false, mArcPaint);

        // 5. Five live equalizer bars inside the disc
        float barSpacing = dp(6.4f);
        float maxHalf = dp(10.2f);
        float minHalf = dp(2.6f);
        mBarPaint.setStyle(Paint.Style.FILL);
        mBarPaint.setShader(new LinearGradient(cx, cy - maxHalf, cx, cy + maxHalf,
                mDark ? 0xFF8FC2FF : 0xFF2B7FFF, mDark ? 0xFF4E95FF : 0xFF3482FF, Shader.TileMode.CLAMP));
        for (int i = 0; i < 5; i++) {
            float v = 0.5f
                    + 0.30f * (float) Math.sin(t * 3.0 + i * 0.92)
                    + 0.20f * (float) Math.sin(t * 5.0 - i * 1.37 + 1.1);
            v = clamp01(v);
            float half = minHalf + (maxHalf - minHalf) * v;
            float bx = cx + (i - 2) * barSpacing;
            mTmpRect.set(bx - dp(1.8f), cy - half, bx + dp(1.8f), cy + half);
            canvas.drawRoundRect(mTmpRect, dp(2f), dp(2f), mBarPaint);
        }
        mBarPaint.setShader(null);

        // 6. Three staggered breathing dots below
        float dotY = cy + discR + dp(27f);
        float dotGap = dp(11f);
        for (int k = 0; k < 3; k++) {
            float wave = 0.5f + 0.5f * (float) Math.sin(t * 2.0 - k * 1.15);
            float r = dp(2.1f) + dp(0.9f) * wave;
            int a = (int) (80 + 175 * wave);
            mDotPaint.setStyle(Paint.Style.FILL);
            mDotPaint.setColor(withAlpha(mAccent, a));
            canvas.drawCircle(cx + (k - 1) * dotGap, dotY, r, mDotPaint);
        }
    }

    private void startAnim() {
        if (mAnimator != null && mAnimator.isRunning()) {
            return;
        }
        mAnimator = ValueAnimator.ofFloat(0f, 1f);
        mAnimator.setDuration(1800L);
        mAnimator.setRepeatCount(ValueAnimator.INFINITE);
        mAnimator.setInterpolator(new LinearInterpolator());
        mAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mPhase = ((Float) animation.getAnimatedValue()).floatValue();
                postInvalidateOnAnimation();
            }
        });
        mAnimator.start();
    }

    private void stopAnim() {
        if (mAnimator != null) {
            mAnimator.cancel();
            mAnimator = null;
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        startAnim();
    }

    @Override
    protected void onDetachedFromWindow() {
        stopAnim();
        super.onDetachedFromWindow();
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (visibility == VISIBLE && isAttachedToWindow()) {
            startAnim();
        } else {
            stopAnim();
        }
    }

    @Override
    protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility == VISIBLE) {
            startAnim();
        } else {
            stopAnim();
        }
    }
}
