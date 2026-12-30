# -*- coding: utf-8 -*-
import io, shutil, subprocess, os, re
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
SRC = Path(r"D:\melody_final_work\b4_work\b5_src\aurabuyfix")
BACKUP = Path(r"D:\melody_final_work\b4_work\b5r2_backup")
BACKUP.mkdir(parents=True, exist_ok=True)

def wtext(p, txt):
    io.open(str(p), "w", encoding="utf-8", newline="\n").write(txt)

def replace_block(txt, sig_sub, new_block):
    start = txt.find(sig_sub)
    assert start >= 0, "method not found: " + sig_sub
    b = txt.find("{", start)
    depth = 0
    end = -1
    for i in range(b, len(txt)):
        if txt[i] == "{": depth += 1
        elif txt[i] == "}":
            depth -= 1
            if depth == 0:
                end = i + 1
                break
    assert end > start
    return txt[:start] + new_block + txt[end:]

# ---------- 1. Patch SettingsModPatch.java ----------
sm_path = SRC / "SettingsModPatch.java"
if not (BACKUP / "SettingsModPatch.java").exists():
    shutil.copy2(str(sm_path), str(BACKUP / "SettingsModPatch.java"))
sm = sm_path.read_text(encoding="utf-8")

# 1a. sHomeNav field
sm = sm.replace('    private static volatile boolean sShizukuOnly = false;',
                '    private static volatile boolean sShizukuOnly = false;\n    private static volatile Object sHomeNav = null;', 1)

# 1b. renderMergedAudioSwitch: robust dx1 field lookup & enabled mask guard
old_dx1 = '''        Object dx1 = null;
        try {
            dx1 = onChange.getClass().getField("j").get(onChange);
        } catch (Throwable t) {
            Log.w(TAG, "dx1 field j: " + t);
        }'''
new_dx1 = '''        Object dx1 = null;
        try {
            dx1 = onChange.getClass().getField("j").get(onChange);
        } catch (Throwable t) {
            // scan declared fields for dx1 instance below
        }
        if (dx1 == null) {
            try {
                Class<?> clsDx = Class.forName("dx1");
                for (java.lang.reflect.Field f : onChange.getClass().getDeclaredFields()) {
                    try {
                        if (f.getType().isAssignableFrom(clsDx) || clsDx.isAssignableFrom(f.getType())) {
                            f.setAccessible(true);
                            Object v = f.get(onChange);
                            if (clsDx.isInstance(v)) { dx1 = v; break; }
                        }
                    } catch (Throwable ignoredF) {}
                }
            } catch (Throwable t2) {
                Log.w(TAG, "dx1 scan field: " + t2);
            }
        }'''
assert old_dx1 in sm
sm = sm.replace(old_dx1, new_dx1, 1)

old_inv = 'mH21F.invoke(null, "曲风自动匹配", summaryText, Boolean.valueOf(dispOn), Boolean.FALSE, cb, composer, Integer.valueOf(flags), Integer.valueOf(mask));'
new_inv = 'mH21F.invoke(null, "曲风自动匹配", summaryText, Boolean.valueOf(dispOn), Boolean.TRUE, cb, composer, Integer.valueOf(flags), Integer.valueOf(mask | 8));'
assert old_inv in sm
sm = sm.replace(old_inv, new_inv, 1)

# 1c. navigate with multi-candidate fallback (navObj -> sHomeNav -> SettingsNav.get())
new_nav = r'''    public static void navigate(Object navObj, String route) {
        ensureHostRefl();
        if (mNc2B == null || route == null) return;
        Object[] cands = new Object[3];
        cands[0] = navObj;
        cands[1] = sHomeNav;
        try {
            cands[2] = Class.forName("aurabuyfix.SettingsNav").getMethod("get").invoke(null);
        } catch (Throwable ignored) {}
        for (int i = 0; i < cands.length; i++) {
            Object nav = cands[i];
            if (nav == null) continue;
            try {
                mNc2B.invoke(nav, route);
                sHomeNav = nav;
                return;
            } catch (Throwable t1) {
                try {
                    Object bd6 = Class.forName("bd6").getConstructor(String.class).newInstance(route);
                    mNc2B.invoke(nav, bd6);
                    sHomeNav = nav;
                    return;
                } catch (Throwable ignored) {
                }
            }
        }
        Log.w(TAG, "navigate failed for route: " + route);
    }

    // Home settings main LazyList item: native row "高级" -> route "advanced_settings"
    public static void addHomeAdvancedItem(final Object scope, final Object navObj) {
        ensureHostRefl();
        if (scope == null) return;
        if (navObj != null) sHomeNav = navObj;
        try {
            Object cd2 = makeCd2Proxy(new Cd2Runner() {
                @Override
                public void run(final Object comp) {
                    if (comp == null) return;
                    clickRow("高级", "高刷、混音、Shizuku 与诊断等高级设置", new CRef.Cb0() {
                        @Override
                        public Object run() {
                            navigate(navObj != null ? navObj : sHomeNav, "advanced_settings");
                            return CRef.unit();
                        }
                    }, comp);
                }
            });
            callRg3M0(scope, "ab_home_advanced_entry", cd2, 3);
        } catch (Throwable t) {
            Log.w(TAG, "addHomeAdvancedItem: " + t);
        }
    }'''
