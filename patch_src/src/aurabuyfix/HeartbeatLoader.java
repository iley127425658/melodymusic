package aurabuyfix;

import android.content.Context;
import android.view.View;

/**
 * Heartbeat loading placeholder: renders HeartbeatSkeletonView sized to match
 * the loaded 30-song list (30 * 62dp + 8dp = 1868dp).
 */
public final class HeartbeatLoader {
    private static final int GROUP_KEY = 0x5a6b7c11;
    private static volatile java.lang.reflect.Method sToArgb;

    private HeartbeatLoader() {
    }

    public static void render(final Object composer) {
        if (composer == null) {
            return;
        }
        try {
            CRef.group(composer, GROUP_KEY, new CRef.Body() {
                @Override
                public void run() throws Throwable {
                    Object fillMaxW = CRef.fillMaxW(1.0f);
                    final int tint = themeTint(composer);
                    CRef.androidView(CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) {
                            Context ctx = obj instanceof Context ? (Context) obj : null;
                            if (ctx == null) {
                                return new View(null);
                            }
                            return new HeartbeatSkeletonView(ctx, tint);
                        }
                    }), fillMaxW, CRef.f1(new CRef.Cb1() {
                        @Override
                        public Object run(Object obj) {
                            return null;
                        }
                    }), composer, 0);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static int themeTint(Object composer) {
        try {
            Class<?> so5 = Class.forName("so5");
            Class<?> yz0 = Class.forName("yz0");
            Object local = composer.getClass().getMethod("k", so5)
                    .invoke(composer, yz0.getField("a").get(null));
            if (local != null) {
                Object uLong = local.getClass().getMethod("y").invoke(local);
                long colorLong = ((Long) uLong).longValue();
                if (sToArgb == null) {
                    sToArgb = Class.forName("v45").getMethod("a0", long.class);
                }
                return ((Integer) sToArgb.invoke(null, colorLong)).intValue();
            }
        } catch (Throwable ignored) {
        }
        return -14670804;
    }
}
