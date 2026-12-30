# -*- coding: utf-8 -*-
from pathlib import Path
import re

B9SRC = Path(r"D:\melody_final_work\b9_work\src\aurabuyfix")
B7SRC = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix")

def find_decl_span(src, name):
    pat = re.compile(r"(?m)^[ \t]*(?:@[A-Za-z0-9_.]+\s+)*(?:public|private|protected)\s+[A-Za-z0-9_<>\[\].,\s]*?\b" + re.escape(name) + r"\s*\([^;{]*\)\s*(?:throws [^{]+)?\{")
    m = pat.search(src)
    assert m, "decl not found: " + name
    b = src.index("{", m.start())
    depth = 0
    for j in range(b, len(src)):
        if src[j] == "{":
            depth += 1
        elif src[j] == "}":
            depth -= 1
            if depth == 0:
                return m.start(), b, j + 1, src[m.start():b + 1]
    raise AssertionError("unclosed " + name)

# ---------- 1. OobeKit.java ----------
src_kit = (B7SRC / "OobeKit.java").read_text(encoding="utf-8")
sflow_decl = "    private static volatile OobeFlowView sFlowView;"
assert sflow_decl in src_kit
src_kit = src_kit.replace(sflow_decl, sflow_decl + "\n    private static volatile boolean sSessionMounted = false;", 1)

new_render_and_mount = r'''public static void render(final Object model, final Object onFinished, final Object composer, int changed) {
        sModel = model;
        sOnFinished = onFinished;
        if (!sSessionMounted) {
            try { sCompleted.set(false); } catch (Throwable ignored) {}
        }
        CRef.group(composer, 0x5b71c001, new CRef.Body() {
            @Override public void run() {
                try {
                    OobeCrashShield.onEnter(null);
                } catch (Throwable ignored) {}
                try {
                    Object factory = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object ctxObj) {
                            Context ctx = ctxObj instanceof Context ? (Context) ctxObj : MotionFx.topActivity();
                            if (ctx == null) ctx = modelContext(model);
                            final View anchor = new View(ctx);
                            anchor.setAlpha(0f);
                            OobeCrashShield.trace(ctx, "slot anchor created", false);
                            anchor.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                                @Override public void onViewAttachedToWindow(View v) {
                                    try { OobeCrashShield.trace(v.getContext(), "slot anchor attached -> mountOverlay", false); } catch (Throwable ignored) {}
                                    mountOverlay(v.getContext());
                                }
                                @Override public void onViewDetachedFromWindow(View v) {
                                    try { OobeCrashShield.trace(v.getContext(), "slot anchor detached -> unmountOverlay", false); } catch (Throwable ignored) {}
                                    unmountOverlay(v.getContext());
                                }
                            });
                            mountOverlay(ctx);
                            return anchor;
                        }
                    });
                    Object update = CRef.f1(new CRef.Cb1() {
                        @Override public Object run(Object viewObj) {
                            try {
                                if (viewObj instanceof View) {
                                    mountOverlay(viewObj.getContext());
                                }
                                return CRef.unit();
                            } catch (Throwable t) { return CRef.unit(); }
                        }
                    });
                    Object sizeMod = CRef.fillMaxS(1.0f);
                    CRef.androidView(factory, sizeMod, update, composer, 0);
                } catch (Throwable t) {
                    OobeCrashShield.trace(null, "render slot err " + t, true);
                }
            }
        });
    }

    private static synchronized void mountOverlay(final Context ctxHint) {
        try {
            Context base = ctxHint != null ? ctxHint : MotionFx.appContext();
            Activity act = findActivityFrom(base);
            if (act == null) act = MotionFx.topActivity();
            if (act == null) {
                OobeCrashShield.trace(base, "mountOverlay no activity yet", false);
                return;
            }
            sSessionMounted = true;
            OobeCrashShield.onEnter(act);
            if (sFlowView != null && sFlowView.getParent() != null) {
                return;
            }
            final Activity fAct = act;
            final Object mdl = sModel;
            final Object cb = sOnFinished;
            android.os.Handler mainH = new android.os.Handler(android.os.Looper.getMainLooper());
            mainH.post(new Runnable() {
                @Override public void run() {
                    try {
                        if (sFlowView != null && sFlowView.getParent() != null) return;
                        ViewGroup root = fAct.getWindow().getDecorView().findViewById(android.R.id.content);
                        if (root == null) root = (ViewGroup) fAct.getWindow().getDecorView();
                        OobeFlowView v = new OobeFlowView(fAct);
                        sFlowView = v;
                        v.bind(mdl, cb);
                        root.addView(v, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                        OobeCrashShield.trace(fAct, "overlay added on content root children=" + root.getChildCount(), false);
                    } catch (Throwable t) {
                        OobeCrashShield.trace(fAct, "overlay post mount err " + t, true);
                    }
                }
            });
        } catch (Throwable t) {
            OobeCrashShield.trace(ctxHint, "mountOverlay err " + t, true);
        }
    }

    public static synchronized void unmountOverlay(Context ctx) {
        OobeCrashShield.trace(ctx, "unmountOverlay step=" + step, false);
        try {
            if (sFlowView != null) {
                if (sFlowView.getParent() instanceof ViewGroup) {
                    ((ViewGroup) sFlowView.getParent()).removeView(sFlowView);
                }
                sFlowView = null;
            }
        } catch (Throwable ignored) {}
        sSessionMounted = false;
        OobeCrashShield.onExit();
    }

    private static Activity findActivityFrom(Context c) {
        int guard = 0;
        while (c != null && guard++ < 16) {
            if (c instanceof Activity) return (Activity) c;
            if (!(c instanceof android.content.ContextWrapper)) return null;
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        return null;
    }'''
