package aurabuyfix;

/**
 * Decides whether an ArtFx entrance burst should (re)start for the playlist screen (tk3.f).
 *
 * Recompositions of the same screen pass the exact same xi4 (route) and xw0 (session) instances,
 * whereas entering/switching playlists creates or supplies different instances. Only when the
 * identity changes do we allow clearing row-animation records and starting a fresh stagger burst.
 */
public final class ArtFxGuard {
    private static Object sLastRoute;
    private static Object sLastSession;

    private ArtFxGuard() {
    }

    public static boolean onPlaylistEntry(Object route, Object session) {
        try {
            if (route != null && route == sLastRoute && session == sLastSession) {
                return false;
            }
            sLastRoute = route;
            sLastSession = session;
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
