package aurabuyfix;

import android.util.Log;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import java.lang.ref.WeakReference;

public final class SingLongPress implements Runnable {
    private static final long LONG_PRESS_MS = 520L;
    private static SingLongPress INSTANCE;

    private boolean pending;
    private boolean fired;
    private float downX;
    private float downY;
    private long downTime;
    private WeakReference<View> viewRef;

    static {
        INSTANCE = new SingLongPress();
    }

    private SingLongPress() {
    }

    private static float dp(View v, float value) {
        float density = v.getResources().getDisplayMetrics().density;
        return value * (density > 0.0f ? density : 1.0f);
    }

    public static boolean onTouch(View view, MotionEvent ev) {
        try {
            if (view == null || ev == null) {
                return false;
            }
            int action = ev.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                view.removeCallbacks(INSTANCE);
                INSTANCE.pending = true;
                INSTANCE.fired = false;
                INSTANCE.downX = ev.getX();
                INSTANCE.downY = ev.getY();
                INSTANCE.downTime = ev.getDownTime();
                INSTANCE.viewRef = new WeakReference<View>(view);
                view.postDelayed(INSTANCE, LONG_PRESS_MS);
                return false;
            }
            if (action == MotionEvent.ACTION_MOVE) {
                if (INSTANCE.fired) {
                    return true;
                }
                if (INSTANCE.pending) {
                    float dx = Math.abs(ev.getX() - INSTANCE.downX);
                    float dy = Math.abs(ev.getY() - INSTANCE.downY);
                    if (dx > dp(view, 6.0f) || dy > dp(view, 3.0f)) {
                        INSTANCE.pending = false;
                        view.removeCallbacks(INSTANCE);
                    }
                }
                return false;
            }
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                view.removeCallbacks(INSTANCE);
                INSTANCE.pending = false;
                if (INSTANCE.fired) {
                    INSTANCE.fired = false;
                    return true;
                }
                return false;
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    public void run() {
        if (!pending) {
            return;
        }
        pending = false;
        View v = viewRef != null ? viewRef.get() : null;
        if (v == null || !v.isAttachedToWindow()) {
            return;
        }
        fired = true;
        try {
            v.performHapticFeedback(0);
        } catch (Throwable ignored) {
        }
        try {
            long now = SystemClock.uptimeMillis();
            MotionEvent cancel = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_CANCEL, downX, downY, 0);
            try {
                v.onTouchEvent(cancel);
            } finally {
                cancel.recycle();
            }

            MssSingBridge.setStrength(0.5f);
            MssSingBridge.syncNativeState();

            float w = (float) v.getWidth();
            float h = (float) v.getHeight();
            float x = w * 0.5f;
            float y = h - dp(v, 20.0f);
            if (w > 0.0f && h > 0.0f && y > 0.0f && y < h) {
                MotionEvent dEv = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_DOWN, x, y, 0);
                try {
                    v.onTouchEvent(dEv);
                } finally {
                    dEv.recycle();
                }
                MotionEvent uEv = MotionEvent.obtain(downTime, now + 10L, MotionEvent.ACTION_UP, x, y, 0);
                try {
                    v.onTouchEvent(uEv);
                } finally {
                    uEv.recycle();
                }
            }

            MssSingBridge.setStrength(0.5f);
            MssSingBridge.syncNativeState();
            v.invalidate();
            Log.i("SingLongPress", "long press -> original passthrough (strength=0.5)");
        } catch (Throwable th) {
            try {
                MssSingBridge.setStrength(0.5f);
                MssSingBridge.syncNativeState();
            } catch (Throwable ignored) {
            }
            Log.w("SingLongPress", "long press reset err: " + th);
        }
    }
}
