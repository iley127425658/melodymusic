package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Conservative duplicate-entry filter for the settings item/search list.
 * Removes entries with identical item id or identical (route + title) pairs,
 * returning an instance of the same immutable/persistent list class (fn3).
 */
public final class SettingsDedup {
    private SettingsDedup() {}

    private static final Set<String> DROP_IDS = new HashSet<String>(java.util.Arrays.asList(
            "nav_vertical_offset",
            "back_maximum",
            "seamless_speed",
            "seamless_dim",
            "search_fullscreen_background_blur",
            "search_fullscreen_background_opacity",
            "search_fullscreen_background_darken"
    ));

    private static final Set<String> DROP_TITLES = new HashSet<String>(java.util.Arrays.asList(
            "\u5e95\u90e8\u5bfc\u822a\u680f\u5782\u76f4\u504f\u79fb",
            "\u9884\u6d4b\u6027\u8fd4\u56de\u52a8\u753b\u6700\u5927\u8fdb\u5ea6",
            "\u52a8\u753b\u901f\u7387",
            "\u80cc\u666f\u538b\u6697",
            "\u5168\u5c4f\u80cc\u666f\u6a21\u7cca",
            "\u5168\u5c4f\u80cc\u666f\u4e0d\u900f\u660e\u5ea6",
            "\u5168\u5c4f\u80cc\u666f\u538b\u6697"
    ));

    private static Object field(Object obj, String name) {
        try {
            if (obj == null) return null;
            Field f = obj.getClass().getField(name);
            f.setAccessible(true);
            return f.get(obj);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String strField(Object obj, String name) {
        Object v = field(obj, name);
        return v instanceof String ? (String) v : null;
    }

    public static Object apply(Object listObj) {
        try {
            if (!(listObj instanceof List)) return listObj;
            List<?> src = (List<?>) listObj;
            List<Object> kept = new ArrayList<Object>(src.size());
            Set<String> seenId = new HashSet<String>();
            Set<String> seenRouteTitle = new HashSet<String>();

            for (Object item : src) {
                if (item == null) continue;
                String id = strField(item, "a");
                String title = strField(item, "c");
                Object g = field(item, "g");
                String route = g != null ? strField(g, "a") : null;

                if ((id != null && DROP_IDS.contains(id)) || (title != null && DROP_TITLES.contains(title))) {
                    continue;
                }

                boolean dup = false;
                if (id != null && id.length() > 0) {
                    String k = "id:" + id;
                    if (seenId.contains(k)) dup = true;
                    else seenId.add(k);
                }
                if (!dup && route != null && route.length() > 0 && title != null && title.trim().length() > 0) {
                    String k = "rt:" + route + "\n" + title.trim();
                    if (seenRouteTitle.contains(k)) dup = true;
                    else seenRouteTitle.add(k);
                }
                if (!dup) kept.add(item);
            }

            if (kept.size() == src.size()) return listObj;
            Object out = listObj.getClass().getConstructor(int.class).newInstance(Integer.valueOf(kept.size()));
            Method addM = out.getClass().getMethod("add", Object.class);
            for (Object item : kept) {
                addM.invoke(out, item);
            }
            return out;
        } catch (Throwable ignored) {
            return listObj;
        }
    }
}
