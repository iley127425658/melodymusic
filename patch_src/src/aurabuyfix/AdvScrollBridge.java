package aurabuyfix;

import android.util.Log;
import android.view.View;
import android.widget.ScrollView;

/**
 * Drives the host detail-page TopAppBar collapse state (l67 inside host a12 holder) from the native
 * Settings->Advanced ScrollView. The real a12 holder is captured from the Settings nav content lambda
 * in aw.i; reading CompositionLocal h21.d there yields the default sentinel and does nothing.
 * l67.a() returns progress 0..1 (0 = expanded large title, 1 = collapsed small title + frosted bar).
 */
public final class AdvScrollBridge {
    public static volatile Object sState; // l67
    private static volatile Object sHolder;
    private static float sDensity = 3.0f;
    private static int sLastSy = 0;
    private static int sLogCount = 0;
    private static int sDiagCount = 0;

    private static void diag(String msg) {
        try {
            Log.i("AdvSettings", msg);
            if (sDiagCount++ < 24) {
                Class<?> c = Class.forName("s95");
                c.getMethod("b", String.class, String.class).invoke(null, "ADVTOP", msg);
            }
        } catch (Throwable ignored) { }
    }

    private static Object unwrap(Object b) {
        if (b == null) return null;
        try {
            if (b.getClass().getName().equals("l67")) return null; // sentinel default local: ignore
            Object st = b.getClass().getField("a").get(b);
            if (st != null && st.getClass().getName().equals("l67")) return st;
        } catch (Throwable ignored) { }
        return null;
    }

    public static void setBehavior(Object b) {
        try {
            Object st = unwrap(b);
            if (st == null) {
                if (sLogCount < 6) {
                    sLogCount++;
                    diag("ignore behavior " + (b == null ? "null" : b.getClass().getName()));
                }
                return;
            }
            sHolder = b;
            sState = st;
            if (sLogCount < 6) {
                sLogCount++;
                diag("setBehavior " + b.getClass().getName() + " state=" + st.getClass().getName() + " sy=" + sLastSy);
            }
            apply(sLastSy);
        } catch (Throwable t) {
            try { Log.w("AdvSettings", "setBehavior err", t); } catch (Throwable ignored) { }
        }
    }

    public static void attach(final ScrollView sv) {
        try {
            if (sv == null) return;
            if (sv.getResources() != null && sv.getResources().getDisplayMetrics() != null) {
                float d = sv.getResources().getDisplayMetrics().density;
                if (d > 0f) sDensity = d;
            }
            sLastSy = sv.getScrollY();
            sv.setOnScrollChangeListener(new View.OnScrollChangeListener() {
                @Override
                public void onScrollChange(View v, int sx, int sy, int osx, int osy) {
                    sLastSy = sy < 0 ? 0 : sy;
                    apply(sLastSy);
                }
            });
            apply(sLastSy);
            if (sLogCount < 6) {
                sLogCount++;
                diag("attach sv=" + sv + " state=" + sState + " density=" + sDensity);
            }
        } catch (Throwable t) {
            try { Log.w("AdvSettings", "attach err", t); } catch (Throwable ignored) { }
        }
    }

    private static void setFloat(Object x45, float v) throws Exception {
        x45.getClass().getMethod("i", float.class).invoke(x45, Float.valueOf(v));
    }

    private static void apply(int sy) {
        try {
            Object st = sState;
            if (st == null) return;
            Object bState = st.getClass().getField("b").get(st);
            Object cState = st.getClass().getField("c").get(st);
            Object dState = st.getClass().getField("d").get(st);
            if (bState == null || cState == null || dState == null) return;

            float range = 64f * sDensity;
            if (range < 48f) range = 192f;
            if (sy <= 0) {
                bState.getClass().getMethod("setValue", Object.class).invoke(bState, Boolean.TRUE);
                setFloat(cState, 0f);
                setFloat(dState, 0f);
            } else {
                float off = sy > range ? range : (float) sy;
                bState.getClass().getMethod("setValue", Object.class).invoke(bState, Boolean.FALSE);
                setFloat(cState, -range);
                setFloat(dState, -off);
            }
            if (sDiagCount < 24) {
                diag("scroll sy=" + sy + " progress=" + (sy <= 0 ? 0f : Math.min(1f, sy / range)));
            }
        } catch (Throwable t) {
            if (sDiagCount++ < 24) diag("apply err " + t);
        }
    }
}
