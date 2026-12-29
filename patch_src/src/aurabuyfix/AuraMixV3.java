package aurabuyfix;

/**
 * AuraMix v3 algorithm refinements (pure numeric transformations, togglable via HubEnv).
 */
public final class AuraMixV3 {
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
}
