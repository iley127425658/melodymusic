# -*- coding: utf-8 -*-
from pathlib import Path

B9SRC = Path(r"D:\melody_final_work\b9_work\src\aurabuyfix")

shield_java = r"""package aurabuyfix;

import android.app.Activity;
import android.app.Application;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.ViewGroup;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public final class OobeCrashShield {
    private static final String TAG = "OobeCrashShield";
    private static volatile boolean sInstalled = false;
    private static volatile boolean sActive = false;
    private static volatile long sExpireAt = 0L;
    private static volatile Context sAppCtx = null;
    private static volatile Thread.UncaughtExceptionHandler sPrev = null;
    private static volatile Thread.UncaughtExceptionHandler sImpl = null;
    private static volatile boolean sLogStarted = false;
    private static volatile Process sLogProc = null;

    private static int sWinCount = 0;
    private static long sWinStart = 0L;
    private static int sHandledTotal = 0;

    private OobeCrashShield() {}

    public static void onEnter(Context ctx) {
        try {
            if (ctx != null) {
                Context app = ctx.getApplicationContext();
                sAppCtx = app != null ? app : ctx;
            } else if (sAppCtx == null) {
                sAppCtx = resolveAppContext();
            }
            sActive = true;
            sExpireAt = System.currentTimeMillis() + 120000L;
            installIfNeeded();
            startLogcatOnce();
        } catch (Throwable ignored) {}
    }

    public static void onExit() {
        sActive = false;
    }

    private static File dirFile(Context ctx, String name) {
        Context app = ctx != null ? ctx : sAppCtx;
        if (app != null) {
            try {
                File ext = app.getExternalFilesDir(null);
                if (ext != null) {
                    if (!ext.exists()) ext.mkdirs();
                    return new File(ext, name);
                }
            } catch (Throwable ignored) {}
            File f = app.getFilesDir();
            if (f != null) return new File(f, name);
        }
        return null;
    }

    private static File dirFileInternal(Context ctx, String name) {
        Context app = ctx != null ? ctx : sAppCtx;
        if (app != null) {
            File f = app.getFilesDir();
            if (f != null) return new File(f, name);
        }
        return null;
    }

    public static void trace(Context ctx, String msg, boolean withStack) {
        try {
            if (ctx != null) {
                Context app = ctx.getApplicationContext();
                Context useApp = app != null ? app : ctx;
                sAppCtx = useApp;
                writeTraceLine(dirFile(useApp, "oobe_trace.txt"), msg, withStack);
            }
            writeTraceLine(dirFileInternal(ctx, "oobe_trace.txt"), msg, withStack);
        } catch (Throwable ignored) {}
    }

    private static void writeTraceLine(File f, String msg, boolean withStack) {
        if (f == null) return;
        try {
            if (f.exists() && f.length() > 512L * 1024L) {
                f.delete();
            }
            String ts = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
            StringBuilder sb = new StringBuilder();
            sb.append(ts).append(" [").append(Thread.currentThread().getName()).append("] ").append(msg).append("\n");
            if (withStack) {
                StringWriter sw = new StringWriter();
                new Throwable("stack_snapshot").printStackTrace(new PrintWriter(sw));
                sb.append(sw.toString()).append("\n");
            }
            byte[] bytes = sb.toString().getBytes(Charset.forName("UTF-8"));
            FileOutputStream fos = new FileOutputStream(f, true);
            try {
                fos.write(bytes);
                fos.flush();
                try { fos.getFD().sync(); } catch (Throwable ignored) {}
            } finally {
                fos.close();
            }
        } catch (Throwable ignored) {}
    }

    private static synchronized void installIfNeeded() {
        try {
            if (sInstalled) return;
            sPrev = Thread.getDefaultUncaughtExceptionHandler();
            if (sImpl == null) sImpl = new HandlerImpl();
            Thread.setDefaultUncaughtExceptionHandler(sImpl);
            sInstalled = true;
            Log.i(TAG, "OOBE crash shield installed");
        } catch (Throwable t) {
            Log.w(TAG, "install failed", t);
        }
    }

    private static final class HandlerImpl implements Thread.UncaughtExceptionHandler {
        @Override public void uncaughtException(Thread t, Throwable e) {
            boolean inScope = false;
            try {
                inScope = sActive && System.currentTimeMillis() < sExpireAt;
            } catch (Throwable ignored) {}
            if (!inScope) {
                delegate(t, e);
                return;
            }
            try {
                handleGuarded(t, e);
            } catch (Throwable outer) {
                delegate(t, outer);
            }
        }
    }

    private static void handleGuarded(Thread t, Throwable e) {
        trace(null, "SHIELD caught uncaught on thread=" + (t != null ? t.getName() : "?") + " : " + e, true);
        try {
            writeCrashLog(e, "uncaught_on_" + (t != null ? t.getName() : "?"));
        } catch (Throwable ignored) {}
        Log.e(TAG, "Caught uncaught exception during OOBE", e);

        boolean isMain = t != null && "main".equals(t.getName());
        if (!isMain) {
            delegate(t, e);
            return;
        }

        long now = System.currentTimeMillis();
        if (now - sWinStart > 5000L) { sWinStart = now; sWinCount = 0; }
        sWinCount++;
        sHandledTotal++;
        if (sWinCount > 4 || sHandledTotal > 6) {
            delegate(t, e);
            return;
        }

        try {
            sActive = false;
            try {
                Class<?> kit = Class.forName("aurabuyfix.OobeKit");
                Field fs = kit.getDeclaredField("step");
                fs.setAccessible(true);
                fs.setInt(null, 0);
                Method mu = kit.getMethod("unmountOverlay", Context.class);
                mu.invoke(null, new Object[]{sAppCtx});
            } catch (Throwable ignored) {}

            Context app = sAppCtx != null ? sAppCtx : resolveAppContext();
            if (app != null) {
                try {
                    SharedPreferences sp = app.getSharedPreferences("oobe", Context.MODE_PRIVATE);
                    sp.edit().putBoolean("completed", true).apply();
                } catch (Throwable ignored) {}
            }

            try {
                Handler mh = new Handler(Looper.getMainLooper());
                mh.post(new Runnable() {
                    @Override public void run() {
                        try {
                            Activity act = topActivity();
                            if (act != null) {
                                Toast.makeText(act, "OOBE 异常已拦截（详情可复制 OOBE 诊断日志）", Toast.LENGTH_LONG).show();
                            }
                        } catch (Throwable ignored) {}
                    }
                });
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}

        while (true) {
            try {
                Looper.loop();
            } catch (Throwable e2) {
                try {
                    long n2 = System.currentTimeMillis();
                    if (n2 - sWinStart > 5000L) { sWinStart = n2; sWinCount = 0; }
                    sWinCount++;
                    sHandledTotal++;
                    writeCrashLog(e2, "main_loop_catch_" + sHandledTotal);
                    if (sWinCount > 4 || sHandledTotal > 6) {
                        delegate(Thread.currentThread(), e2);
                        return;
                    }
                } catch (Throwable outer) {
                    delegate(Thread.currentThread(), e2);
                    return;
                }
            }
        }
    }

    public static void recordOnly(Context ctx, Throwable t) {
        try {
            if (ctx != null) {
                Context app = ctx.getApplicationContext();
                sAppCtx = app != null ? app : ctx;
            }
            Log.e(TAG, "Recovered exception in OobeFlowView", t);
            String body = headerLine("recovered_in_OobeFlowView") + "\n" + stackString(t) + "\n";
            File d1 = dirFile(ctx, "aura_oobe_recovered.txt");
            if (d1 != null) writeAppendCapped(d1, body, 256 * 1024);
            File d2 = dirFileInternal(ctx, "aura_oobe_recovered.txt");
            if (d2 != null) writeAppendCapped(d2, body, 256 * 1024);
            trace(ctx, "recordOnly recovered: " + t, true);
        } catch (Throwable ignored) {}
    }

    private static void writeCrashLog(Throwable t, String kind) {
        try {
            String body = headerLine(kind) + "\n" + stackString(t) + "\n";
            File f1 = dirFile(null, "aura_crash_last.txt");
            if (f1 != null) writeOverwrite(f1, body);
            File f2 = dirFileInternal(null, "aura_crash_last.txt");
            if (f2 != null) writeOverwrite(f2, body);
        } catch (Throwable ignored) {}
    }

    private static void startLogcatOnce() {
        try {
            if (sLogStarted) return;
            final Context app = sAppCtx != null ? sAppCtx : resolveAppContext();
            if (app == null) return;
            sAppCtx = app;
            sLogStarted = true;

            // 1. Rotate previous session logcat file + append crash-buffer dump from recent crashes.
            final File cur = dirFile(app, "oobe_logcat.txt");
            final File prev = dirFile(app, "oobe_logcat_prev.txt");
            if (cur != null && cur.exists()) {
                try {
                    if (prev != null && prev.exists()) prev.delete();
                    cur.renameTo(prev);
                } catch (Throwable ignored) {}
            }
            Thread dumpCrashBuf = new Thread(new Runnable() {
                @Override public void run() {
                    BufferedWriter w = null;
                    try {
                        Process p = new ProcessBuilder("logcat", "-d", "-b", "crash", "-v", "threadtime", "-t", "200")
                                .redirectErrorStream(true).start();
                        BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), Charset.forName("UTF-8")));
                        StringBuilder sb = new StringBuilder();
                        String line;
                        int cnt = 0;
                        while ((line = r.readLine()) != null && cnt < 400) {
                            sb.append(line).append("\n");
                            cnt++;
                        }
                        p.destroy();
                        if (sb.length() > 0 && prev != null) {
                            w = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(prev, true), Charset.forName("UTF-8")));
                            w.write("=== crash buffer dump on new session ===\n");
                            w.write(sb.toString());
                            w.flush();
                            w.close();
                        }
                    } catch (Throwable t) {
                        trace(app, "crash buffer dump failed: " + t, false);
                    } finally {
                        try { if (w != null) w.close(); } catch (Throwable ignored) {}
                    }
                }
            }, "oobe-crashbuf-dump");
            dumpCrashBuf.setDaemon(true);
            dumpCrashBuf.start();

            // 2. Continuous own-UID logcat stream into oobe_logcat.txt
            Thread stream = new Thread(new Runnable() {
                @Override public void run() {
                    BufferedWriter w = null;
                    try {
                        w = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(cur, false), Charset.forName("UTF-8")), 16384);
                        Process p = new ProcessBuilder("logcat", "-v", "threadtime", "-t", "500")
                                .redirectErrorStream(true).start();
                        sLogProc = p;
                        BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), Charset.forName("UTF-8")), 16384);
                        String line;
                        long startAt = System.currentTimeMillis();
                        int lineCount = 0;
                        while ((line = r.readLine()) != null) {
                            if (System.currentTimeMillis() - startAt > 180000L) break;
                            w.write(line);
                            w.newLine();
                            lineCount++;
                            if (lineCount % 5 == 0) w.flush();
                            if (cur.length() > 8L * 1024L * 1024L) break;
                        }
                        w.flush();
                        p.destroy();
                    } catch (Throwable t) {
                        trace(app, "logcat stream ended: " + t, false);
                    } finally {
                        try { if (w != null) { w.flush(); w.close(); } } catch (Throwable ignored) {}
                    }
                }
            }, "oobe-logcat-stream");
            stream.setDaemon(true);
            stream.start();
        } catch (Throwable t) {
            trace(ctxSafe(), "startLogcat failed: " + t, false);
        }
    }

    private static Context ctxSafe() { return sAppCtx; }

    public static String buildDiagnosticReport(Context ctx) {
        StringBuilder out = new StringBuilder();
        Context app = ctx != null ? ctx : sAppCtx;
        if (app != null) sAppCtx = app;
        trace(app, "user tapped copyOobeDiagReport", false);
        try {
            File curLog = dirFile(app, "oobe_logcat.txt");
            if (curLog != null && curLog.exists()) {
                // flush remaining by touching nothing; BufferedWriter already flushes every 5 lines
            }
            out.append("=== 1. OOBE LIFECYCLE TRACE ===\n");
            out.append(readTail(dirFile(app, "oobe_trace.txt"), 22000)).append("\n\n");

            out.append("=== 2. aura_crash_last.txt (Java uncaught stack) ===\n");
            String crash = readAll(dirFile(app, "aura_crash_last.txt"));
            if (crash.length() == 0) crash = readAll(dirFileInternal(app, "aura_crash_last.txt"));
            out.append(crash.length() > 8000 ? crash.substring(0, 8000) : crash).append("\n\n");

            out.append("=== 3. aura_oobe_recovered.txt (recovered callback errors) ===\n");
            out.append(readTail(dirFile(app, "aura_oobe_recovered.txt"), 5000)).append("\n\n");

            out.append("=== 4. LOGCAT filtered (prev session & current) ===\n");
            String l1 = filterCrashLines(dirFile(app, "oobe_logcat_prev.txt"), 300);
            String l2 = filterCrashLines(dirFile(app, "oobe_logcat.txt"), 400);
            out.append("-- prev session --\n").append(l1.length() > 6000 ? l1.substring(l1.length() - 6000) : l1).append("\n");
            out.append("-- current session --\n").append(l2.length() > 8000 ? l2.substring(l2.length() - 8000) : l2).append("\n");

            String s = out.toString();
            if (s.length() > 48000) s = s.substring(s.length() - 48000);
            return s;
        } catch (Throwable t) {
            out.append("\n[build report error] ").append(t.toString());
            return out.toString();
        }
    }

    public static void copyToClipboard(final Context ctx) {
        new Thread(new Runnable() {
            @Override public void run() {
                final String report = buildDiagnosticReport(ctx);
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override public void run() {
                        try {
                            Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
                            ClipboardManager cm = (ClipboardManager) app.getSystemService(Context.CLIPBOARD_SERVICE);
                            if (cm == null) cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
                            cm.setPrimaryClip(ClipData.newPlainText("oobe_diag", report));
                            Toast.makeText(ctx, "已复制 OOBE 诊断日志（" + report.length() + " 字），请直接粘贴发给豆包", Toast.LENGTH_LONG).show();
                        } catch (Throwable t) {
                            Toast.makeText(ctx, "复制失败: " + t.getMessage(), Toast.LENGTH_LONG).show();
                        }
                    }
                });
            }
        }, "oobe-copy-diag").start();
    }

    private static String filterCrashLines(File f, int maxLines) {
        try {
            String all = readTail(f, 1500000);
            String[] lines = all.split("\n");
            List<String> matched = new ArrayList<String>();
            for (String l : lines) {
                if (isCrashLine(l)) matched.add(l);
            }
            int start = Math.max(0, matched.size() - maxLines);
            StringBuilder sb = new StringBuilder();
            for (int i = start; i < matched.size(); i++) sb.append(matched.get(i)).append("\n");
            return sb.toString();
        } catch (Throwable t) { return ""; }
    }

    private static boolean isCrashLine(String l) {
        return l.contains("AndroidRuntime") || l.contains("FATAL EXCEPTION") || l.contains("Fatal signal")
                || l.contains("Abort message") || l.contains("SIGSEGV") || l.contains("SIGABRT")
                || l.contains("backtrace:") || l.contains("DEBUG") || l.contains("OobeCrashShield")
                || l.contains("OobeKit") || l.contains("OobeFlow") || l.contains("tombstoned")
                || l.contains("am_crash") || l.contains("am_proc_died") || l.contains("F libc")
                || l.contains("Force finishing activity") || l.contains("Process ") && l.contains("has died");
    }

    private static String readTail(File f, int maxChars) {
        if (f == null || !f.exists()) return "(not found)\n";
        try {
            long len = f.length();
            FileInputStream in = new FileInputStream(f);
            try {
                if (len > maxChars * 2) in.skip(len - maxChars * 2);
                byte[] buf = new byte[(int) Math.min(len, (long) maxChars * 2)];
                int n = in.read(buf);
                if (n <= 0) return "";
                String s = new String(buf, 0, n, Charset.forName("UTF-8"));
                return s.length() > maxChars ? s.substring(s.length() - maxChars) : s;
            } finally { in.close(); }
        } catch (Throwable t) { return "(read err " + t + ")\n"; }
    }

    private static String readAll(File f) {
        if (f == null || !f.exists()) return "";
        try {
            FileInputStream in = new FileInputStream(f);
            try {
                byte[] b = new byte[(int) Math.min(f.length(), 65536L)];
                int n = in.read(b);
                return n > 0 ? new String(b, 0, n, Charset.forName("UTF-8")) : "";
            } finally { in.close(); }
        } catch (Throwable t) { return ""; }
    }

    private static String headerLine(String kind) {
        String ts = new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date());
        return "=== OobeCrashShield " + kind + " at " + ts + " (SDK " + Build.VERSION.SDK_INT + ") ===\n";
    }

    private static String stackString(Throwable t) {
        StringWriter sw = new StringWriter();
        t.printStackTrace(new PrintWriter(sw));
        return sw.toString();
    }

    private static void writeOverwrite(File f, String s) throws Exception {
        FileOutputStream fos = new FileOutputStream(f, false);
        try { fos.write(s.getBytes(Charset.forName("UTF-8"))); fos.flush(); fos.getFD().sync(); }
        finally { fos.close(); }
    }

    private static void writeAppendCapped(File f, String s, int maxBytes) throws Exception {
        if (f.exists() && f.length() > maxBytes) writeOverwrite(f, s);
        else {
            FileWriter w = new FileWriter(f, true);
            try { w.write(s); w.flush(); } finally { w.close(); }
        }
    }

    private static Activity topActivity() {
        try {
            Class<?> mfx = Class.forName("aurabuyfix.MotionFx");
            Method m = mfx.getMethod("topActivity");
            Object r = m.invoke(null);
            if (r instanceof Activity) return (Activity) r;
        } catch (Throwable ignored) {}
        return null;
    }

    private static Context resolveAppContext() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getDeclaredMethod("currentApplication");
            m.setAccessible(true);
            Application app = (Application) m.invoke(null);
            if (app != null) return app;
        } catch (Throwable ignored) {}
        return null;
    }

    private static void delegate(Thread t, Throwable e) {
        Thread.UncaughtExceptionHandler prev = sPrev;
        if (prev != null && prev != sImpl) {
            try { prev.uncaughtException(t, e); } catch (Throwable ignored) {}
            return;
        }
        try { android.os.Process.killProcess(android.os.Process.myPid()); } catch (Throwable ignored) {}
        System.exit(10);
    }
}
"""
(B9SRC / "OobeCrashShield.java").write_text(shield_java, encoding="utf-8")
print("[OK] OobeCrashShield.java written")

