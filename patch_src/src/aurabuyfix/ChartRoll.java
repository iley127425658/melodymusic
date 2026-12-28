package aurabuyfix;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Count-up / rolling number effect for pie chart, bar chart and their numbers.
 * Bar numbers and pie percentages scale with each view's public float field `animProgress`
 * (1.0f = real value, so untouched draws are identical to original).
 */
public final class ChartRoll {
    private ChartRoll() {}

    private static final Map<Class<?>, Field> sProgFields = new HashMap<Class<?>, Field>();
    private static final Map<Class<?>, Field> sBarCountFields = new HashMap<Class<?>, Field>();

    private static final WeakHashMap<View, ValueAnimator> sViewAnims = new WeakHashMap<View, ValueAnimator>();
    private static final WeakHashMap<TextView, ValueAnimator> sTextAnims = new WeakHashMap<TextView, ValueAnimator>();

    private static float progressOf(Object view) {
        try {
            Class<?> cls = view.getClass();
            Field f;
            synchronized (sProgFields) {
                f = sProgFields.get(cls);
                if (f == null) {
                    f = cls.getField("animProgress");
                    f.setAccessible(true);
                    sProgFields.put(cls, f);
                }
            }
            return f.getFloat(view);
        } catch (Throwable t) {
            return 1.0f;
        }
    }

    private static void setProgress(View v, float p) {
        try {
            Field f;
            synchronized (sProgFields) {
                f = sProgFields.get(v.getClass());
                if (f == null) {
                    f = v.getClass().getField("animProgress");
                    f.setAccessible(true);
                    sProgFields.put(v.getClass(), f);
                }
            }
            f.setFloat(v, p);
            v.invalidate();
        } catch (Throwable ignored) {
        }
    }

    /** Multiply already-computed angle by current progress. */
    public static float scaleAngle(float angle, Object view) {
        return angle * progressOf(view);
    }

    /** Full sweep angle for a 0..1 fraction (360 * fraction * progress). */
    public static float fractionAngle(float fraction, Object view) {
        return 360.0f * fraction * progressOf(view);
    }

    /** Bar label: count * progress rounded to integer, formatted like String.valueOf(J). */
    public static String scaledBarText(long count, Object view) {
        long v = Math.round(count * progressOf(view));
        return Long.toString(v);
    }

    /** Pie legend item (Integer pct) scaled by progress; keeps reference type for StringBuilder.append(Object). */
    public static Integer scaledIntObj(Object intObj, Object view) {
        int v = 0;
        if (intObj instanceof Number) {
            v = Math.round(((Number) intObj).intValue() * progressOf(view));
        }
        return Integer.valueOf(v);
    }

    public static void rollAll(View barView, View pieView, TextView subTv) {
        try {
            PathInterpolator interp = new android.view.animation.PathInterpolator(0.18f, 0.80f, 0.22f, 1.0f);
            if (barView != null) animateView(barView, 80L, 950L, interp);
            if (pieView != null) animateView(pieView, 220L, 1050L, interp);
            if (subTv != null) animateSubSongs(subTv, 220L, 1050L, interp);
        } catch (Throwable ignored) {
        }
    }

    private static void cancelViewAnim(View v) {
        ValueAnimator old;
        synchronized (sViewAnims) {
            old = sViewAnims.remove(v);
        }
        if (old != null) {
            try { old.cancel(); } catch (Throwable ignored) {}
        }
    }

    private static void animateView(final View view, long delay, long dur, android.view.animation.Interpolator interp) {
        cancelViewAnim(view);
        setProgress(view, 0f);
        ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
        va.setDuration(dur);
        va.setStartDelay(delay);
        va.setInterpolator(interp);
        final WeakReference<View> ref = new WeakReference<View>(view);
        va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override public void onAnimationUpdate(ValueAnimator animation) {
                View v = ref.get();
                if (v != null) {
                    Object val = animation.getAnimatedValue();
                    if (val instanceof Float) setProgress(v, ((Float) val).floatValue());
                }
            }
        });
        va.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                View v = ref.get();
                if (v != null) {
                    setProgress(v, 1f);
                    synchronized (sViewAnims) { sViewAnims.remove(v); }
                }
            }
        });
        synchronized (sViewAnims) { sViewAnims.put(view, va); }
        va.start();
    }

    private static void animateSubSongs(final TextView tv, long delay, long dur, android.view.animation.Interpolator interp) {
        final String full;
        try {
            CharSequence cs = tv.getText();
            full = cs != null ? cs.toString() : "";
        } catch (Throwable t) {
            return;
        }
        // Find last arabic digit run (e.g. "收录 123 首不同歌曲" -> 123).
        int end = -1, start = -1;
        for (int i = full.length() - 1; i >= 0; i--) {
            char c = full.charAt(i);
            boolean d = (c >= '0' && c <= '9');
            if (d && end < 0) { end = i + 1; start = i; }
            else if (d && end > 0) { start = i; }
            else if (end > 0) { break; }
        }
        if (start < 0 || end < 0 || end <= start) return;
        final String prefix = full.substring(0, start);
        final String suffix = full.substring(end);
        long target;
        try {
            target = Long.parseLong(full.substring(start, end));
        } catch (Throwable t) {
            return;
        }
        if (target <= 0) return;

        synchronized (sTextAnims) {
            ValueAnimator old = sTextAnims.remove(tv);
            if (old != null) { try { old.cancel(); } catch (Throwable ignored) {} }
        }
        tv.setText(prefix + "0" + suffix);

        ValueAnimator va = ValueAnimator.ofFloat(0f, 1f);
        va.setDuration(dur);
        va.setStartDelay(delay);
        va.setInterpolator(interp);
        final long tFinal = target;
        va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override public void onAnimationUpdate(ValueAnimator animation) {
                try {
                    float p = ((Float) animation.getAnimatedValue()).floatValue();
                    long cur = Math.round(tFinal * p);
                    tv.setText(prefix + Long.toString(cur) + suffix);
                } catch (Throwable ignored) {}
            }
        });
        va.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                try { tv.setText(full); } catch (Throwable ignored) {}
                synchronized (sTextAnims) { sTextAnims.remove(tv); }
            }
        });
        synchronized (sTextAnims) { sTextAnims.put(tv, va); }
        va.start();
    }
}
