package aurabuyfix;

import java.lang.reflect.Method;

/**
 * Playback progress bar feel polish (mod23):
 * - 100% finger-tracking while dragging (no smoothing lag on finger position).
 * - On release, holds the finger-released fraction until the player's external progress
 *   catches up (or timeout), eliminating the 1-2 frame snap-back jump to pre-seek position.
 * - Outside seek transitions, gently eases small playback tick steps and snaps on large seeks.
 */
public final class ProgressPolish {
    private static boolean sInit = false;
    private static boolean sWasDragging = false;
    private static float sDisplay = 0.0f;
    private static float sHoldPos = 0.0f;
    private static long sHoldUntilMs = 0L;
    private static long sLastFrameNanos = 0L;
    private static Method sGetValue = null;

    private ProgressPolish() {
    }

    private static float clamp01(float v) {
        if (Float.isNaN(v)) return 0.0f;
        return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v);
    }

    private static boolean readDragging(Object dragState) {
        if (dragState == null) return false;
        try {
            if (sGetValue == null) {
                Method m = dragState.getClass().getMethod("getValue");
                m.setAccessible(true);
                sGetValue = m;
            }
            Object v = sGetValue.invoke(dragState);
            if (v instanceof Boolean) return ((Boolean) v).booleanValue();
        } catch (Throwable ignored) {
            try {
                Method m = dragState.getClass().getMethod("getValue");
                m.setAccessible(true);
                sGetValue = m;
                Object v = m.invoke(dragState);
                if (v instanceof Boolean) return ((Boolean) v).booleanValue();
            } catch (Throwable ignored2) {
            }
        }
        return false;
    }

    public static float resolveProgress(float candidate, Object dragState) {
        try {
            float target = clamp01(candidate);
            boolean dragging = readDragging(dragState);
            long nowNanos = System.nanoTime();
            float dt = sLastFrameNanos == 0L ? 0.016f : (nowNanos - sLastFrameNanos) / 1000000000.0f;
            sLastFrameNanos = nowNanos;
            if (dt < 0.001f) dt = 0.001f;
            if (dt > 0.06f) dt = 0.06f;

            if (dragging) {
                sWasDragging = true;
                sHoldUntilMs = 0L;
                sDisplay = target;
                sHoldPos = target;
                sInit = true;
                return target;
            }

            if (sWasDragging) {
                sWasDragging = false;
                sHoldPos = clamp01(sDisplay);
                sHoldUntilMs = System.currentTimeMillis() + 500L;
            }

            if (sHoldUntilMs > 0L) {
                long nowMs = System.currentTimeMillis();
                if (nowMs >= sHoldUntilMs || Math.abs(target - sHoldPos) <= 0.02f) {
                    sHoldUntilMs = 0L;
                } else {
                    sDisplay = sHoldPos;
                    sInit = true;
                    return sDisplay;
                }
            }

            if (!sInit || Math.abs(target - sDisplay) > 0.05f) {
                sDisplay = target;
                sInit = true;
            } else {
                float diff = target - sDisplay;
                if (Math.abs(diff) > 0.0004f) {
                    float k = dt * 12.0f;
                    if (k > 1.0f) k = 1.0f;
                    sDisplay = clamp01(sDisplay + diff * k);
                } else {
                    sDisplay = target;
                }
            }
            return clamp01(sDisplay);
        } catch (Throwable t) {
            return candidate;
        }
    }
}
