package aurabuyfix;

import android.content.Context;

/** Entry hooked from MainActivity.onCreate: starts session tracking and smart auto-resume. */
public final class AutoResume {
    private AutoResume() {}

    public static void onMainCreate(Context ctx) {
        try {
            PlaySession.onColdStart(ctx);
        } catch (Throwable ignored) {}
    }
}
