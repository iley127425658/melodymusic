package aurabuyfix;

import android.os.SystemClock;

import java.lang.reflect.Method;

public final class ProgressPolish {
    private static Method mIq6Get;

    private static boolean sInit = false;
    private static float sDisplay = 0f;
    private static boolean sWasDragging = false;

    // 100ms velocity estimation ring
    private static final long[] sTimes = new long[32];
    private static final float[] sVals = new float[32];
    private static int sVIdx = 0;

    // Release spring state
    private static long sReleaseStartMs = -1L;
    private static float sReleaseFrom = 0f;
    private static float sReleaseTarget = 0f;
    private static float sHoldPos = 0f;

    // Track-change transition state
    private static float sTrackDisplay = 0f;
    private static long sTrackTransStart = -1L;
    private static float sTrackFrom = 0f;
    private static float sPrevTarget = 0f;

    private ProgressPolish() {
    }

    private static void init() {
        try {
            mIq6Get = Class.forName("iq6").getMethod("getValue");
        } catch (Throwable ignored) {
        }
        sInit = true;
    }

    private static boolean isDragging(Object dragState) {
        try {
            if (mIq6Get != null) {
                Object v = mIq6Get.invoke(dragState);
                return Boolean.TRUE.equals(v);
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    // Unit-step spring response with peak overshoot = 1.060 and settling to 1.0 at u=1.
    private static float springCurve(float u) {
        u = Math.max(0f, Math.min(1f, u));
        final double a = 16.12;
        final double b = 18.0;
        double val = 1.0 - Math.exp(-a * u) * (Math.cos(b * u) + (a / b) * Math.sin(b * u));
        return (float) val;
    }

    private static float easeOut(float u) {
        u = Math.max(0f, Math.min(1f, u));
        return 1f - (1f - u) * (1f - u);
    }

    public static float resolveProgress(float candidate, Object dragState) {
        if (!sInit) init();
        float target = clamp01(candidate);
        long now = SystemClock.uptimeMillis();
        boolean dragging = isDragging(dragState);

        // Push sample into 32-entry ring (millis + target)
        sTimes[sVIdx] = now;
        sVals[sVIdx] = target;
        sVIdx = (sVIdx + 1) % sTimes.length;

        // Track-change detection: non-drag target drops from > 0.5 to < 0.02
        if (!dragging && sTrackTransStart < 0L && target < 0.02f && sPrevTarget > 0.5f && sReleaseStartMs < 0L) {
            sTrackTransStart = now;
            sTrackFrom = sDisplay;
        }
        sPrevTarget = target;

        // Track transition: 120ms ease-out to 0 + 240ms ease-out to target, then hand back to sDisplay
        if (sTrackTransStart >= 0L) {
            if (dragging) {
                sTrackTransStart = -1L;
                sDisplay = target;
                sHoldPos = target;
            } else {
                long el = now - sTrackTransStart;
                if (el <= 120L) {
                    sTrackDisplay = sTrackFrom * (1f - easeOut(el / 120f));
                    return clamp01(sTrackDisplay);
                } else if (el <= 360L) {
                    sTrackDisplay = target * easeOut((el - 120L) / 240f);
                    return clamp01(sTrackDisplay);
                } else {
                    sTrackTransStart = -1L;
                    sDisplay = target;
                    sHoldPos = target;
                    return target;
                }
            }
        }

        // Find sample closest to (now - 100ms) for velocity estimate
        float vel = 0f;
        int bestIdx = -1;
        long bestDiff = Long.MAX_VALUE;
        for (int k = 0; k < sTimes.length; k++) {
            int idx = (sVIdx - 1 - k + 32) % 32;
            long age = now - sTimes[idx];
            if (age >= 0L) {
                long d = Math.abs(age - 100L);
                if (d < bestDiff) {
                    bestDiff = d;
                    bestIdx = idx;
                }
            }
        }
        if (bestIdx >= 0) {
            long spanMs = now - sTimes[bestIdx];
            if (spanMs >= 40L) vel = (target - sVals[bestIdx]) * (1000f / spanMs);
        }

        if (dragging) {
            sReleaseStartMs = -1L;
            if (sWasDragging) {
                // Already in drag
            } else {
                sDisplay = target;
                sHoldPos = target;
            }
            if (Math.abs(vel) < 0.4f) {
                // Slow drag: exact 1:1 following
                sDisplay = target;
                sHoldPos = target;
            } else {
                // Fast drag: slight inertia lead (tau=0.06s, clamp +-0.04) + tau=0.05s low-pass
                float lead = Math.max(-0.04f, Math.min(0.04f, vel * 0.06f));
                float desired = clamp01(target + lead);
                float alpha = (float) (1.0 - Math.exp(-0.016 / 0.05));
                // Estimate frame dt from recent frame spacing (~16ms)
                sDisplay = sDisplay + (desired - sDisplay) * alpha;
                sHoldPos = sDisplay;
            }
            sWasDragging = true;
            return clamp01(sDisplay);
        }

        // Drag -> release transition
        if (sWasDragging) {
            sWasDragging = false;
            sReleaseStartMs = now;
            sReleaseFrom = sDisplay;
            sReleaseTarget = target;
            sHoldPos = target;
        }

        // Release spring phase (180ms overshoot 1.06) + sHoldPos hold
        if (sReleaseStartMs >= 0L) {
            long el = now - sReleaseStartMs;
            if (el <= 180L) {
                float u = el / 180f;
                float v = sReleaseFrom + (sReleaseTarget - sReleaseFrom) * springCurve(u);
                sDisplay = v;
                sHoldPos = sReleaseTarget;
                return clamp01(v);
            } else if (Math.abs(target - sReleaseTarget) <= 0.02f && el < 420L) {
                // Short hold (<= ~200ms after spring settles at 180ms; extend slightly up to 240ms if host lags) while host catches up
                long holdElapsed = el - 180L;
                if (holdElapsed <= 220L) {
                    sDisplay = sReleaseTarget;
                    return clamp01(sDisplay);
                }
            }
            sReleaseStartMs = -1L;
            sDisplay = target;
        }

        // Normal playback monotonic smooth catch-up
        float diff = target - sDisplay;
        if (Math.abs(diff) > 0.05f) {
            sDisplay = target;
        } else if (diff < 0f && -diff < 0.003f) {
            // Tiny backward drift (<0.3% progress): do not follow, keep monotonic
        } else if (Math.abs(diff) < 0.00025f) {
            sDisplay = target;
        } else {
            float alpha = (float) (1.0 - Math.exp(-0.016 / 0.10));
            sDisplay += diff * alpha;
        }
        return clamp01(sDisplay);
    }
}
