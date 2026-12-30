package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.view.View;
import android.view.animation.LinearInterpolator;
/* loaded from: D:\melody_final_work\b6_work\hb_anim_w\hb.dex */
public class HeartbeatLoadingView extends View {
    private final int mAccent;
    private ValueAnimator mAnimator;
    private final Matrix mArcMatrix;
    private final Paint mArcPaint;
    private final RectF mArcRect;
    private final Paint mBarPaint;
    private final boolean mDark;
    private final Paint mDiscPaint;
    private final Paint mDotPaint;
    private final Paint mGlowPaint;
    private float mPhase;
    private final Paint mRingPaint;
    private final Paint mShadowPaint;
    private float mSweepCx;
    private float mSweepCy;
    private SweepGradient mSweepShader;
    private final RectF mTmpRect;

    public HeartbeatLoadingView(Context context, int i, boolean z) {
        super(context);
        UiTextScale.watch(this);
        this.mGlowPaint = new Paint(1);
        Paint paint = new Paint(1);
        this.mRingPaint = paint;
        this.mDiscPaint = new Paint(1);
        Paint paint2 = new Paint(1);
        this.mShadowPaint = paint2;
        Paint paint3 = new Paint(1);
        this.mArcPaint = paint3;
        this.mBarPaint = new Paint(1);
        this.mDotPaint = new Paint(1);
        this.mTmpRect = new RectF();
        this.mArcRect = new RectF();
        this.mArcMatrix = new Matrix();
        this.mSweepCx = -1.0f;
        this.mSweepCy = -1.0f;
        this.mPhase = 0.0f;
        this.mAccent = i;
        this.mDark = z;
        paint.setStyle(Paint.Style.STROKE);
        paint.setColor(i);
        paint3.setStyle(Paint.Style.STROKE);
        paint3.setStrokeCap(Paint.Cap.ROUND);
        paint3.setStrokeWidth(dp(3.4f));
        paint2.setColor(z ? 855638016 : 335544320);
        setLayerType(2, null);
        setClickable(false);
        setWillNotDraw(false);
    }

    private float dp(float f) {
        return (f * getResources().getDisplayMetrics().density) + 0.5f;
    }

    private static int withAlpha(int i, int i2) {
        return (i & 16777215) | ((i2 & 255) << 24);
    }

