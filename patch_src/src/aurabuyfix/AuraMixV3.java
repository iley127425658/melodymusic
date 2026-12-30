package aurabuyfix;

import java.lang.reflect.Method;

/**
 * AuraMix v3 + A2 crossfade refinements (numeric transformations + window planner hooks).
 * A2 settings:
 *  - mix_xfade_enabled (default true): curve/duration/BPM-adaptive crossfade enhancement
 *  - mix_xfade_duration (0=短, 1=标准, 2=长)
 *  - mix_xfade_strength (0=柔和, 1=鲜明)
 */
public final class AuraMixV3 {
    private static Method sSuD;
    private static Method sSuB;

    private AuraMixV3() {}

    private static boolean on(String key) {
        try { return HubEnv.prefBool(key, true); } catch (Throwable t) { return true; }
    }

    /** Log-normal prior centered at 114 BPM (width 0.48, weight 0.42). */
    public static double refineAcf(int windowLen, Object det, int lag, double corr) {
        try {
            if (!on("auramix_v3_enabled")) return corr;
            if (lag <= 0 || Double.isNaN(corr) || Double.isInfinite(corr)) return corr;
            double bpm = 60000.0 / (lag * 20.0);
            double logDiff = Math.log(bpm / 114.0) / 0.48;
            double prior = Math.exp(-0.5 * logDiff * logDiff);
            double out = corr * (0.58 + 0.42 * prior);
            return out < 0.0 ? 0.0 : (out > 1.0 ? 1.0 : out);
        } catch (Throwable t) {
            return corr;
        }
    }

    /** Soft-knee loudness gain refinement + 0.05 dB quantization to reduce jitter. */
    public static Double refineGainDb(Double gainDb) {
        try {
            if (gainDb == null) return null;
            if (!on("auramix_v3_enabled") || !on("auramix_v3_gain")) return gainDb;
            double g = gainDb.doubleValue();
            if (Double.isNaN(g) || Double.isInfinite(g)) return gainDb;
            if (g > 1.5) {
                g = 1.5 + (g - 1.5) * 0.5;
                if (g > 2.4) g = 2.4;
            } else if (g < -8.0) {
                g = -8.0 + (g + 8.0) * 0.85;
                if (g < -9.5) g = -9.5;
            }
            double q = Math.round(g / 0.05) * 0.05;
            if (q > 2.4) q = 2.4;
            return Double.valueOf(q);
        } catch (Throwable t) {
            return gainDb;
        }
    }

    /** Linear multiplier soft ceiling to protect against peak overshoot. */
    public static double refineLinearGain(double g) {
        try {
            if (!on("auramix_v3_enabled") || !on("auramix_v3_gain")) return g;
            if (Double.isNaN(g) || Double.isInfinite(g) || g <= 0.0) return g;
            double out = g;
            if (g > 1.2) out = 1.2 + (g - 1.2) * 0.35;
            if (g < 0.32) out = 0.32 + (g - 0.32) * 0.5;
            if (out < 0.30) out = 0.30;
            return out;
        } catch (Throwable t) {
            return g;
        }
    }

    /** Snap tail/alignment window length to 20 ms grid to avoid tiny fractional-window micro-gaps. */
    public static long refineTailWindow(long ms) {
        try {
            if (!on("auramix_v3_enabled") || !on("auramix_tail_grid")) return ms;
            if (ms <= 0L) return ms;
            long q = Math.round(ms / 20.0) * 20L;
            if (ms >= 100L && q < 100L) q = 100L;
            return q > 0L ? q : ms;
        } catch (Throwable t) {
            return ms;
        }
    }

    private static int prefIndex(String key, int def, int max) {
        try {
            int v = HubEnv.prefInt(key, def);
            if (v < 0) v = 0;
            if (v > max) v = max;
            return v;
        } catch (Throwable t) {
            return def;
        }
    }

    private static double durationScale() {
        int d = prefIndex("mix_xfade_duration", 1, 2);
        if (d == 0) return 0.70;   // 短
        if (d == 2) return 1.45;   // 长
        return 1.0;                // 标准
    }

