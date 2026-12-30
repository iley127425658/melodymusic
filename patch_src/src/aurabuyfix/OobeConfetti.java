package aurabuyfix;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import java.util.Random;

/** One-shot 1.2s confetti (~75 pieces) above the title; never overlaps the bottom button. */
public final class OobeConfetti extends View {
    private static final int[] COLORS = {0xFF0071E3, 0xFF34C759, 0xFFFF9F0A, 0xFFAF52DE, 0xFFFFD60A, 0xFF0A84FF};
    private static final int COUNT = 75;

    private static class Piece {
        float x0, y0, vx, vy, g, phase, freq, amp, rot0, vrot;
        int color;
    }

    private final Piece[] mPieces = new Piece[COUNT];
    private final Paint mP = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF mR = new RectF();
    private ValueAnimator mAnim;
    private long mStartMs = 0L;
    private float mBottomSafe = 0f;
    private final Random mRand = new Random(20261230L);

    public OobeConfetti(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
    }

    public void start() {
        cancelInternal();
        float w = getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels;
        float h = getHeight() > 0 ? getHeight() : getResources().getDisplayMetrics().heightPixels;
        float dp = getResources().getDisplayMetrics().density;
        mBottomSafe = h - 170f * dp;
        mStartMs = System.currentTimeMillis();
        mPiecesInit(w, h, dp);
        mAnim = ValueAnimator.ofFloat(0f, 1f);
        mAnim.setDuration(1200L);
        mAnim.setInterpolator(new LinearInterpolator());
        mAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override public void onAnimationUpdate(ValueAnimator animation) { invalidate(); }
        });
        mAnim.addListener(new android.animation.AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(android.animation.Animator animation) {
                post(new Runnable() {
                    @Override public void run() { removeFromParent(); }
                });
            }
        });
        mAnim.start();
    }

    private void mPiecesInit(float w, float h, float dp) {
        for (int i = 0; i < COUNT; i++) {
            Piece p = new Piece();
            p.x0 = w * (0.16f + mRand.nextFloat() * 0.68f);
            p.y0 = dp * (18f + mRand.nextFloat() * 38f);
            p.vx = (mRand.nextFloat() - 0.5f) * dp * 520f;
            p.vy = -(dp * (120f + mRand.nextFloat() * 210f));
            p.g = dp * 980f;
            p.phase = mRand.nextFloat() * 6.28f;
            p.freq = 9f + mRand.nextFloat() * 9f;
            p.amp = dp * (10f + mRand.nextFloat() * 14f);
            p.rot0 = mRand.nextFloat() * 360f;
            p.vrot = (mRand.nextFloat() - 0.5f) * 720f;
            p.color = COLORS[i % COLORS.length];
            mPieces[i] = p;
        }
    }

    private void removeFromParent() {
        try {
            if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
        } catch (Throwable ignored) {}
    }

    private void cancelInternal() {
        if (mAnim != null) {
            mAnim.cancel();
            mAnim = null;
        }
    }

    @Override protected void onDetachedFromWindow() {
        cancelInternal();
        super.onDetachedFromWindow();
    }

    @Override protected void onDraw(Canvas c) {
        super.onDraw(c);
        if (mStartMs == 0L) return;
        float t = (System.currentTimeMillis() - mStartMs) / 1000f; // seconds
        if (t < 0f || t > 1.25f) return;
        float u = Math.min(1f, t / 1.2f);
        float dp = getResources().getDisplayMetrics().density;
        float alpha = u > 0.62f ? 1f - (u - 0.62f) / 0.38f : 1f;
        for (Piece p : mPieces) {
            if (p == null) continue;
            float x = p.x0 + p.vx * t + (float) Math.sin(t * p.freq + p.phase) * p.amp;
            float y = p.y0 + p.vy * t + 0.5f * p.g * t * t;
            if (y > mBottomSafe || y < -20f) continue;
            c.save();
            c.translate(x, y);
            c.rotate(p.rot0 + p.vrot * t);
            mP.setColor(p.color);
            mP.setAlpha((int) (alpha * 255));
            float hw = 4f * dp, hh = 7f * dp;
            mR.set(-hw, -hh, hw, hh);
            c.drawRoundRect(mR, 2f * dp, 2f * dp, mP);
            c.restore();
        }
    }
}