sm = replace_block(sm, "    public static void navigate(Object navObj, String route) {", new_nav)
wtext(sm_path, sm)
print("SettingsModPatch.java patched OK")

# ---------- 2. Patch AdvancedSettingsPage.java ----------
ap_path = SRC / "AdvancedSettingsPage.java"
if not (BACKUP / "AdvancedSettingsPage.java").exists():
    shutil.copy2(str(ap_path), str(BACKUP / "AdvancedSettingsPage.java"))
ap = ap_path.read_text(encoding="utf-8")

ap_old_sig = "    public static void renderMain(Object navObj, Object composerObj) {"
new_rm_start = '''    public static void renderMain(Object navObj, Object composerObj) {
        renderMain(navObj, composerObj, null);
    }

    public static void renderMain(Object navObj, Object composerObj, Object padObj) {'''
assert ap_old_sig in ap
# find renderMain block and replace signature + i35 line
start_rm = ap.find(ap_old_sig)
b = ap.find("{", start_rm)
depth = 0; end_rm = -1
for i in range(b, len(ap)):
    if ap[i] == "{": depth += 1
    elif ap[i] == "}":
        depth -= 1
        if depth == 0:
            end_rm = i + 1; break
body_rm = ap[start_rm:end_rm]
body_rm_new = body_rm.replace(ap_old_sig, new_rm_start, 1)
assert "Object i35 = i35Zero();" in body_rm_new
body_rm_new = body_rm_new.replace("Object i35 = i35Zero();", "Object i35 = padObj != null ? padObj : i35Zero();", 1)
ap = ap[:start_rm] + body_rm_new + ap[end_rm:]

old_shz_sig = "    public static void renderShizukuRoute(Object composerObj) {"
new_shz_sig = '''    public static void renderShizukuRoute(Object composerObj) {
        renderShizukuRoute(composerObj, null);
    }

    public static void renderShizukuRoute(Object composerObj, Object padObj) {'''
assert old_shz_sig in ap
start_shz = ap.find(old_shz_sig)
b = ap.find("{", start_shz)
depth = 0; end_shz = -1
for i in range(b, len(ap)):
    if ap[i] == "{": depth += 1
    elif ap[i] == "}":
        depth -= 1
        if depth == 0:
            end_shz = i + 1; break
body_shz = ap[start_shz:end_shz]
body_shz_new = body_shz.replace(old_shz_sig, new_shz_sig, 1)
assert "Object i35 = i35Zero();" in body_shz_new
body_shz_new = body_shz_new.replace("Object i35 = i35Zero();", "Object i35 = padObj != null ? padObj : i35Zero();", 1)
ap = ap[:start_shz] + body_shz_new + ap[end_shz:]
wtext(ap_path, ap)
print("AdvancedSettingsPage.java patched OK")

# ---------- 3. Compile Java -> smali & install families ----------
BUILD = Path(r"D:\melody_final_work\b4_work\b5r2_build")
if BUILD.exists(): shutil.rmtree(str(BUILD))
for sub in ["stub_src/aurabuyfix", "stub_out", "out_classes", "dex", "gen_smali"]:
    (BUILD / sub).mkdir(parents=True)

cref = r'''package aurabuyfix;
public class CRef {
    public interface Body { void run(); }
    public interface Cb0 { Object run(); }
    public interface Cb1 { Object run(Object o); }
    public interface Cb2 { Object run(Object a, Object b); }
    public static Object unit() { return null; }
    public static void group(Object c, int k, Body b) {}
    public static Object f0(Cb0 cb) { return null; }
    public static Object f1(Cb1 cb) { return null; }
    public static Object f2(Cb2 cb) { return null; }
    public static Object mutableState(Object o) { return null; }
    public static Object stGet(Object s) { return null; }
    public static void stSet(Object s, Object v) {}
    public static Class<?> cls(String name) throws ClassNotFoundException { return Class.forName(name); }
}
'''
(BUILD / "stub_src/aurabuyfix/CRef.java").write_text(cref, encoding="utf-8")

JDK_BIN = Path(r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin")
JAVA = str(JDK_BIN / "java.exe")
JAVAC = str(JDK_BIN / "javac.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
BAKSMALI_CP = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\jadx\lib\*"

env = os.environ.copy()
env["JAVA_HOME"] = str(JDK_BIN.parent)
env["PATH"] = str(JDK_BIN) + os.pathsep + env.get("PATH", "")

def run(args):
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True)
    if r.returncode != 0:
        print("FAILED:", r.stdout.decode("utf-8","replace"), r.stderr.decode("utf-8","replace"))
        raise SystemExit(r.returncode)
    err = r.stderr.decode("utf-8","replace").strip()
    if err: print("stderr note:", err[:600])

run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-bootclasspath", ANDROID_JAR, "-d", str(BUILD/"stub_out"), str(BUILD/"stub_src/aurabuyfix/CRef.java")])
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-implicit:none", "-bootclasspath", ANDROID_JAR, "-cp", str(BUILD/"stub_out"), "-d", str(BUILD/"out_classes"),
     str(sm_path), str(ap_path)])