    private static double curveMixAlpha() {
        return prefIndex("mix_xfade_strength", 0, 1) == 1 ? 0.62 : 0.28;
    }

    /**
     * Blend host smoothstep curve with an equal-power sine shoulder so overlapping vocals
     * hand over more evenly without a mid-fade loudness dip. Strength picks blend ratio.
     */
    public static double mixCurve(double g) {
        try {
            if (!on("mix_xfade_enabled") || Double.isNaN(g) || Double.isInfinite(g)) return g;
            if (g <= 0.0) return 0.0;
            if (g >= 1.0) return 1.0;
            double eq = Math.sin(g * Math.PI * 0.5);
            double a = curveMixAlpha();
            double out = (1.0 - a) * g + a * eq;
            return out < 0.0 ? 0.0 : (out > 1.0 ? 1.0 : out);
        } catch (Throwable t) {
            return g;
        }
    }

    /**
     * Called from pv.smali in place of su.d(...). Same 24 register slots as original instance invoke.
     * A2: scales transition window by duration preset, guards beat-mash when BPM/style diverge too far,
     * and scales crossfade gain balance by strength preset.
     */
    public static void applyMixCommand(Object suObj, long startMs, long endMs, Object tuObj,
                                       double bGain, int frameOffset, boolean beatMash,
                                       double beatMs, long beatAnchorUs, double nextBeatMs,
                                       long nextBeatAnchorUs, long bassSwapAtUs, long bassSwapLenUs,
                                       double styleDist) {
        long j1 = startMs, j2 = endMs;
        double g = bGain;
        boolean mash = beatMash;
        try {
            if (suObj != null && on("mix_xfade_enabled") && j2 > j1) {
                long len = j2 - j1;
                long minLen = 2500L;
                double scaled = len * durationScale();
                long newLen = Math.max(minLen, (long) scaled);
                long maxLen = Math.max(len, (long) (len * 2.0));
                if (newLen > maxLen) newLen = maxLen;
                long mid = j1 + len / 2L;
                long nStart = mid - newLen / 2L;
                long nEnd = nStart + newLen;
                if (nStart < 0L) { nEnd -= nStart; nStart = 0L; }
                j1 = nStart;
                j2 = nEnd;

                // BPM / style mismatch: drop beat-mash tempo forcing and use smooth pure crossfade instead.
                if (mash) {
                    boolean bpmFar = (beatMs > 20.0 && nextBeatMs > 20.0)
                            && Math.abs(beatMs - nextBeatMs) / beatMs > 0.07;
                    boolean styleFar = styleDist > 0.78;
                    if (bpmFar || styleFar) mash = false;
                }
                // Intensity influences overlap gain softness slightly without audible level jumps.
                double alpha = curveMixAlpha();
                g = bGain * (1.0 - 0.08 * alpha);
            }
        } catch (Throwable ignored) {}

        try {
            if (sSuD == null) {
                sSuD = suObj.getClass().getMethod("d", long.class, long.class, Class.forName("tu"),
                        double.class, int.class, boolean.class, double.class, long.class, double.class,
                        long.class, long.class, long.class, double.class);
                sSuD.setAccessible(true);
            }
            sSuD.invoke(suObj, j1, j2, tuObj, g, frameOffset, mash, beatMs, beatAnchorUs, nextBeatMs,
                    nextBeatAnchorUs, bassSwapAtUs, bassSwapLenUs, styleDist);
        } catch (Throwable ignored) {}
    }

    /** Called from st/pv where su.b(JJ) fade window is issued (ms). */
    public static void applyFadeWindow(Object suObj, long startMs, long endMs) {
        long e = endMs;
        try {
            if (suObj != null && on("mix_xfade_enabled") && e > startMs) {
                long len = e - startMs;
                long scaled = (long) Math.max(1200L, len * durationScale());
                if (scaled <= len * 2L) e = startMs + scaled;
            }
        } catch (Throwable ignored) {}
        try {
            if (sSuB == null) {
                sSuB = suObj.getClass().getMethod("b", long.class, long.class);
                sSuB.setAccessible(true);
            }
            sSuB.invoke(suObj, startMs, e);
        } catch (Throwable ignored) {}
    }
}
