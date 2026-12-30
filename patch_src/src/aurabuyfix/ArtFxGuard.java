package aurabuyfix;
/* loaded from: D:\melody_final_work\b6_work\hbrfx_w\h.dex */
public final class ArtFxGuard {
    private static Object sLastRoute;
    private static Object sLastSession;

    private ArtFxGuard() {
    }

    public static boolean onPlaylistEntry(Object obj, Object obj2) {
        if (obj != null) {
            try {
                if (obj == sLastRoute && obj2 == sLastSession) {
                    return false;
                }
            } catch (Throwable th) {
                return false;
            }
        }
        sLastRoute = obj;
        sLastSession = obj2;
        return true;
    }
}
