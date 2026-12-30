# -*- coding: utf-8 -*-
from pathlib import Path
import re, shutil

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
B9SRC = Path(r"D:\melody_final_work\b9_work\src\aurabuyfix")
B7SRC = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix")
BAK = Path(r"D:\melody_final_work\b9_work\backups_oobe_fix")
BAK.mkdir(parents=True, exist_ok=True)

def find_method_span(src, name_sig_substr):
    i = src.find(name_sig_substr)
    assert i != -1, f"method sig not found: {name_sig_substr}"
    b = src.find("{", i)
    depth = 0
    for j in range(b, len(src)):
        if src[j] == "{": depth += 1
        elif src[j] == "}":
            depth -= 1
            if depth == 0:
                return i, b, j+1
    raise AssertionError("unclosed method")

# ---------- 1. AdvancedSettingsPage.java ----------
asp_p = B9SRC / "AdvancedSettingsPage.java"
asp = asp_p.read_text(encoding="utf-8")
orig_bak = asp_p.with_suffix(".java.orig_oobe_fix")
if not orig_bak.exists():
    orig_bak.write_text(asp, encoding="utf-8")

if "applyContentPadding" not in asp:
    old4 = """            CRef.group(comp, 0x6b510099, new CRef.Body() {
                @Override public void run() {
                    renderNativeView(comp);
                }
            });"""
    new4 = """            CRef.group(comp, 0x6b510099, new CRef.Body() {
                @Override public void run() {
                    renderNativeView(comp, padObj);
                }
            });"""
    assert old4 in asp, "ASP group anchor missing"
    asp = asp.replace(old4, new4, 1)
    assert "private static void renderNativeView(final Object comp)" in asp
    asp = asp.replace("private static void renderNativeView(final Object comp)", "private static void renderNativeView(final Object comp, final Object padObj)", 1)
    assert "View v = buildPageView(ctxObj);" in asp
    asp = asp.replace("View v = buildPageView(ctxObj);", "View v = buildPageView(ctxObj, padObj);", 1)
    assert "private static View buildPageView(Object ctxObj)" in asp
    asp = asp.replace("private static View buildPageView(Object ctxObj)", "private static View buildPageView(Object ctxObj, Object padObj)", 1)
    old_sv = "        sv.setPadding(0, dp(d, 2f), 0, dp(d, 28f));"
    new_sv = "        sv.setPadding(0, dp(d, 2f), 0, dp(d, 28f));\n        applyContentPadding(sv, ctx, padObj);"
    assert old_sv in asp
    asp = asp.replace(old_sv, new_sv, 1)
    helper_java = """
    private static void applyContentPadding(View sv, Context ctx, Object padObj) {
        float topDp = 116f;
        float bottomDp = 108f;
        try {
            if (padObj != null) {
                try {
                    java.lang.reflect.Method md = padObj.getClass().getMethod("d");
                    md.setAccessible(true);
                    Object tv = md.invoke(padObj);
                    if (tv instanceof Number) {
                        float f = ((Number) tv).floatValue();
                        if (f >= 24f && f <= 360f) topDp = f;
                    }
                } catch (Throwable t1) {
                    Log.w(TAG, "pad top reflect fail: " + t1);
                }
                try {
                    java.lang.reflect.Method ma = padObj.getClass().getMethod("a");
                    ma.setAccessible(true);
                    Object bv = ma.invoke(padObj);
                    if (bv instanceof Number) {
                        float f = ((Number) bv).floatValue();
                        if (f >= 24f && f <= 360f) bottomDp = f;
                    }
                } catch (Throwable t2) {
                    Log.w(TAG, "pad bottom reflect fail: " + t2);
                }
            }
        } catch (Throwable ignored) {}
        int topPx = dp(ctx, topDp) + dp(ctx, 6f);
        int bottomPx = Math.max(dp(ctx, bottomDp), dp(ctx, 88f));
        Log.i(TAG, "applyContentPadding topDp=" + topDp + " bottomDp=" + bottomDp + " topPx=" + topPx);
        sv.setPadding(0, topPx, 0, bottomPx);
    }
"""
    anchor_hr = "    private static void applyHighRefresh(boolean v) {"
    assert anchor_hr in asp
    asp = asp.replace(anchor_hr, helper_java + "\n" + anchor_hr, 1)
    asp_p.write_text(asp, encoding="utf-8")
