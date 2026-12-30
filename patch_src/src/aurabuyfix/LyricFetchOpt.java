package aurabuyfix;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class LyricFetchOpt {
    private static Method mARaw;
    private static Field fBodyA;
    private static Field fCodeB;
    private static boolean inited = false;
    private static Object sNegResult;
    private static boolean sNegInit = false;

    private LyricFetchOpt() {}

    private static void init(Object ci7Obj) {
        if (inited && mARaw != null) return;
        try {
            mARaw = ci7Obj.getClass().getDeclaredMethod("aRaw", String.class);
            mARaw.setAccessible(true);
            inited = true;
        } catch (Throwable ignored) {}
        try {
            Class<?> is2 = Class.forName("is2");
            fBodyA = is2.getField("a");
            try { fCodeB = is2.getField("b"); } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    private static Object negResult() {
        if (!sNegInit) {
            sNegInit = true;
            try { sNegResult = Class.forName("ei7").getField("c").get(null); } catch (Throwable ignored) {}
            if (sNegResult == null) {
                try { sNegResult = Class.forName("is2").getConstructor(String.class, int.class).newInstance("", 0); } catch (Throwable ignored) {}
            }
        }
        return sNegResult;
    }

    public static Object fetch(Object ci7Obj, String url) {
        init(ci7Obj);
        if (ci7Obj == null || url == null) return callRaw(ci7Obj, url);
        boolean memHit = false;
        try { memHit = LyricHttpCache.get(url) != null; } catch (Throwable ignored) {}
        if (!memHit && LyricDiskCache.isNeg(url)) {
            Object neg = negResult();
            if (neg != null) return neg;
        }
        Object res = callRaw(ci7Obj, url);
        if (fBodyA == null && res != null) {
            try { fBodyA = res.getClass().getField("a"); } catch (Throwable ignored) {}
        }
        try {
            String body = null;
            int code = 200;
            if (res != null && fBodyA != null) {
                Object o = fBodyA.get(res);
                body = o instanceof String ? (String) o : null;
                if (fCodeB == null) {
                    try { fCodeB = res.getClass().getField("b"); } catch (Throwable ignored) {}
                }
                if (fCodeB != null) code = fCodeB.getInt(res);
            }
            boolean ok = body != null && body.length() >= 24 && LyricDiskCache.isCacheable(body)
                    && (code == 0 || (code >= 200 && code < 400));
            if (ok) LyricDiskCache.clearNeg(url);
            else LyricDiskCache.markNeg(url);
        } catch (Throwable ignored) {}
        return res;
    }

    private static Object callRaw(Object ci7Obj, String url) {
        try { if (mARaw != null && ci7Obj != null) return mARaw.invoke(ci7Obj, url); } catch (Throwable ignored) {}
        try {
            if (ci7Obj != null) {
                Method m = ci7Obj.getClass().getDeclaredMethod("aRaw", String.class);
                m.setAccessible(true);
                return m.invoke(ci7Obj, url);
            }
        } catch (Throwable ignored) {}
        return negResult();
    }
}
