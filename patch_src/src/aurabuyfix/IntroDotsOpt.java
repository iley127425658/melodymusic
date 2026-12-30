package aurabuyfix;

import java.lang.reflect.Method;
import java.util.List;

/**
 * Throttled/cached wrappers for IntroDots per-frame helpers.
 */
public final class IntroDotsOpt {
    private IntroDotsOpt() {}

    private static final Method M_FIRST_SUNG;
    private static final Method M_RESOLVE_INK;

    private static List sList;
    private static int sListSize = -1;
    private static int sFirstVal;
    private static long sFirstAtMs;

    private static int sInkVal = -1;
    private static long sInkAtMs = Long.MIN_VALUE / 2;
    private static boolean sInkInit;

    static {
        Method m1 = null, m2 = null;
        try {
            Class<?> cls = Class.forName("aurabuyfix.IntroDots");
            m1 = cls.getDeclaredMethod("firstSungStartMs", List.class);
            m1.setAccessible(true);
            m2 = cls.getDeclaredMethod("resolveInkColor", Object.class);
            m2.setAccessible(true);
        } catch (Throwable ignored) {}
        M_FIRST_SUNG = m1;
        M_RESOLVE_INK = m2;
    }

    public static int firstSungCached(List lines) {
        if (lines == null || lines.isEmpty()) return 0;
        long now = System.currentTimeMillis();
        if (lines == sList && sListSize == lines.size() && now - sFirstAtMs < 1000) {
            return sFirstVal;
        }
        try {
            if (M_FIRST_SUNG == null) return 0;
            int v = ((Number) M_FIRST_SUNG.invoke(null, lines)).intValue();
            sList = lines;
            sListSize = lines.size();
            sFirstVal = v;
            sFirstAtMs = now;
            return v;
        } catch (Throwable t) {
            return 0;
        }
    }

    public static int inkColorCached(Object view) {
        long now = System.currentTimeMillis();
        if (sInkInit && now - sInkAtMs < 3000) {
            return sInkVal;
        }
        try {
            if (M_RESOLVE_INK == null) return -1;
            int c = ((Number) M_RESOLVE_INK.invoke(null, view)).intValue();
            sInkVal = c;
            sInkAtMs = now;
            sInkInit = true;
            return c;
        } catch (Throwable t) {
            return -1;
        }
    }
}
