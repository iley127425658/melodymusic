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
import android.view.ViewParent;

/**
 * Heartbeat loading skeleton aligned 1:1 with the loaded heartbeat list.
 *
 * The parent Box wraps its loading child in padding(32.dp) + Alignment.Center, so instead of relying
 * on layout position we self-correct in onDraw via getLocationOnScreen() to place row 0's cover at the
 * exact screen position measured from the loaded list:
 *   cover left = 19.8dp from screen left, cover 0 top = 210.55dp from screen top,
 *   cover = 44dp, row pitch = 61.26dp (62dp rhythm of real rows incl. divider), 30 rows (共30首).
 * Ancestor ViewGroup clipping is disabled so translated rows outside own bounds are not clipped.
 */
public final class HeartbeatSkeletonView extends View {
    private static final float COVER_DP = 44.0f;
    private static final float PITCH_DP = 61.26f;
    private static final float TARGET_COVER_LEFT_DP = 19.8f;
    private static final float TARGET_COVER_TOP0_DP = 210.55f;
    private static final float TEXT_LEFT_FROM_COVER_LEFT_DP = 55.7f; // 44dp cover + 11.7dp gap
    private static final int ROW_COUNT = 30;

    private final float d;
    private final int tint;
    private final long t0;
    private final int[] loc = new int[2];
    private final Paint pBar = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint pSweep = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private boolean attached = true;

    public HeartbeatSkeletonView(Context ctx, int tint) {
        super(ctx);
        this.d = ctx.getResources().getDisplayMetrics().density;
        this.tint = tint;
        this.t0 = SystemClock.uptimeMillis();
        pSweep.setStyle(Paint.Style.FILL);
        setBackgroundColor(Color.TRANSPARENT);
        setClickable(false);
        setFocusable(false);
        setImportantForAccessibility(2);
    }

    private float dp(float v) {
        return v * d;
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        return false;
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        return false;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        disableClippingUpwards();
        postInvalidateOnAnimation();
    }

    private void disableClippingUpwards() {
        try {
            setClipBounds(null);
            ViewParent p = getParent();
            int depth = 0;
            while (p instanceof ViewGroup && depth < 12) {
                ViewGroup vg = (ViewGroup) p;
                vg.setClipChildren(false);
                vg.setClipToPadding(false);
                p = vg.getParent();
                depth++;
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        attached = false;
        super.onDetachedFromWindow();
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (visibility == VISIBLE && attached) {
            disableClippingUpwards();
            postInvalidateOnAnimation();
        }
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        if (w <= 0) {
            w = getResources().getDisplayMetrics().widthPixels;
        }
        setMeasuredDimension(w, Math.round(dp(ROW_COUNT * PITCH_DP)));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int screenW = getResources().getDisplayMetrics().widthPixels;
        getLocationOnScreen(loc);

        // Target screen position of row 0 cover top-left.
        float targetScreenX = dp(TARGET_COVER_LEFT_DP);
        float targetScreenY = dp(TARGET_COVER_TOP0_DP);
        // Translate so local (0,0) maps to target screen position.
        float dx = targetScreenX - loc[0];
        float dy = targetScreenY - loc[1];

        disableClippingUpwards();
        canvas.save();
        canvas.translate(dx, dy);

        float coverSize = dp(COVER_DP);
        float pitch = dp(PITCH_DP);
        float textX = dp(TEXT_LEFT_FROM_COVER_LEFT_DP);
        // Local right limit: keep bars clear of the duration / more-button column on the right.
        float baseScreenX = loc[0] + dx; // == targetScreenX
        float rightLocal = screenW - dp(72.0f) - baseScreenX;
        float maxTextW = Math.max(dp(24.0f), rightLocal - textX - dp(6.0f));
        boolean dark = isLightTint();

        long now = SystemClock.uptimeMillis();
        float elapsed = (now - t0) / 1000.0f;
        float enter = 1.0f - (float) Math.pow(1.0 - Math.min(1.0, (now - t0) / 240.0), 2.0);

        for (int i = 0; i < ROW_COUNT; i++) {
            float coverY = i * pitch;
            float breath = ((float) Math.sin(3.0f * elapsed - i * 0.23f) * 0.5f + 0.5f);
            int alpha = (int) (enter * 255 * (dark ? (0.10f + 0.05f * breath) : (0.075f + 0.04f * breath)));
            if (alpha < 8) alpha = 8;
            if (alpha > 90) alpha = 90;

            pBar.setColor(withA(tint, alpha));
            rect.set(0, coverY, coverSize, coverY + coverSize);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            float r1 = 0.42f + 0.24f * frac(i * 0.6180339f);
            float r2 = 0.30f + 0.22f * frac(i * 0.3819660f + 0.3f);
            float bar1H = dp(11.5f);
            float bar2H = dp(10.0f);
            // Align with real title line and subtitle line centers measured on loaded rows.
            float bar1Top = coverY + dp(6.2f);
            float bar2Top = coverY + dp(28.5f);

            rect.set(textX, bar1Top, textX + maxTextW * r1, bar1Top + bar1H);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            pBar.setColor(withA(tint, Math.max(6, (int) (alpha * 0.86f))));
            rect.set(textX, bar2Top, textX + maxTextW * r2, bar2Top + bar2H);
            canvas.drawRoundRect(rect, dp(4.0f), dp(4.0f), pBar);

            // Horizontal sweep across this row.
            float sweepW = dp(140.0f);
            float f6 = (elapsed % 1.9f) / 1.9f;
            float sx = (-sweepW) + ((rightLocal + sweepW * 2) * f6);
            canvas.save();
            canvas.clipRect(0, coverY, rightLocal, coverY + coverSize);
            int[] cols = new int[]{0, withA(-1, dark ? 14 : 24), 0};
            pSweep.setShader(new LinearGradient(sx, 0, sx + sweepW, 0, cols,
                    new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(sx, coverY, sx + sweepW, coverY + coverSize, pSweep);
            pSweep.setShader(null);
            canvas.restore();
        }

        canvas.restore();

        if (attached && isShown()) {
            postInvalidateOnAnimation();
        }
    }

    private static float frac(float v) {
        return v - (float) Math.floor(v);
    }

    private boolean isLightTint() {
        return (Color.red(tint) * 0.299 + Color.green(tint) * 0.587 + Color.blue(tint) * 0.114) > 140.0;
    }

    private static int withA(int color, int a) {
        if (a < 0) a = 0;
        if (a > 255) a = 255;
        return Color.argb(a, Color.red(color), Color.green(color), Color.blue(color));
    }
}
