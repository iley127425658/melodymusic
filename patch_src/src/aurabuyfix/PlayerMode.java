package aurabuyfix;

import android.os.SystemClock;
import android.view.View;
import java.lang.ref.WeakReference;

public final class PlayerMode {
    private static volatile boolean sLyrics = false;
    private static volatile boolean sQueue = false;
    private static volatile long sUpdatedMs = 0L;
    private static volatile WeakReference<View> sVizView = null;
    private static volatile WeakReference<Object> sVm = null;

    private PlayerMode() {}

    public static void update(boolean lyricsOpen, boolean queueOpen, Object vm) {
        boolean wasCover = isCover();
        sLyrics = lyricsOpen;
        sQueue = queueOpen;
        sUpdatedMs = SystemClock.uptimeMillis();
        if (vm != null) {
            sVm = new WeakReference<Object>(vm);
        }
        boolean nowCover = !lyricsOpen && !queueOpen;
        if (nowCover && !wasCover) {
            WeakReference<View> ref = sVizView;
            if (ref != null) {
                final View v = ref.get();
                if (v != null) {
                    try { v.postInvalidate(); } catch (Throwable ignored) {}
                }
            }
        }
        try { ModelIdleGuard.ensureStarted(); } catch (Throwable ignored) {}
        try { MemGuard.ensureInit(); } catch (Throwable ignored) {}
    }

    public static boolean isCover() {
        return !sLyrics && !sQueue;
    }

    public static void attachVizView(View v) {
        if (v != null) sVizView = new WeakReference<View>(v);
    }

    public static Object vm() {
        WeakReference<Object> r = sVm;
        return r != null ? r.get() : null;
    }
}
