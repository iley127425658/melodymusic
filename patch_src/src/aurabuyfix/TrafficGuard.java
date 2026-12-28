package aurabuyfix;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;

/**
 * Traffic guard for background artwork pre-warming and bulk background jobs.
 * Blocks bulk cover pre-warming on metered (mobile data / metered Wi-Fi) networks and
 * rate-limits bursts on Wi-Fi so scrolling long lists does not trigger repeated preloads.
 */
public final class TrafficGuard {
    private TrafficGuard() {}

    private static volatile long sLastArtWarmMs = 0L;

    public static boolean isUnmeteredNetwork() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            if (!(app instanceof Context)) return false;
            Object cmObj = ((Context) app).getSystemService(Context.CONNECTIVITY_SERVICE);
            if (!(cmObj instanceof ConnectivityManager)) return false;
            ConnectivityManager cm = (ConnectivityManager) cmObj;
            Network nw = cm.getActiveNetwork();
            if (nw == null) return false;
            NetworkCapabilities nc = cm.getNetworkCapabilities(nw);
            if (nc == null) return false;
            return nc.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static boolean allowArtWarm() {
        try {
            long now = System.currentTimeMillis();
            synchronized (TrafficGuard.class) {
                if (now - sLastArtWarmMs < 2000L) return false;
            }
            if (!isUnmeteredNetwork()) return false;
            synchronized (TrafficGuard.class) {
                sLastArtWarmMs = now;
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }
}