    private static float clamp01(float f) {
        if (f < 0.0f) {
            return 0.0f;
        }
        if (f > 1.0f) {
            return 1.0f;
        }
        return f;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        if (size <= 0) {
            size = dp(240.0f) > 0.0f ? (int) dp(240.0f) : 400;
        }
        setMeasuredDimension(size, Math.round(dp(206.0f)));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        super.onDraw(canvas);
        float width = getWidth();
        float height = getHeight();
        if (width <= 0.0f || height <= 0.0f) {
            return;
        }
        float f = width * 0.5f;
        float dp = (height * 0.5f) - dp(12.0f);
        double d = this.mPhase * 6.2831855f;
        double d2 = d * 2.0d;
        float dp2 = dp(66.0f) + (dp(6.0f) * ((((float) Math.sin(d2 - 1.5707963267948966d)) * 0.5f) + 0.5f));
        Paint paint = this.mGlowPaint;
        int[] iArr = new int[2];
        iArr[0] = withAlpha(this.mAccent, this.mDark ? 42 : 34);
        iArr[1] = withAlpha(this.mAccent, 0);
        paint.setShader(new RadialGradient(f, dp, dp2, iArr, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawCircle(f, dp, dp2, this.mGlowPaint);
        for (int i2 = 0; i2 < 3; i2++) {
            float f2 = 1.0f;
            float f3 = (this.mPhase + (i2 / 3.0f)) % 1.0f;
            float f4 = 1.0f - f3;
            float dp3 = dp(32.0f) + ((dp(74.0f) - dp(32.0f)) * (1.0f - (f4 * f4)));
            float clamp01 = clamp01(f3 * 5.0f) * f4;
            this.mRingPaint.setStrokeWidth(dp(1.5f) + (dp(0.8f) * f4));
            Paint paint2 = this.mRingPaint;
            int i3 = this.mAccent;
            float f5 = clamp01 * 78.0f;
            if (this.mDark) {
                f2 = 1.15f;
            }
            paint2.setColor(withAlpha(i3, (int) (f5 * f2)));
            canvas.drawCircle(f, dp, dp3, this.mRingPaint);
        }
        float dp4 = dp(31.0f);
        canvas.drawCircle(f, dp(3.0f) + dp, dp(1.5f) + dp4, this.mShadowPaint);
        this.mDiscPaint.setColor(this.mDark ? -14341838 : -1);
        this.mDiscPaint.setStyle(Paint.Style.FILL);
        canvas.drawCircle(f, dp, dp4, this.mDiscPaint);
        this.mRingPaint.setColor(withAlpha(this.mAccent, this.mDark ? 70 : 42));
        this.mRingPaint.setStrokeWidth(dp(1.2f));
        canvas.drawCircle(f, dp, dp4, this.mRingPaint);
        if (this.mSweepShader != null && this.mSweepCx == f && this.mSweepCy == dp) {
            i = 0;
        } else {
            this.mSweepCx = f;
            this.mSweepCy = dp;
            int withAlpha = withAlpha(this.mAccent, 0);
            i = 0;
            this.mSweepShader = new SweepGradient(f, dp, new int[]{withAlpha, withAlpha(this.mAccent, 45), withAlpha(this.mAccent, 150), this.mAccent, withAlpha}, new float[]{0.0f, 0.28f, 0.62f, 0.86f, 1.0f});
        }
        float dp5 = dp(3.5f) + dp4;
        this.mArcRect.set(f - dp5, dp - dp5, f + dp5, dp5 + dp);
        this.mArcMatrix.setRotate(this.mPhase * 360.0f, f, dp);
        this.mSweepShader.setLocalMatrix(this.mArcMatrix);
        this.mArcPaint.setShader(this.mSweepShader);
        canvas.drawArc(this.mArcRect, 0.0f, 360.0f, false, this.mArcPaint);
        float dp6 = dp(6.4f);
        float dp7 = dp(10.2f);
        float dp8 = dp(2.6f);
        this.mBarPaint.setStyle(Paint.Style.FILL);
        Paint paint3 = this.mBarPaint;
        float f6 = dp - dp7;
        float f7 = dp + dp7;
        boolean z = this.mDark;
        paint3.setShader(new LinearGradient(f, f6, f, f7, z ? -7355649 : -13926401, z ? -11627009 : -13335809, Shader.TileMode.CLAMP));
        for (int i4 = i; i4 < 5; i4++) {
            double d3 = i4;
            float clamp012 = ((dp7 - dp8) * clamp01((((float) Math.sin((3.0d * d) + (0.92d * d3))) * 0.3f) + 0.5f + (((float) Math.sin(((5.0d * d) - (d3 * 1.37d)) + 1.1d)) * 0.2f))) + dp8;
            float f8 = f + ((i4 - 2) * dp6);
            this.mTmpRect.set(f8 - dp(1.8f), dp - clamp012, f8 + dp(1.8f), dp + clamp012);
            canvas.drawRoundRect(this.mTmpRect, dp(2.0f), dp(2.0f), this.mBarPaint);
        }
        this.mBarPaint.setShader(null);
        float dp9 = dp + dp4 + dp(27.0f);
        float dp10 = dp(11.0f);
        for (int i5 = i; i5 < 3; i5++) {
            float sin = (((float) Math.sin(d2 - (i5 * 1.15d))) * 0.5f) + 0.5f;
            float dp11 = dp(2.1f) + (dp(0.9f) * sin);
            this.mDotPaint.setStyle(Paint.Style.FILL);
            this.mDotPaint.setColor(withAlpha(this.mAccent, (int) ((sin * 175.0f) + 80.0f)));
            canvas.drawCircle(f + ((i5 - 1) * dp10), dp9, dp11, this.mDotPaint);
        }
    }

    private void startAnim() {
        ValueAnimator valueAnimator = this.mAnimator;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            return;
        }
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.mAnimator = ofFloat;
        ofFloat.setDuration(1800L);
        this.mAnimator.setRepeatCount(-1);
        this.mAnimator.setInterpolator(new LinearInterpolator());
        this.mAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: aurabuyfix.HeartbeatLoadingView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator2) {
                HeartbeatLoadingView.this.mPhase = ((Float) valueAnimator2.getAnimatedValue()).floatValue();
                HeartbeatLoadingView.this.postInvalidateOnAnimation();
            }
        });
        this.mAnimator.start();
    }

    private void stopAnim() {
        ValueAnimator valueAnimator = this.mAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
            this.mAnimator = null;
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        startAnim();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        stopAnim();
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        if (i == 0 && isAttachedToWindow()) {
            startAnim();
        } else {
            stopAnim();
        }
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        if (i == 0) {
            startAnim();
        } else {
            stopAnim();
        }
    }
}
