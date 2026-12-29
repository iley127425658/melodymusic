package aurabuyfix;

public final class AmbientBlockHelper {
    private static volatile boolean sBlocked = false;
    private static volatile long sLastFailMs = 0L;

    private AmbientBlockHelper() {}

    public static void onChannelInitFailed() {
        sBlocked = true;
        sLastFailMs = System.currentTimeMillis();
        try { Thread.sleep(2000L); } catch (Throwable ignored) {}
    }

    public static void onChannelInitOk() {
        sBlocked = false;
    }

    public static boolean isBlocked() {
        return sBlocked;
    }

    public static long lastFailMs() {
        return sLastFailMs;
    }
}
