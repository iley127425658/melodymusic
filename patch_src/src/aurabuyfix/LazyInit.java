package aurabuyfix;

import android.app.Application;
import android.os.Handler;
import android.os.Looper;
import android.view.Choreographer;

public final class LazyInit {
    private static boolean sDone = false;
    private LazyInit() {}

    public static void schedule(final Application app) {
        if (app == null || sDone) return;
        sDone = true;
        try {
            Choreographer.getInstance().postFrameCallback(new Choreographer.FrameCallback() {
                @Override public void doFrame(long frameTimeNanos) {
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        @Override public void run() {
                            try { MemGuard.ensureInit(); } catch (Throwable ignored) {}
                            try { LyricDiskCache.enforceLimitsAsync(); } catch (Throwable ignored) {}
                        }
                    }, 1200L);
                }
            });
        } catch (Throwable ignored) {}
    }
}
