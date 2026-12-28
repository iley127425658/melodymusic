package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;

/**
 * Unifies main music source (cloudSource, switched by My page top source selector via v50.A4)
 * and cloud search source (cloudSearchSource, switched in Settings via the qr0(13) -> wo(2) lambda).
 * Uses native lambda classes for oh-copy + S5 persistence so state flows and SharedPreferences stay consistent.
 * One-way hooks (A4 -> S5 only, never back into A4) guarantee zero recursion.
 */
public final class SourceSync {
    private SourceSync() {}

    private static final List<String> SOURCES = Arrays.asList("netease", "qq", "kugou");

    private static boolean validSpecific(String key) {
        return "netease".equals(key) || "qq".equals(key) || "kugou".equals(key);
    }

    /** After v50.A4(String) has applied cloudSource via S5, align cloudSearchSource to same platform. */
    public static void onMainSource(Object v50, String key) {
        try {
            if (v50 == null || !validSpecific(key)) return;
            ClassLoader cl = v50.getClass().getClassLoader();
            Class<?> woCls = Class.forName("wo", true, cl);
            Object lam = woCls.getConstructor(int.class).newInstance(Integer.valueOf(2));
            Field kf = woCls.getField("k");
            Field jf = woCls.getField("j");
            kf.set(lam, SOURCES);
            jf.setInt(lam, SOURCES.indexOf(key));
            Class<?> nc2Cls = Class.forName("nc2", true, cl);
            Method s5 = v50.getClass().getMethod("S5", nc2Cls);
            s5.setAccessible(true);
            s5.invoke(v50, lam);
        } catch (Throwable ignored) {}
    }

    /** After user picks a specific source in Settings cloud_search_source row, align main cloudSource too. */
    public static void onSearchSource(Object v50, Object listObj, int index) {
        try {
            if (v50 == null || !(listObj instanceof List)) return;
            List<?> l = (List<?>) listObj;
            if (index < 0 || index >= l.size()) return;
            Object item = l.get(index);
            if (!(item instanceof String)) return;
            String key = (String) item;
            if (!validSpecific(key)) return;
            Method a4 = v50.getClass().getMethod("A4", String.class);
            a4.setAccessible(true);
            a4.invoke(v50, key);
        } catch (Throwable ignored) {}
    }
}
