package aurabuyfix;

import android.content.Context;
import android.util.Log;

import java.lang.reflect.Method;

/**
 * Dumps the in-memory AuraPlaybackDiag event ring (SMARTSEARCH / SMARTRES / PREFLIGHT / ranked top / ...)
 * into filesDir/last_playback_stall.txt when smart source swap finishes without a replacement.
 * The user can then fetch it in-app via Settings -> Advanced -> Diagnostics -> "copy playback stall diagnostics".
 */
public final class SmartDiag {
    private SmartDiag() {}

    public static void dump(Object svc) {
        try {
            if (svc == null) return;
            Context ctx = null;
            try {
                Object c = svc.getClass().getMethod("getApplicationContext").invoke(svc);
                if (c instanceof Context) ctx = (Context) c;
            } catch (Throwable ignored) {}
            if (ctx == null) {
                try {
                    Object app = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
                    if (app instanceof Context) ctx = (Context) app;
                } catch (Throwable ignored) {}
            }
            if (ctx == null) return;
            Class<?> c95 = Class.forName("s95", true, SmartDiag.class.getClassLoader());
            Method mA = c95.getMethod("a", Context.class, String.class, String.class);
            mA.invoke(null, ctx, "smart-switch-failed", "auto-dump V4.3.18");
            Log.i("AuraPlaybackDiag", "SmartDiag dumped to last_playback_stall.txt");
            final Context fctx = ctx;
            try {
                Thread th = new Thread(new Runnable() {
                    public void run() {
                        try {
                            Thread.sleep(2500L);
                            java.io.File in = new java.io.File(fctx.getFilesDir(), "last_playback_stall.txt");
                            java.io.File extDir = fctx.getExternalFilesDir("diagnostics");
                            if (extDir != null && in.exists()) {
                                if (!extDir.exists()) extDir.mkdirs();
                                java.io.File out = new java.io.File(extDir, "last_playback_stall.txt");
                                java.io.FileInputStream fis = new java.io.FileInputStream(in);
                                java.io.FileOutputStream fos = new java.io.FileOutputStream(out);
                                byte[] buf = new byte[8192];
                                int n;
                                while ((n = fis.read(buf)) > 0) fos.write(buf, 0, n);
                                fis.close(); fos.close();
                                Log.i("AuraPlaybackDiag", "SmartDiag external copy ok " + out.getAbsolutePath());
                            }
                        } catch (Throwable t2) {
                            try { Log.w("AuraPlaybackDiag", "SmartDiag external copy err", t2); } catch (Throwable ignored) {}
                        }
                    }
                });
                th.setDaemon(true);
                th.start();
            } catch (Throwable ignored) {}
        } catch (Throwable t) {
            try { Log.w("AuraPlaybackDiag", "SmartDiag dump err", t); } catch (Throwable ignored) {}
        }
    }
}
