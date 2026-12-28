package aurabuyfix;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

/**
 * Runtime guard for NativeGlassView (protected smali, untouched on disk).
 * A NativeGlassView records backdropSource.draw() into its child RenderNode `node`.
 * When backdropSource is an ancestor of the glass view itself, `node` is inside
 * backdropSource's subtree and embedding backdropSource's RenderNode into `node`
 * creates a RenderNode parent/child cycle (prepareTreeImpl infinite recursion).
 * Nulling backdropSource on such instances makes onDraw fall back to its clean
 * translucent tint + rim path and never record any RenderNode or software canvas.
 */
public final class GlassSafety {
    private static boolean sStarted = false;
    private static Field sBackdropField = null;
    private static boolean sFieldTried = false;

    private GlassSafety() {
    }

    public static void schedule(Context ctx) {
        try {
            if (sStarted) return;
            sStarted = true;
            final Handler h = new Handler(Looper.getMainLooper());
            h.postDelayed(new Runnable() {
                int round = 0;

                @Override
                public void run() {
                    try {
                        sanitizeAll();
                    } catch (Throwable ignored) {
                    }
                    round++;
                    // Keep cheap periodic checks for newly opened pages (report/buy/artist).
                    if (round < 12 || (round % 3 == 0)) {
                        h.postDelayed(this, round < 12 ? 1500L : 3000L);
                    }
                }
            }, 800L);
        } catch (Throwable ignored) {
        }
    }

    private static Field backdropField() {
        if (sFieldTried) return sBackdropField;
        sFieldTried = true;
        try {
            Class<?> cls = Class.forName("aurabuyfix.NativeGlassView");
            Field f = cls.getDeclaredField("backdropSource");
            f.setAccessible(true);
            sBackdropField = f;
        } catch (Throwable ignored) {
        }
        return sBackdropField;
    }

    private static void sanitizeAll() {
        Field f = backdropField();
        if (f == null) return;
        List<View> roots = new ArrayList<View>();
        // Collect decor views via ActivityThread.mActivities reflection.
        try {
            Class<?> atCls = Class.forName("android.app.ActivityThread");
            Object at = atCls.getMethod("currentActivityThread").invoke(null);
            Field fActs = atCls.getDeclaredField("mActivities");
            fActs.setAccessible(true);
            Object mapObj = fActs.get(at);
            if (mapObj instanceof android.util.ArrayMap) {
                android.util.ArrayMap<?, ?> map = (android.util.ArrayMap<?, ?>) mapObj;
                for (int i = 0; i < map.size(); i++) {
                    Object r = map.valueAt(i);
                    if (r == null) continue;
                    Field fa = r.getClass().getDeclaredField("activity");
                    fa.setAccessible(true);
                    Object actObj = fa.get(r);
                    if (actObj instanceof Activity) {
                        Activity act = (Activity) actObj;
                        if (!act.isFinishing() && act.getWindow() != null) {
                            View dv = act.getWindow().getDecorView();
                            if (dv != null) roots.add(dv);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        for (int i = 0; i < roots.size(); i++) {
            sanitizeTree(roots.get(i), f);
        }
    }

    private static void sanitizeTree(View root, Field f) {
        if (root == null) return;
        ViewGroup g = root instanceof ViewGroup ? (ViewGroup) root : null;
        // Visit root first, then children.
        if (isGlass(root)) {
            clearIfAncestorBackdrop(root, f);
        }
        if (g != null) {
            int n = g.getChildCount();
            for (int i = 0; i < n; i++) {
                View child = g.getChildAt(i);
                if (child != null) sanitizeTree(child, f);
            }
        }
    }

    private static boolean isGlass(View v) {
        try {
            return "aurabuyfix.NativeGlassView".equals(v.getClass().getName());
        } catch (Throwable t) {
            return false;
        }
    }

    private static void clearIfAncestorBackdrop(View glass, Field f) {
        try {
            View src = (View) f.get(glass);
            if (src == null) return;
            if (src == glass || isAncestor(src, glass)) {
                f.set(glass, null);
                try {
                    glass.invalidate();
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static boolean isAncestor(View candidate, View child) {
        ViewParent p = child.getParent();
        while (p != null) {
            if (p == candidate) return true;
            if (!(p instanceof ViewParent)) return false;
            p = p.getParent();
        }
        return false;
    }
}
