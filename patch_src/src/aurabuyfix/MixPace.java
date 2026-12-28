package aurabuyfix;

import java.lang.reflect.Field;

/**
 * Tightens AuraMix scheduler polling only while a transition plan is armed (pv.B != null),
 * so overlap handoff triggers near the planned startMs instead of overshooting into late-short/late-reglue.
 */
public final class MixPace {
    private static volatile Field armedField;

    public static long refine(long defaultMs, Object pvObj) {
        if (defaultMs <= 20L || pvObj == null) {
            return defaultMs;
        }
        try {
            Field f = armedField;
            if (f == null || f.getDeclaringClass() != pvObj.getClass()) {
                f = pvObj.getClass().getDeclaredField("B");
                f.setAccessible(true);
                armedField = f;
            }
            if (f.get(pvObj) != null) {
                return 20L;
            }
        } catch (Throwable ignored) {
        }
        return defaultMs;
    }
}
