package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public final class SettingsCleanPatch {
    private static final Set<String> HIDE_IDS = new HashSet<>(Arrays.asList(
        "seamless_animation_enabled", "seamless_dim_fix", "ab_hub_dim", "seamlessAnimationEnabled"
    ));
    private static Method mApplyOrig, mIndexOrig, mToFn3;
    private static boolean inited = false;

    private SettingsCleanPatch() {}

    private static void init() {
        if (inited) return;
        inited = true;
        try {
            Class<?> sd = Class.forName("aurabuyfix.SettingsDedup");
            mApplyOrig = sd.getDeclaredMethod("applyOrig", Object.class); mApplyOrig.setAccessible(true);
            mIndexOrig = sd.getDeclaredMethod("applyIndexOrig", Object.class); mIndexOrig.setAccessible(true);
        } catch (Throwable ignored) {}
        try {
            mToFn3 = Class.forName("xx0").getMethod("q", List.class);
            mToFn3.setAccessible(true);
        } catch (Throwable ignored) {}
    }

    public static Object apply(Object obj) {
        init();
        Object res = null;
        try { if (mApplyOrig != null) res = mApplyOrig.invoke(null, obj); } catch (Throwable ignored) {}
        return filterResult(res);
    }

    public static Object applyIndex(Object obj) {
        init();
        Object res = null;
        try { if (mIndexOrig != null) res = mIndexOrig.invoke(null, obj); } catch (Throwable ignored) {}
        return filterResult(res);
    }

    private static Object filterResult(Object res) {
        try {
            if (!(res instanceof List)) return res;
            List<?> src = (List<?>) res;
            List<Object> filtered = new ArrayList<>();
            boolean removed = false;
            for (Object item : src) {
                if (item == null || shouldHide(item)) { if (item != null) removed = true; continue; }
                filtered.add(item);
            }
            if (!removed) return res;
            if (mToFn3 != null) {
                Object rebuilt = mToFn3.invoke(null, new ArrayList<>(filtered));
                if (rebuilt != null) return rebuilt;
            }
            return res;
        } catch (Throwable ignored) { return res; }
    }

    private static boolean shouldHide(Object item) {
        try {
            String id = null, title = null;
            for (Field f : item.getClass().getFields()) {
                if (f.getType() != String.class) continue;
                Object v = f.get(item);
                String s = v instanceof String ? (String) v : "";
                if (f.getName().equals("a")) id = s;
                if (f.getName().equals("c")) title = s;
            }
            if (id != null && HIDE_IDS.contains(id)) return true;
            if (title != null) {
                String t = title.trim();
                if (t.equals("一镜展开") || t.equals("一镜压暗平滑过渡") || t.equals("一镜压暗平滑")) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }
}