print("[OK] AdvancedSettingsPage.java updated")

# ---------- 2. Copy and modify OobeKit.java & OobeFlowView.java ----------
shutil.copy2(B7SRC / "OobeKit.java", B9SRC / "OobeKit.java")
shutil.copy2(B7SRC / "OobeFlowView.java", B9SRC / "OobeFlowView.java")

okit_p = B9SRC / "OobeKit.java"
okit = okit_p.read_text(encoding="utf-8")
i, b, e = find_method_span(okit, "public static void render(")
render_body = okit[i:e]
m = re.search(r"sOnFinished\s*=\s*[^;]+;", render_body)
assert m, "sOnFinished assignment not found"
pos_in_render = (b - i) + m.end()
render_body_new = render_body[:pos_in_render] + "\n        try { OobeCrashShield.onEnter(null); } catch (Throwable ignored) {}" + render_body[pos_in_render:]
okit = okit[:i] + render_body_new + okit[e:]

i, b, e = find_method_span(okit, "public static void complete(")
complete_body = okit[i:e]
mi = re.search(r"m\.invoke\([^;]+;", complete_body)
assert mi, "m.invoke in complete not found"
pos_c = (b - i) + mi.end()
complete_body_new = complete_body[:pos_c] + "\n        try { OobeCrashShield.onExit(); } catch (Throwable ignored) {}" + complete_body[pos_c:]
okit = okit[:i] + complete_body_new + okit[e:]
okit_p.write_text(okit, encoding="utf-8")
print("[OK] OobeKit.java updated")

ofv_p = B9SRC / "OobeFlowView.java"
ofv = ofv_p.read_text(encoding="utf-8")
i, b, e = find_method_span(ofv, "void applySystemBars(")
new_abs = """private void applySystemBars() {
        try {
            Activity a = activity();
            if (a == null) return;
            Window w = a.getWindow();
            w.setStatusBarColor(android.graphics.Color.TRANSPARENT);
        } catch (Throwable ignored) {}
    }"""
ofv = ofv[:i] + new_abs + ofv[e:]

for name in ["syncThemeAndStep", "rebuildImmediate"]:
    i, b, e = find_method_span(ofv, " " + name + "(")
    line_start = ofv.rfind("\n", 0, i) + 1
    header = ofv[line_start:b]
    assert name + "(" in header, f"header parse fail {header!r}"
    new_header = re.sub(r"\b" + name + r"\s*\(", name + "Real(", header, count=1)
    inner_full = new_header + ofv[b:e]
    vis = "public " if "public" in header else "private "
    wrapper = (f"{vis}void {name}() {{ try {{ {name}Real(); }} "
               f"catch (Throwable t) {{ OobeCrashShield.recordOnly(getContext(), t); }} }}\n")
    ofv = ofv[:line_start] + wrapper + inner_full + ofv[e:]

i, b, e = find_method_span(ofv, "void onAttachedToWindow(")
attach_body = ofv[i:e]
super_idx = attach_body.find("super.onAttachedToWindow()")
if super_idx != -1:
    semi = attach_body.find(";", super_idx) + 1
    attach_body = attach_body[:semi] + "\n            try { OobeCrashShield.onEnter(getContext()); } catch (Throwable ignored) {}" + attach_body[semi:]
    ofv = ofv[:i] + attach_body + ofv[e:]

ofv_p.write_text(ofv, encoding="utf-8")
print("[OK] OobeFlowView.java updated")

