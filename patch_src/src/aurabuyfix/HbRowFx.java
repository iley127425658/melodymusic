package aurabuyfix;

/**
 * Suppresses ArtFx.staggerRow only for heartbeat tab row composition.
 *
 * Heartbeat rows share tk3.p with other lists. ArtFx.staggerRow keys its global
 * FadeEnt map by song object and assigns alpha=0 + delay by composition arrival
 * order. On heartbeat (rp -> hu0(3) -> tk3.p), songs already present in sRowEnts
 * appear instantly at alpha=1 while new songs start at alpha=0 with 0..715ms delay
 * and slide offset, producing bottom-rows-first out-of-order ghost fading after
 * the loading skeleton disappears.
 */
public final class HbRowFx {
    private static final ThreadLocal<int[]> DEPTH = new ThreadLocal<>();

    private HbRowFx() {
    }

    public static void enter() {
        int[] d = DEPTH.get();
        if (d == null) {
            d = new int[1];
            DEPTH.set(d);
        }
        d[0]++;
    }

    public static void exit() {
        int[] d = DEPTH.get();
        if (d != null && d[0] > 0) {
            d[0]--;
        }
    }

    public static boolean suppressing() {
        int[] d = DEPTH.get();
        return d != null && d[0] > 0;
    }
}