cls_files = sorted(str(p) for p in (BUILD/"out_classes").rglob("*.class"))
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--output", str(BUILD/"dex")] + cls_files)
run([JAVA, "-cp", BAKSMALI_CP, "org.jf.baksmali.Main", "disassemble", str(BUILD/"dex/classes.dex"), "-o", str(BUILD/"gen_smali"), "-a", "21"])

gen_ab = BUILD / "gen_smali/aurabuyfix"
gen_sm_files = sorted(gen_ab.glob("SettingsModPatch*.smali"))
gen_ap_files = sorted(gen_ab.glob("AdvancedSettingsPage*.smali"))
assert len(gen_sm_files) >= 2 and len(gen_ap_files) >= 2
print("generated families counts:", len(gen_sm_files), len(gen_ap_files))

# check cross-family reference to SettingsModPatch$Cd2Runner from other classes in DEC (must not lose inner class files)
for fam_prefix, new_files in [("SettingsModPatch", gen_sm_files), ("AdvancedSettingsPage", gen_ap_files)]:
    bdir = BACKUP / fam_prefix
    bdir.mkdir(exist_ok=True)
    installed = False
    for sd in DEC.glob("smali*"):
        ab = sd / "aurabuyfix"
        if not ab.is_dir(): continue
        olds = list(ab.glob(fam_prefix + "*.smali"))
        if not olds: continue
        for o in olds:
            shutil.copy2(str(o), str(bdir / o.name))
            o.unlink()
        for nf in new_files:
            shutil.copy2(str(nf), str(ab / nf.name))
        installed = True
        print(f"Installed {fam_prefix} into {ab}, old={len(olds)} new={len(new_files)}")
    assert installed

# ---------- 4. Host smali patches: zb6 & aw ----------
dirs = sorted([p for p in DEC.iterdir() if p.is_dir() and p.name.startswith("smali")], key=lambda p: p.name)
def find_host(name):
    for d in dirs:
        p = d / (name + ".smali")
        if p.exists(): return p
    raise RuntimeError("not found " + name)

# zb6: inject after last non-search m0 before :cond_2
zb_p = find_host("zb6")
shutil.copy2(str(zb_p), str(BACKUP / "zb6.smali"))
zbt = zb_p.read_text(encoding="utf-8")
needle_m0 = "    invoke-static {p1, v3, v0, v9}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V"
idx_last = zbt.rfind(needle_m0)
assert idx_last >= 0
after = zbt[idx_last + len(needle_m0):]
cond_idx = after.find(":cond_2")
between = after[:cond_idx]
assert "goto" not in between and "Lrg3;->m0" not in between, "unexpected code between m0 and :cond_2: " + between[:300]
hook_smali = "\n\n    invoke-static {p1, v6}, Laurabuyfix/SettingsModPatch;->addHomeAdvancedItem(Ljava/lang/Object;Ljava/lang/Object;)V\n"
zbt_new = zbt[:idx_last + len(needle_m0)] + hook_smali + after
wtext(zb_p, zbt_new)
print("zb6.smali main list advanced item injected OK")

# aw: pass real host i35 padding p4 to renderMain/renderShizukuRoute
aw_p = find_host("aw")
shutil.copy2(str(aw_p), str(BACKUP / "aw.smali"))
awt = aw_p.read_text(encoding="utf-8")
old_rm_call = """    move-object/from16 v36, v6
    move-object/from16 v37, v8
    invoke-static/range {v36 .. v37}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;)V"""
new_rm_call = """    move-object/from16 v36, v6
    move-object/from16 v37, v8
    move-object/from16 v35, p4
    invoke-static/range {v35 .. v37}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V"""
assert old_rm_call in awt
awt = awt.replace(old_rm_call, new_rm_call, 1)

old_shz_call = """    move-object/from16 v36, v8
    invoke-static/range {v36 .. v36}, Laurabuyfix/AdvancedSettingsPage;->renderShizukuRoute(Ljava/lang/Object;)V"""
new_shz_call = """    move-object/from16 v36, v8
    move-object/from16 v37, p4
    invoke-static/range {v36 .. v37}, Laurabuyfix/AdvancedSettingsPage;->renderShizukuRoute(Ljava/lang/Object;Ljava/lang/Object;)V"""
assert old_shz_call in awt
awt = awt.replace(old_shz_call, new_shz_call, 1)
wtext(aw_p, awt)
print("aw.smali renderMain/renderShizukuRoute padding args patched OK")
print("B5R2_PATCH_ALL_DONE")