shield_java = r'''package aurabuyfix;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.ViewGroup;
import android.widget.Toast;

import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * OOBE-only uncaught exception safety net.
 */
public final class OobeCrashShield {
    private static final String TAG = "OobeCrashShield";
    private static volatile boolean sInstalled = false;
    private static volatile boolean sActive = false;
    private static volatile long sExpireAt = 0L;
    private static volatile Context sAppCtx = null;
    private static volatile Thread.UncaughtExceptionHandler sPrev = null;
    private static volatile UncaughtExceptionHandler sImpl = null;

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
        } catch (Throwable ignored) {}
    }

    public static void onExit() {
        sActive = false;
    }

    private static synchronized void installIfNeeded() {
        try {
            if (sInstalled) return;
            sPrev = Thread.getDefaultUncaughtExceptionHandler();
            if (sImpl == null) sImpl = new HandlerImpl();
            Thread.setDefaultUncaughtExceptionHandler(sImpl);
            sInstalled = true;
            Log.i(TAG, "OOBE crash shield installed, prev=" + (sPrev != null ? sPrev.getClass().getName() : "null"));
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
            Log.e(TAG, "Shield rate limit exceeded, delegating to previous handler");
            delegate(t, e);
            return;
        }

        try {
            try {
                Class<?> kit = Class.forName("aurabuyfix.OobeKit");
                Field fs = kit.getDeclaredField("step");
                fs.setAccessible(true);
                fs.setInt(null, 0);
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
                            Class<?> kit = Class.forName("aurabuyfix.OobeKit");
                            Field fv = kit.getDeclaredField("sFlowView");
                            fv.setAccessible(true);
                            Object v = fv.get(null);
                            if (v instanceof android.view.View) {
                                android.view.View view = (android.view.View) v;
                                if (view.getParent() instanceof ViewGroup) {
                                    ((ViewGroup) view.getParent()).removeView(view);
                                }
                            }
                        } catch (Throwable ignored) {}
                        try {
                            Activity act = topActivity();
                            if (act != null) {
                                Toast.makeText(act, "OOBE 异常已自动拦截并返回（详情见崩溃日志）", Toast.LENGTH_LONG).show();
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
            if (ctx != null && sAppCtx == null) {
                Context app = ctx.getApplicationContext();
                sAppCtx = app != null ? app : ctx;
            }
            Log.e(TAG, "Recovered exception in OobeFlowView", t);
            String sw = stackString(t);
            String body = headerLine("recovered_in_OobeFlowView") + "\n" + sw + "\n";
            File dir1 = sAppCtx != null ? sAppCtx.getFilesDir() : null;
            if (dir1 != null) appendSmall(new File(dir1, "aura_oobe_recovered.txt"), body, 131072);
        } catch (Throwable ignored) {}
    }

    private static void writeCrashLog(Throwable t, String kind) {
        try {
            String body = headerLine(kind) + "\n" + stackString(t) + "\n";
            Context app = sAppCtx != null ? sAppCtx : resolveAppContext();
            if (app != null) {
                sAppCtx = app;
                try { writeAll(new File(app.getFilesDir(), "aura_crash_last.txt"), body); } catch (Throwable ignored) {}
                try {
                    File ext = app.getExternalFilesDir(null);
                    if (ext != null) writeAll(new File(ext, "aura_crash_last.txt"), body);
                } catch (Throwable ignored) {}
                try { appendSmall(new File(app.getFilesDir(), "aura_oobe_shield_log.txt"), body, 262144); } catch (Throwable ignored) {}
                try {
                    File ext = app.getExternalFilesDir(null);
                    if (ext != null) appendSmall(new File(ext, "aura_oobe_shield_log.txt"), body, 262144);
                } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
    }

    private static String headerLine(String kind) {
        String ts = new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date());
        StringBuilder sb = new StringBuilder();
        sb.append("=== OobeCrashShield ").append(kind).append(" ===\n");
        sb.append("time: ").append(ts).append("\n");
        sb.append("thread/build: Android SDK ").append(android.os.Build.VERSION.SDK_INT).append("\n");
        return sb.toString();
    }

    private static String stackString(Throwable t) {
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw);
        t.printStackTrace(pw);
        pw.flush();
        return sw.toString();
    }

    private static void writeAll(File f, String s) throws Exception {
        FileWriter w = new FileWriter(f, false);
        try { w.write(s); w.flush(); } finally { w.close(); }
    }

    private static void appendSmall(File f, String s, int maxBytes) throws Exception {
        if (f.exists() && f.length() > maxBytes) {
            writeAll(f, s);
            return;
        }
        FileWriter w = new FileWriter(f, true);
        try { w.write(s); w.flush(); } finally { w.close(); }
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
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getMethod("currentActivityThread");
            Object inst = m.invoke(null);
            Method m2 = at.getMethod("getApplication");
            Application app = (Application) m2.invoke(inst);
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
'''
(B9SRC / "OobeCrashShield.java").write_text(shield_java, encoding="utf-8")
print("[OK] OobeCrashShield.java written")

