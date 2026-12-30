package aurabuyfix;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
/* loaded from: D:\melody_final_work\b6_work\hb_anim_w\hb.dex */
public final class HeartbeatSkeletonView extends View {
    private static final float COVER_DP = 44.0f;
    private static final float PITCH_DP = 61.26f;
    private static final int ROW_COUNT = 30;
    private static final float TARGET_COVER_LEFT_DP = 19.8f;
    private static final float TARGET_COVER_TOP0_DP = 210.55f;
    private static final float TEXT_LEFT_FROM_COVER_LEFT_DP = 55.7f;
    private boolean attached;
    private final int[] cardLoc;
    private WeakReference<View> cardRef;
    private final float d;
    private final int[] loc;
    private final Paint pBar;
    private final Paint pSweep;
    private final RectF rect;
    private final long t0;
    private final int tint;

    @Override // android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    public HeartbeatSkeletonView(Context context, int i) {
        super(context);
        this.loc = new int[2];
        this.cardLoc = new int[2];
        this.pBar = new Paint(1);
        Paint paint = new Paint(1);
        this.pSweep = paint;
        this.rect = new RectF();
        this.attached = true;
        this.d = context.getResources().getDisplayMetrics().density;
        this.tint = i;
        this.t0 = SystemClock.uptimeMillis();
        paint.setStyle(Paint.Style.FILL);
        setBackgroundColor(0);
        setClickable(false);
        setFocusable(false);
        setImportantForAccessibility(2);
    }

    private float dp(float f) {
        return f * this.d;
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.attached = true;
        setClipBounds(null);
        postInvalidateOnAnimation();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        this.attached = false;
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        if (i == 0 && this.attached) {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        if (size <= 0) {
            size = getResources().getDisplayMetrics().widthPixels;
        }
        setMeasuredDimension(size, Math.round(dp(1837.7999f)));
    }

    private View findRadioCard() {
        try {
            WeakReference<View> weakReference = this.cardRef;
            View view = weakReference != null ? weakReference.get() : null;
            if (view == null || !view.isShown() || view.getWidth() <= 0 || view.getHeight() <= 0) {
                View findRadioCardInTree = findRadioCardInTree(getRootView());
                this.cardRef = findRadioCardInTree != null ? new WeakReference<>(findRadioCardInTree) : null;
                return findRadioCardInTree;
            }
            return view;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static View findRadioCardInTree(View view) {
        if (view != null && view.getVisibility() == 0) {
            if ("aurabuyfix.PrivateRadioCardView".equals(view.getClass().getName())) {
                return view;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i = 0; i < childCount; i++) {
                    View findRadioCardInTree = findRadioCardInTree(viewGroup.getChildAt(i));
                    if (findRadioCardInTree != null) {
                        return findRadioCardInTree;
                    }
                }
            }
        }
        return null;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        float f2;
        float f3;
        long uptimeMillis;
        long j;
        float f4;
        float f5;
        float f6;
        boolean z;
        float f7;
        boolean z2;
        int i;
        float f8;
        super.onDraw(canvas);
        int i2 = getResources().getDisplayMetrics().widthPixels;
        getLocationOnScreen(this.loc);
        View findRadioCard = findRadioCard();
        boolean z3 = findRadioCard != null && findRadioCard.isShown();
        if (z3) {
            findRadioCard.getLocationOnScreen(this.cardLoc);
            f = this.cardLoc[0];
            f2 = findRadioCard.getWidth() + f;
            f3 = this.cardLoc[1] + findRadioCard.getHeight();
        } else {
            f = 0.0f;
            f2 = 0.0f;
            f3 = 0.0f;
        }
        float dp = dp(TARGET_COVER_LEFT_DP);
        if (z3) {
            dp = Math.max(dp, f);
        }
        float dp2 = dp(TARGET_COVER_TOP0_DP);
        if (z3) {
            dp2 = Math.max(dp2, dp(10.0f) + f3);
        }
        float f9 = dp2;
        float f10 = i2;
        float max = Math.max(dp(80.0f), (z3 ? Math.min(f10 - dp(12.0f), f2) : f10 - dp(72.0f)) - dp);
        int[] iArr = this.loc;
        float f11 = dp - iArr[0];
        float f12 = f9 - iArr[1];
        canvas.save();
        if (getMeasuredWidth() > 0) {
            i2 = getMeasuredWidth();
        }
        canvas.clipRect(0.0f, 0.0f, i2, getMeasuredHeight() > 0 ? getMeasuredHeight() : Math.round(dp(1837.7999f)));
        canvas.translate(f11, f12);
        float dp3 = dp(COVER_DP);
        float dp4 = dp(PITCH_DP);
        float dp5 = dp(TEXT_LEFT_FROM_COVER_LEFT_DP);
        float max2 = Math.max(dp(24.0f), (max - dp5) - dp(6.0f));
        boolean isLightTint = isLightTint();
        float f13 = f3;
        float uptimeMillis2 = ((float) (SystemClock.uptimeMillis() - this.t0)) / 1000.0f;
        float pow = 1.0f - ((float) Math.pow(1.0d - Math.min(1.0d, (uptimeMillis - j) / 240.0d), 2.0d));
        int i3 = 0;
        while (i3 < ROW_COUNT) {
            float f14 = i3;
            float f15 = f14 * dp4;
            float f16 = f9 + f15;
            float f17 = f16 + dp3;
            if ((!z3 || f16 >= f13 + dp(8.0f)) && f17 > 0.0f) {
                f4 = f9;
                float sin = (((float) Math.sin((3.0f * uptimeMillis2) - (0.23f * f14))) * 0.5f) + 0.5f;
                float f18 = 255.0f * pow;
                if (isLightTint) {
                    f5 = sin * 0.05f;
                    f6 = 0.1f;
                } else {
                    f5 = sin * 0.04f;
                    f6 = 0.075f;
                }
                int i4 = (int) (f18 * (f5 + f6));
                if (i4 < 8) {
                    i4 = 8;
                }
                if (i4 > 90) {
                    i4 = 90;
                }
                this.pBar.setColor(withA(this.tint, i4));
                float f19 = f15 + dp3;
                this.rect.set(0.0f, f15, dp3, f19);
                int i5 = i3;
                canvas.drawRoundRect(this.rect, dp(4.0f), dp(4.0f), this.pBar);
                float dp6 = dp(11.5f);
                float dp7 = dp(10.0f);
                float dp8 = dp(6.2f) + f15;
                z = z3;
                float dp9 = dp(28.5f) + f15;
                f7 = pow;
                this.rect.set(dp5, dp8, (((frac(0.6180339f * f14) * 0.24f) + 0.42f) * max2) + dp5, dp6 + dp8);
                canvas.drawRoundRect(this.rect, dp(4.0f), dp(4.0f), this.pBar);
                this.pBar.setColor(withA(this.tint, Math.max(6, (int) (i4 * 0.86f))));
                this.rect.set(dp5, dp9, (((frac((f14 * 0.381966f) + 0.3f) * 0.22f) + 0.3f) * max2) + dp5, dp7 + dp9);
                canvas.drawRoundRect(this.rect, dp(4.0f), dp(4.0f), this.pBar);
                float dp10 = dp(140.0f);
                float f20 = (-dp10) + (((2.0f * dp10) + max) * ((uptimeMillis2 % 1.9f) / 1.9f));
                canvas.save();
                canvas.clipRect(0.0f, f15, max, f19);
                z2 = false;
                float f21 = f20 + dp10;
                this.pSweep.setShader(new LinearGradient(f20, 0.0f, f21, 0.0f, new int[]{0, withA(-1, isLightTint ? 14 : 24), 0}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
                i = i5;
                f8 = dp5;
                canvas.drawRect(f20, f15, f21, f19, this.pSweep);
                this.pSweep.setShader(null);
                canvas.restore();
            } else {
                f8 = dp5;
                z = z3;
                f7 = pow;
                f4 = f9;
                z2 = false;
                i = i3;
            }
            i3 = i + 1;
            dp5 = f8;
            f9 = f4;
            z3 = z;
            pow = f7;
        }
        canvas.restore();
        if (this.attached && isShown()) {
            postInvalidateOnAnimation();
        }
    }

    private static float frac(float f) {
        return f - ((float) Math.floor(f));
    }

    private boolean isLightTint() {
        return ((((double) Color.red(this.tint)) * 0.299d) + (((double) Color.green(this.tint)) * 0.587d)) + (((double) Color.blue(this.tint)) * 0.114d) > 140.0d;
    }

    private static int withA(int i, int i2) {
        if (i2 < 0) {
            i2 = 0;
        }
        if (i2 > 255) {
            i2 = 255;
        }
        return Color.argb(i2, Color.red(i), Color.green(i), Color.blue(i));
    }
}
