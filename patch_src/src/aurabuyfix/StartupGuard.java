package aurabuyfix;

import android.content.Context;
import android.os.Build;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/**
 * Lightweight startup crash logger + hook error recorder.
 * Writes stack traces into the app's external files dir (no storage permission required)
 * and internal files dir so post-mortem diagnosis does not depend on live ADB.
 */
public final class StartupGuard {
    private static final String TAG = "AuraStartupGuard";
    private static final String BUILD_TAG = "mod22_startup_fix1";
    private static Context sCtx = null;
    private static boolean sInstalled = false;
    private static final Set<String> sLoggedKeys = new HashSet<String>();
    private static final Object LOCK = new Object();

    private StartupGuard() {
    }

    public static void install(Object ctxObj) {
        try {
            synchronized (LOCK) {
                if (sInstalled) return;
                sInstalled = true;
            }
            if (ctxObj instanceof Context) {
                Context c = ((Context) ctxObj).getApplicationContext();
                sCtx = c != null ? c : (Context) ctxObj;
            }
            writeMarker("app_on_create_ok");
            final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                @Override
                public void uncaughtException(Thread t, Throwable e) {
                    try {
                        StringWriter sw = new StringWriter();
                        PrintWriter pw = new PrintWriter(sw);
                        pw.println("TAG=" + BUILD_TAG);
                        pw.println("TIME=" + timeStr() + " THREAD=" + (t != null ? t.getName() : "?"));
                        pw.println("MODEL=" + Build.MODEL + " SDK=" + Build.VERSION.SDK_INT);
                        if (e != null) e.printStackTrace(pw);
                        pw.flush();
                        writeText("aura_crash_last.txt", sw.toString(), false);
                    } catch (Throwable ignored) {
                    }
                    try {
                        if (prev != null) {
                            prev.uncaughtException(t, e);
                            return;
                        }
                    } catch (Throwable ignored) {
                    }
                    try {
                        android.os.Process.killProcess(android.os.Process.myPid());
                    } catch (Throwable ignored) {
                    }
                }
            });
            writeMarker("crash_handler_installed");
            try {
                GlassSafety.schedule(sCtx);
            } catch (Throwable ignored) {
            }
        } catch (Throwable t) {
            Log.w(TAG, "install failed: " + t);
        }
    }

    public static Context context() {
        return sCtx;
    }

    public static void writeMarker(String step) {
        try {
            String s = BUILD_TAG + " " + timeStr() + " step=" + step + "\n";
            writeText("aura_boot_step.txt", s, true);
        } catch (Throwable ignored) {
        }
    }

    public static void logHookError(Throwable t) {
        try {
            if (t == null) return;
            StackTraceElement[] st = t.getStackTrace();
            String top = (st != null && st.length > 0) ? String.valueOf(st[0]) : "";
            String key = t.getClass().getName() + "|" + String.valueOf(t.getMessage()) + "|" + top;
            synchronized (LOCK) {
                if (sLoggedKeys.contains(key)) return;
                if (sLoggedKeys.size() > 64) sLoggedKeys.clear();
                sLoggedKeys.add(key);
            }
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            pw.println("---- " + timeStr() + " " + BUILD_TAG + " ----");
            t.printStackTrace(pw);
            pw.flush();
            writeText("aura_hook_errors.txt", sw.toString(), true);
            Log.w(TAG, "hook err logged: " + key);
        } catch (Throwable ignored) {
        }
    }

    private static String timeStr() {
        try {
            return new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
        } catch (Throwable t) {
            return String.valueOf(System.currentTimeMillis());
        }
    }

    private static void writeText(String name, String content, boolean append) {
        Context ctx = sCtx;
        if (ctx != null) {
            try {
                File dir = ctx.getExternalFilesDir(null);
                if (dir != null) writeFile(new File(dir, name), content, append);
            } catch (Throwable ignored) {
            }
            try {
                File dir = ctx.getFilesDir();
                if (dir != null) writeFile(new File(dir, name), content, append);
            } catch (Throwable ignored) {
            }
        }
    }

    private static void writeFile(File f, String content, boolean append) throws Throwable {
        if (append && f.length() > 262144L) {
            // Rotate oversized append log once to keep footprint bounded
            try {
                f.renameTo(new File(f.getParentFile(), f.getName() + ".bak"));
            } catch (Throwable ignored) {
            }
        }
        FileOutputStream fos = new FileOutputStream(f, append);
        try {
            fos.write(content.getBytes("UTF-8"));
            fos.flush();
            try {
                fos.getFD().sync();
            } catch (Throwable ignored) {
            }
        } finally {
            fos.close();
        }
    }
}