aw_p = DEC / "smali" / "aw.smali"
aw = aw_p.read_text(encoding="utf-8")
if not (BAK / "aw.smali.bak").exists():
    (BAK / "aw.smali.bak").write_text(aw, encoding="utf-8")
if "cond_b9_adv_pre_end" in aw:
    old_pre = """    :cond_8
    const/16 v36, 0x0
    invoke-static/range {v36 .. v36}, Laurabuyfix/SettingsModPatch;->setShizukuOnly(Z)V
    const-string v26, "advanced_settings"
    move-object/from16 v27, v5
    move-object/from16 v28, v26
    invoke-virtual/range {v27 .. v28}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v26
    if-eqz v26, :cond_b9_adv_pre_end

    move-object/from16 v27, v8
    const v28, 0x4a51b031
    invoke-virtual/range {v27 .. v28}, Lyd2;->d0(I)V

    iget-object v4, v0, Law;->k:Lnc2;
    move-object/from16 v26, v4
    move-object/from16 v27, p4
    iget-object v4, v0, Law;->l:Llc2;
    move-object/from16 v28, v4
    move-object/from16 v29, v8

    invoke-static/range {v26 .. v29}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v27, v8
    const/16 v28, 0x0
    invoke-virtual/range {v27 .. v28}, Lyd2;->q(Z)V

    sget-object v26, Ltb7;->a:Ltb7;
    return-object v26

    :cond_b9_adv_pre_end

    sparse-switch v17, :sswitch_data_0"""
    new_pre = """    :cond_8
    sparse-switch v17, :sswitch_data_0"""
    assert old_pre in aw, "aw prebranch block exact text not found"
    aw = aw.replace(old_pre, new_pre, 1)
    assert "cond_b9_adv_pre_end" not in aw, "leftover cond_b9_adv_pre_end label refs!"
    aw_p.write_text(aw, encoding="utf-8")
    print("[OK] aw.smali redundant pre-branch removed cleanly")
else:
    print("[INFO] aw.smali pre-branch already removed")

b9c = Path(r"D:\melody_final_work\b9_work\b9_compile.py").read_text(encoding="utf-8")
b9b = b9c.replace('WORK = r"D:\\melody_final_work\\b9_work\\b9_build"', 'WORK = r"D:\\melody_final_work\\b9_work\\b9b_build"')
b9b = b9b.replace('TARGETS = ["AdvancedSettingsPage", "AmbientDialogUi", "VizCoverOnlyGate"]',
                  'TARGETS = ["AdvancedSettingsPage", "AmbientDialogUi", "VizCoverOnlyGate", "OobeKit", "OobeFlowView", "OobeCrashShield"]')
assert 'b9b_build' in b9b and '"OobeCrashShield"' in b9b
Path(r"D:\melody_final_work\b9_work\b9b_compile.py").write_text(b9b, encoding="utf-8")
print("[OK] b9b_compile.py written")
