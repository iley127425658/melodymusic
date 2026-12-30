package aurabuyfix;

import android.content.Context;
import android.view.View;
import aurabuyfix.CRef;
import java.lang.reflect.Method;
/* loaded from: D:\melody_final_work\b6_work\hb_anim_w\hb.dex */
public final class HeartbeatLoader {
    private static final int GROUP_KEY = 1516993553;
    private static volatile Method sToArgb;

    private HeartbeatLoader() {
    }

    public static void render(final Object obj) {
        if (obj == null) {
            return;
        }
        try {
            CRef.group(obj, (int) GROUP_KEY, new CRef.Body() { // from class: aurabuyfix.HeartbeatLoader.1
                public void run() throws Throwable {
                    Object fillMaxW = CRef.fillMaxW(1.0f);
                    final int themeTint = HeartbeatLoader.themeTint(obj);
                    CRef.androidView(CRef.f1(new CRef.Cb1() { // from class: aurabuyfix.HeartbeatLoader.1.1
                        public Object run(Object obj2) {
                            Context context = obj2 instanceof Context ? (Context) obj2 : null;
                            if (context == null) {
                                return new View(null);
                            }
                            return new HeartbeatSkeletonView(context, themeTint);
                        }
                    }), fillMaxW, CRef.f1(new CRef.Cb1() { // from class: aurabuyfix.HeartbeatLoader.1.2
                        public Object run(Object obj2) {
                            return null;
                        }
                    }), obj, 0);
                }
            });
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int themeTint(Object obj) {
        try {
            Object invoke = obj.getClass().getMethod("k", Class.forName("so5")).invoke(obj, Class.forName("yz0").getField("a").get(null));
            if (invoke != null) {
                long longValue = ((Long) invoke.getClass().getMethod("y", new Class[0]).invoke(invoke, new Object[0])).longValue();
                if (sToArgb == null) {
                    sToArgb = Class.forName("v45").getMethod("a0", Long.TYPE);
                }
                return ((Integer) sToArgb.invoke(null, Long.valueOf(longValue))).intValue();
            }
            return -14670804;
        } catch (Throwable th) {
            return -14670804;
        }
    }
}