# replace render method and insert mount/unmount helpers in its place
i, b, e, hdr = find_decl_span(src_kit, "render")
src_kit = src_kit[:i] + new_render_and_mount + src_kit[e:]

# also imports for Activity, ViewGroup, FrameLayout inside OobeKit (use fully qualified or add imports)
src_kit = src_kit.replace("import android.content.Context;", "import android.app.Activity;\nimport android.content.Context;\nimport android.view.ViewGroup;\nimport android.widget.FrameLayout;", 1)

# complete(): clean rewrite
new_complete = r'''public static void complete(Object viewContext) {
        if (!sCompleted.compareAndSet(false, true)) return;
        OobeCrashShield.trace(null, "OobeKit.complete called", false);
        try { unmountOverlay(viewContext instanceof Context ? (Context) viewContext : MotionFx.appContext()); } catch (Throwable ignored) {}
        try {
            Object cb = sOnFinished;
            if (cb == null) return;
            try {
                Method m = Class.forName("lc2").getMethod("a");
                m.invoke(new Object[]{cb}[0] == null ? cb : cb);
            } catch (Throwable t1) {
                try {
                    Method m2 = cb.getClass().getMethod("a");
                    m2.setAccessible(true);
                    m2.invoke(cb);
                } catch (Throwable t2) {
                    OobeCrashShield.trace(null, "complete callback err " + t2, true);
                }
            }
        } catch (Throwable t) {
            OobeCrashShield.trace(null, "complete err " + t, true);
        }
    }'''
# fix invoke cleanly without weird expression
new_complete = new_complete.replace("m.invoke(new Object[]{cb}[0] == null ? cb : cb);", "m.invoke(cb);")
i, b, e, hdr = find_decl_span(src_kit, "complete")
src_kit = src_kit[:i] + new_complete + src_kit[e:]
(B9SRC / "OobeKit.java").write_text(src_kit, encoding="utf-8")
print("[OK] OobeKit.java rewritten (overlay mount)")

# ---------- 2. OobeFlowView.java ----------
src_ofv = (B7SRC / "OobeFlowView.java").read_text(encoding="utf-8")

i, b, e, hdr = find_decl_span(src_ofv, "applySystemBars")
new_abs = hdr + "\n        try {\n            Activity a = findActivity(getContext());\n            if (a == null) a = MotionFx.topActivity();\n            if (a == null) return;\n            Window w = a.getWindow();\n            w.setStatusBarColor(android.graphics.Color.TRANSPARENT);\n            if (android.os.Build.VERSION.SDK_INT >= 30 && w.getInsetsController() != null) {\n                w.getInsetsController().setSystemBarsAppearance(8, 8);\n            }\n        } catch (Throwable ignored) {}\n    }"
src_ofv = src_ofv[:i] + new_abs + src_ofv[e:]

edits = []
for name in ["rebuildImmediate", "syncThemeAndStep"]:
    i, b, e, full_hdr = find_decl_span(src_ofv, name)
    vis = "public " if "public" in full_hdr else "private "
    new_hdr = re.sub(r"\b" + re.escape(name) + r"\s*\(", name + "Real(", full_hdr, count=1)
    inner_full = new_hdr[:-1] + src_ofv[b:e]
    line_start = src_ofv.rfind("\n", 0, i) + 1
    indent = src_ofv[line_start:i]
    wrapper = f"{vis}void {name}() {{ try {{ {name}Real(); }} catch (Throwable t) {{ OobeCrashShield.recordOnly(getContext(), t); }} }}"
    replacement = indent + wrapper + "\n\n" + indent + inner_full
    edits.append((line_start, e, replacement))
for s0, e0, txt in sorted(edits, key=lambda x: -x[0]):
    src_ofv = src_ofv[:s0] + txt + src_ofv[e0:]

# hooks via exact method insertion after opening brace / super call
def insert_after_open(src, name, snippet, after_super=False):
    i, b, e, full_hdr = find_decl_span(src, name)
    pos = b + 1
    if after_super:
        # find super.<name>(...); or super.on...( ... );
        m = re.search(r"super\.[A-Za-z0-9_]+\s*\([^;]*\)\s*;", src[b:e])
        assert m, "super call not found in " + name
        pos = b + m.end()
    return src[:pos] + "\n        " + snippet + src[pos:]

src_ofv = insert_after_open(src_ofv, "back", 'OobeCrashShield.trace(getContext(), "OobeFlowView.back() step=" + OobeKit.step, true);')
src_ofv = insert_after_open(src_ofv, "go", 'OobeCrashShield.trace(getContext(), "OobeFlowView.go step " + OobeKit.step + " -> " + newStep, false);')
src_ofv = insert_after_open(src_ofv, "onAttachedToWindow", 'OobeCrashShield.trace(getContext(), "flow onAttachedToWindow", false); try { OobeCrashShield.onEnter(getContext()); } catch (Throwable ignored) {}', True)
src_ofv = insert_after_open(src_ofv, "onDetachedFromWindow", 'OobeCrashShield.trace(getContext(), "flow onDetachedFromWindow", true);')
src_ofv = insert_after_open(src_ofv, "onWindowFocusChanged", 'OobeCrashShield.trace(getContext(), "flow onWindowFocusChanged hasFocus=" + hasFocus, false);', True)

# add onWindowVisibilityChanged override after onWindowFocusChanged
i, b, e, _ = find_decl_span(src_ofv, "onWindowFocusChanged")
vis_method = '''
    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        OobeCrashShield.trace(getContext(), "flow onWindowVisibilityChanged visibility=" + visibility, false);
    }
'''
src_ofv = src_ofv[:e] + vis_method + src_ofv[e:]

(B9SRC / "OobeFlowView.java").write_text(src_ofv, encoding="utf-8")
print("[OK] OobeFlowView.java rewritten cleanly")
