package aurabuyfix;

import android.graphics.Rect;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;

/** Gate that hides AuraViz while the lyrics page is visible, keeping it on cover progress bar only. */
public final class VizCoverOnlyGate {
    private static long sLastScanMs;
    private static boolean sLastHidden;

    private VizCoverOnlyGate() {}

    public static boolean shouldDraw(View viz) {
        try {
            if (viz == null) return false;
            try {
                if (LyricsPageGuard.shouldHide(viz)) return false;
            } catch (Throwable ignored) {}

            long now = SystemClock.uptimeMillis();
            long since = now - sLastScanMs;
            if (since >= 0L && since < 120L) {
                return !sLastHidden;
            }
            sLastScanMs = now;
            View root = viz.getRootView();
            if (root == null) root = viz;
            boolean found = findLyricCanvas(root, new int[]{0});
            sLastHidden = found;
            return !found;
        } catch (Throwable t) {
            return true;
        }
    }

    private static boolean findLyricCanvas(View v, int[] budget) {
        if (v == null || budget[0] > 6000) return false;
        budget[0]++;
        try {
            if (v != null && !v.getClass().getName().equals("hi5")) {
                // skip self name check helper
            }
        } catch (Throwable ignored) {}
        try {
            if ("hi5".equals(v.getClass().getName())
                    && v.getVisibility() == View.VISIBLE
                    && v.isShown()
                    && v.getAlpha() > 0.03f
                    && v.isAttachedToWindow()) {
                Rect r = new Rect();
                if (v.getGlobalVisibleRect(r) && r.height() >= 400) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            try {
                int n = g.getChildCount();
                for (int i = 0; i < n && budget[0] <= 6000; i++) {
                    View ch = g.getChildAt(i);
                    if (ch != null && findLyricCanvas(ch, budget)) return true;
                }
            } catch (Throwable ignored) {}
        }
        return false;
    }
}