# ---------- AdvancedSettingsPage.java ----------
asp_p = B9SRC / "AdvancedSettingsPage.java"
asp = asp_p.read_text(encoding="utf-8")

old_top = """        float topDp = 116f;
        float bottomDp = 108f;"""
new_top = """        float topDp = 158f;
        float bottomDp = 108f;"""
assert old_top in asp
asp = asp.replace(old_top, new_top, 1)
old_filt = "if (f >= 24f && f <= 360f) topDp = f;"
new_filt = "if (f > topDp && f <= 400f) topDp = f;"
assert old_filt in asp
asp = asp.replace(old_filt, new_filt, 1)

old_row = """        addClickRow(diagCard, ctx, c, "诊断与导出", "诊断信息查看与设置导入导出",
                navRunnable("diagnostics"));"""
new_row = old_row + """
        addClickRow(diagCard, ctx, c, "复制 OOBE 诊断日志", "复制 OOBE 生命周期追踪与崩溃栈到剪贴板",
                copyOobeDiagRunnable(ctx));"""
assert old_row in asp
asp = asp.replace(old_row, new_row, 1)

helper = """
    private static Runnable copyOobeDiagRunnable(final Context ctx) {
        return new Runnable() {
            @Override public void run() {
                try { OobeCrashShield.copyToClipboard(ctx); } catch (Throwable t) { Log.w(TAG, "copyOobeDiag err", t); }
            }
        };
    }

"""
anchor_hr = "    private static void applyHighRefresh(boolean v) {"
assert anchor_hr in asp
asp = asp.replace(anchor_hr, helper + anchor_hr, 1)
asp_p.write_text(asp, encoding="utf-8")
print("[OK] AdvancedSettingsPage.java patched (min 158dp top + diag copy row)")
