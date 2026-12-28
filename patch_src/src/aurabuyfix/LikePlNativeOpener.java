package aurabuyfix;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Opens the local "喜欢" playlist (LikePl) through the app's native Compose
 * playlist detail screen (route "collection:<sessionId>") instead of the custom
 * native LikePlView overlay, so header, buttons, song rows, menus and animations
 * are 100% identical to every other playlist while keeping the local songs.
 *
 * Falls back to the original aura_like_pl page on any failure or empty state.
 */
public final class LikePlNativeOpener {
    private static final String TAG = "AuraLikePlNative";
    private static final long FAKE_LOCAL_ID = 778899001L;
    private static final long DEBOUNCE_MS = 700L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile long sLastOpenAt = 0L;

    private LikePlNativeOpener() {
    }

    public static void open() {
        long now = SystemClock.uptimeMillis();
        if (now - sLastOpenAt < DEBOUNCE_MS) {
            return;
        }
        sLastOpenAt = now;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    openNativeNow();
                } catch (Throwable th) {
                    Log.w(TAG, "openNativeNow failed, fallback to aura_like_pl", th);
                    fallback();
                }
            }
        });
    }

    private static void openNativeNow() throws Throwable {
        Class<?> likePlCls = Class.forName("aurabuyfix.LikePl");
        Object v50 = readStaticField(likePlCls, "sV50");
        Object nav = readStaticField(likePlCls, "sNavObj");
        List<?> songs = (List<?>) likePlCls.getMethod("listSongs").invoke(null);

        if (v50 == null || nav == null || songs == null || songs.isEmpty()) {
            Log.i(TAG, "missing v50/nav or empty songs (" + (songs == null ? -1 : songs.size()) + "), fallback");
            fallback();
            return;
        }

        // Cover URL: reuse first non-empty song artwork, same as card cover.
        String cover = "";
        try {
            Method artM = Class.forName("aurabuyfix.FavLib").getMethod("artworkOf", Object.class);
            for (Object s : songs) {
                Object u = artM.invoke(null, s);
                if (u instanceof String && !((String) u).isEmpty()) {
                    cover = (String) u;
                    break;
                }
            }
        } catch (Throwable ignored) {
        }

        // 1. ww0(long id, String title, int count, String cover, int type, long f, String platform, String extra)
        Class<?> ww0Cls = Class.forName("ww0");
        Constructor<?> ww0Ctor = ww0Cls.getConstructor(long.class, String.class, int.class,
                String.class, int.class, long.class, String.class, String.class);
        Object ww0 = ww0Ctor.newInstance(FAKE_LOCAL_ID, "喜欢", songs.size(), cover, 0, 0L, "like_local", "");

        // 2. xw0 state pre-filled with local songs, network load & paging flags disabled.
        Class<?> xw0Cls = Class.forName("xw0");
        Object xw0 = xw0Cls.getConstructor(ww0Cls, String.class, String.class)
                .newInstance(ww0, "playlist", "");

        // d state (j() list) <- songs
        xw0Cls.getMethod("q", List.class).invoke(xw0, songs);
        // j field state (a() displayed list) <- songs
        setMutableStateField(xw0Cls, "j", xw0, songs);
        // h count state <- songs.size()
        xw0Cls.getMethod("r", int.class).invoke(xw0, songs.size());
        // m(boolean) sets g state (e()) -> false disables J2 initial network fetch
        xw0Cls.getMethod("m", boolean.class).invoke(xw0, false);
        // m field state (hasMore for M2 pagination) -> false
        setMutableStateField(xw0Cls, "m", xw0, Boolean.FALSE);
        // mark not loading (f() -> e field)
        setMutableStateField(xw0Cls, "e", xw0, Boolean.FALSE);

        // 3. xi4(key, title, subtitle, songs, cover)
        Class<?> xi4Cls = Class.forName("xi4");
        Object xi4 = xi4Cls.getConstructor(String.class, String.class, String.class, List.class, String.class)
                .newInstance("cloud:" + FAKE_LOCAL_ID, "喜欢", "", songs, cover);

        // 4. Open via native v50.M3 (auraOrig_M3: sets current xi4, current xw0, h2 session id, etc.)
        Method m3 = v50.getClass().getMethod("M3", xi4Cls, xw0Cls);
        m3.invoke(v50, xi4, xw0);

        // 5. Read session id from v50.h2 (z45.h()) and navigate exactly like ko card onClick:
        //    nav.b("collection:" + sessionId) via nc2 interface method.
        Field fh2 = v50.getClass().getField("h2");
        Object h2 = fh2.get(v50);
        long sessionId = ((Number) h2.getClass().getMethod("h").invoke(h2)).longValue();
        String route = "collection:" + sessionId;
        Class<?> nc2Cls = Class.forName("nc2");
        Method navB = nc2Cls.getMethod("b", Object.class);
        navB.invoke(nav, route);
        Log.i(TAG, "opened local 喜欢 via native detail route=" + route + " count=" + songs.size());
    }

    private static void setMutableStateField(Class<?> cls, String fieldName, Object target, Object value) throws Exception {
        Field f = cls.getField(fieldName);
        Object state = f.get(target);
        Method sm = state.getClass().getMethod("setValue", Object.class);
        sm.invoke(state, value);
    }

    private static Object readStaticField(Class<?> cls, String name) throws Exception {
        Field f = cls.getDeclaredField(name);
        f.setAccessible(true);
        return f.get(null);
    }

    private static void fallback() {
        try {
            Class<?> likePlCls = Class.forName("aurabuyfix.LikePl");
            Object nav = readStaticField(likePlCls, "sNavObj");
            String route = "aura_like_pl";
            if (nav != null) {
                Class.forName("nc2").getMethod("b", Object.class).invoke(nav, route);
            } else {
                Class.forName("aurabuyfix.FavNav").getMethod("openRoute", String.class).invoke(null, route);
            }
        } catch (Throwable th) {
            Log.e(TAG, "fallback failed", th);
        }
    }
}
