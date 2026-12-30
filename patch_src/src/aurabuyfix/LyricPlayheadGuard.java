package aurabuyfix;

import android.os.SystemClock;
import java.lang.reflect.Field;
import java.util.WeakHashMap;

/**
 * Playhead anti-jitter for hi5.u(JZ)V (AuraPlayer 1.0.3 port).
 * Keeps hi5's anchor (m0/n0) monotonic so its native extrapolation m0 + (now - n0) * p0
 * never jumps backwards on small async position-poll regressions, while real seeks (>800ms),
 * pause/resume and playback-speed changes snap immediately.
 */
public final class LyricPlayheadGuard {
    private static final long SEEK_THRESHOLD_MS = 800L;

    private static final class State {
        boolean hasPlayhead;
        long floorMs;
        float lastSpeed = 1.0f;
    }

    private static final WeakHashMap<Object, State> sStates = new WeakHashMap<Object, State>();
    private static volatile Field fM0, fN0, fO0, fP0;

    private LyricPlayheadGuard() {}

    private static boolean ensureFields(Class<?> c) {
        if (fM0 != null) return true;
        try {
            fM0 = c.getDeclaredField("m0"); fM0.setAccessible(true);
            fN0 = c.getDeclaredField("n0"); fN0.setAccessible(true);
            fO0 = c.getDeclaredField("o0"); fO0.setAccessible(true);
            fP0 = c.getDeclaredField("p0"); fP0.setAccessible(true);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Called from hi5.u(JZ)V before hi5's own UI/invalidate branch logic. */
    public static void update(Object hi5View, long ms, boolean isPlaying) {
        try {
            if (hi5View == null) return;
            if (!ensureFields(hi5View.getClass())) {
                writeFallback(hi5View, ms, isPlaying);
                return;
            }
            long now = SystemClock.uptimeMillis();
            synchronized (sStates) {
                State st = sStates.get(hi5View);
                if (st == null) { st = new State(); sStates.put(hi5View, st); }

                boolean wasPlaying = fO0.getBoolean(hi5View);
                long oldM0 = fM0.getLong(hi5View);
                long oldN0 = fN0.getLong(hi5View);
                float speed = fP0.getFloat(hi5View);
                float safeSpeed = speed > 0f ? speed : 1.0f;

                long elapsed = now - oldN0;
                if (elapsed < 0L) elapsed = 0L;
                long expected = wasPlaying ? (long) (oldM0 + elapsed * safeSpeed) : oldM0;
                if (st.hasPlayhead && expected < st.floorMs) expected = st.floorMs;

                boolean speedChanged = Math.abs(speed - st.lastSpeed) > 0.001f;
                long delta = ms - expected;
                if (delta < 0L) delta = -delta;
                boolean isSeek = st.hasPlayhead && delta > SEEK_THRESHOLD_MS;

                long anchor;
                if (!st.hasPlayhead || !isPlaying || !wasPlaying || speedChanged || isSeek) {
                    anchor = ms;
                    st.floorMs = ms;
                    st.hasPlayhead = true;
                } else if (ms >= expected) {
                    anchor = ms;
                    if (ms > st.floorMs) st.floorMs = ms;
                } else {
                    // Small async poll regression: hold anchor at the extrapolated playhead so
                    // lyric position never rewinds, and keep advancing naturally from there.
                    anchor = expected;
                    if (expected > st.floorMs) st.floorMs = expected;
                }

                fM0.setLong(hi5View, anchor);
                fN0.setLong(hi5View, now);
                fO0.setBoolean(hi5View, isPlaying);
                st.lastSpeed = speed;
            }
        } catch (Throwable ignored) {
            writeFallback(hi5View, ms, isPlaying);
        }
    }

    private static void writeFallback(Object view, long ms, boolean playing) {
        try {
            fM0.setLong(view, ms);
            fN0.setLong(view, SystemClock.uptimeMillis());
            fO0.setBoolean(view, playing);
        } catch (Throwable ignored) {}
    }
}
