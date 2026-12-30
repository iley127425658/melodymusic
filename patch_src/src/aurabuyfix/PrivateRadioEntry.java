package aurabuyfix;

import android.content.Context;
import android.view.View;

/** CRef bridge placing PrivateRadioCardView inside Heartbeat pages' WheelLazyColumn first item. */
public final class PrivateRadioEntry {
    private static final int GROUP_KEY = 0x5b7a1001;

    private PrivateRadioEntry() {}

    public static void render(final Object composer, final boolean dark) {
        if (composer == null) return;
        try {
            CRef.group(composer, GROUP_KEY, new CRef.Body() {
                @Override
                public void run() {
                    try {
                        Object fillMaxW = CRef.fillMaxW(1.0f);
                        Object factory = CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object ctxObj) {
                                Context ctx = ctxObj instanceof Context ? (Context) ctxObj : null;
                                if (ctx == null) return new View(null);
                                PrivateRadioCardView v = new PrivateRadioCardView(ctx, dark);
                                PrivateRadioController.attach(v);
                                return v;
                            }
                        });
                        Object update = CRef.f1(new CRef.Cb1() {
                            @Override
                            public Object run(Object viewObj) {
                                if (viewObj instanceof PrivateRadioCardView) {
                                    PrivateRadioController.attach((PrivateRadioCardView) viewObj);
                                }
                                return unitSafe();
                            }
                        });
                        CRef.androidView(factory, fillMaxW, update, composer, 0);
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }


    public static Object renderForItem(Object composer, boolean dark) {
        try { render(composer, dark); } catch (Throwable ignored) {}
        try { return CRef.unit(); } catch (Throwable ignored) { return null; }
    }

    private static Object unitSafe() {
        try { return CRef.unit(); } catch (Throwable ignored) { return null; }
    }
}
