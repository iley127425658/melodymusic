package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Guard against silent full-playlist resets.
 *
 * v50.Z3(tx0, force) replaces tx0's loaded xw0 with a brand-new empty xw0 and reloads page 1,
 * wiping scroll position and list order. Automatic callers (notably tk3.f's jr-case-6 LaunchedEffect
 * with force=true) can trigger this even though the playlist has already loaded and the user never left.
 *
 * Rule:
 * - Local "like_local" pseudo-playlists: never reload via Z3.
 * - xw0 song list empty (initial load / failed-load retry): always allow.
 * - xw0 song list non-empty (already loaded): allow only explicit user refresh callbacks
 *   (s71 = list pull-to-refresh coroutine, hw0 = refresh button callback, u50 = cloud upload completion).
 *   Block all automatic LaunchedEffect / background callers.
 */
public final class PlaylistLoadGuard {
    private static volatile Method sTx0A;
    private static volatile Method sXw0J;

    private PlaylistLoadGuard() {
    }

    public static boolean allowZ3(Object tx0Obj) {
        try {
            if (tx0Obj == null) {
                return true;
            }
            Method ma = sTx0A;
            if (ma == null) {
                ma = tx0Obj.getClass().getMethod("a");
                sTx0A = ma;
            }
            Object xw0 = ma.invoke(tx0Obj);
            if (xw0 == null) {
                return true;
            }

            // Never reset our local pseudo-playlist ("喜欢") through network Z3.
            if (isLocalLike(xw0)) {
                return false;
            }

            Method mj = sXw0J;
            if (mj == null) {
                mj = xw0.getClass().getMethod("j");
                sXw0J = mj;
            }
            Object songs = mj.invoke(xw0);
            if (!(songs instanceof List) || ((List<?>) songs).isEmpty()) {
                // Never loaded or genuinely empty: allow normal loading and retry.
                return true;
            }

            // Already loaded and non-empty: only allow explicit user refresh paths.
            return isExplicitUserRefresh();
        } catch (Throwable t) {
            // Fail open on reflection failure so playlists never get stuck.
            return true;
        }
    }

    private static boolean isLocalLike(Object xw0) {
        try {
            Field fa = xw0.getClass().getField("a");
            Object ww0 = fa.get(xw0);
            if (ww0 == null) {
                return false;
            }
            Field fg = ww0.getClass().getField("g");
            Object plat = fg.get(ww0);
            return "like_local".equals(plat);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean isExplicitUserRefresh() {
        try {
            StackTraceElement[] st = Thread.currentThread().getStackTrace();
            int max = Math.min(st.length, 40);
            for (int i = 0; i < max; i++) {
                String cn = st[i].getClassName();
                if ("s71".equals(cn) || "hw0".equals(cn) || "u50".equals(cn)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }
}
