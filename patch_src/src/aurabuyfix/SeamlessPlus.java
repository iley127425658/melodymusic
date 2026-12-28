package aurabuyfix;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * Helper for the built-in "一镜展开" (seamless card-to-page) transition.
 *
 * Two smali hooks call into here (both in non-protected smali files):
 *  1. sw.b(String route): decides whether a pushed route may create the seamless
 *     transition state (x56). Original logic only allowed route == "settings" or
 *     (!l && !m). Downstream code still requires a valid captured card anchor rect
 *     and falls back to classic transition when no anchor exists, so widening the
 *     route eligibility here is safe for non-card navigations.
 *  2. vx.d(...) page host: computes the seamless render-scope flag passed to ne6.c.
 *     Original logic covered only "collection", "settings", "*_settings" and the
 *     32 routes in ne6.i. We extend it to the same route family as allowPush so the
 *     push-time and render-time scopes stay consistent.
 */
public final class SeamlessPlus {
    private SeamlessPlus() {}

    // Mirrors ne6.i (already whitelisted for the seamless render pipeline) so
    // cards on these pages can also originate a seamless expansion when an
    // anchor snapshot was captured.
    private static final Set<String> EXTRA_ROUTES = new HashSet<String>(Arrays.asList(
            "collection",
            "appearance_seamless",
            "seamless_animation",
            "seamless_animation_enabled",
            "theme",
            "navigation_material",
            "alive_material",
            "login",
            "qq_login",
            "kugou_login",
            "floating_lyrics",
            "island_lyrics",
            "floating_lyrics_material",
            "cutout_ring",
            "rear_screen",
            "llm_translation",
            "audio_effects",
            "effect_library",
            "effect_custom",
            "effect_online",
            "blocked_songs",
            "downloads",
            "aura_sing",
            "aura_sing_downloads",
            "aura_sing_cache",
            "spatial_cover_downloads",
            "spatial_cover_cache",
            "home_order",
            "switch_user",
            "qq_switch_user",
            "performance_monitor",
            "diagnostics",
            "crash_logs",
            "software_update",
            "update_log",
            "donate",
            "about"
    ));

    private static String baseRoute(String route) {
        if (route == null) return "";
        int idx = route.indexOf(':');
        return idx >= 0 ? route.substring(0, idx) : route;
    }

    private static boolean isExpandedFeatureRoute(String route) {
        String base = baseRoute(route);
        if (base.length() == 0) return false;
        if (EXTRA_ROUTES.contains(base)) return true;
        if (base.startsWith("settings")) return true;
        if (base.endsWith("_settings") || base.indexOf("_settings:") >= 0) return true;
        if (base.indexOf("setting") >= 0) return true;
        if (base.startsWith("appearance")) return true;
        if (base.startsWith("seamless")) return true;
        if (base.startsWith("collection")) return true;
        return false;
    }

    /** Hooked in sw.b replacing the original inline Z decision for p0. */
    public static boolean allowPush(String route, boolean enabled, boolean l, boolean m) {
        try {
            if (!enabled) return false;
            if ("settings".equals(route)) return true;
            if (!l && !m) return true;
            return isExpandedFeatureRoute(route);
        } catch (Throwable t) {
            // Never break navigation on unexpected errors; fall back to original rule.
            try {
                return enabled && ("settings".equals(route) || (!l && !m));
            } catch (Throwable ignored) {
                return false;
            }
        }
    }

    /** Hooked in vx.d before scope flag is forwarded to ne6.c. */
    public static boolean expandScope(String route, boolean orig) {
        try {
            if (orig) return true;
            return isExpandedFeatureRoute(route);
        } catch (Throwable t) {
            return orig;
        }
    }
}
