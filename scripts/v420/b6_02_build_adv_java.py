# -*- coding: utf-8 -*-
import os, re, shutil, subprocess
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
B5 = Path(r"D:\melody_final_work\b4_work\b5_src\aurabuyfix")
OUT_SRC = Path(r"D:\melody_final_work\b6_work\b6_src\aurabuyfix")
BUILD = Path(r"D:\melody_final_work\b6_work\b6_adv_java_build")
BACKUP = Path(r"D:\melody_final_work\b6_work\b6_adv_backup")

if BUILD.exists():
    shutil.rmtree(str(BUILD))
for sub in ["stub_src/aurabuyfix", "stub_out", "out_classes", "dex", "gen_smali"]:
    (BUILD / sub).mkdir(parents=True)
BACKUP.mkdir(parents=True, exist_ok=True)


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


# Extract gear Settings vector path from yw.smali
yw = (DEC / "smali/yw.smali").read_text(encoding="utf-8")
gear_path = None
for line in yw.splitlines():
    s = line.strip()
    if s.startswith('const-string ') and '"bU/(@.Z' in s:
        gear_path = s.split(', "', 1)[1][:-1]
        break
assert gear_path, "gear path not found in yw"
print("gear path len:", len(gear_path))

# Backup original SettingsModPatch.java once
if not (BACKUP / "SettingsModPatch.java").exists():
    shutil.copy2(str(B5 / "SettingsModPatch.java"), str(BACKUP / "SettingsModPatch.java"))

sm = (BACKUP / "SettingsModPatch.java").read_text(encoding="utf-8")

# Imports: add Constructor
sm = sm.replace("import java.lang.reflect.InvocationHandler;", "import java.lang.reflect.Constructor;\nimport java.lang.reflect.InvocationHandler;", 1)

# 1) Replace navigate (add sSavedHomeNav candidate)
old_nav_block = sm[sm.find("    // Navigation through nc2.b(route)"):sm.find("    // Shared native h21 row helpers")]
assert old_nav_block
new_nav_and_home = r'''    // Navigation through nc2.b(route) (String first, bd6 fallback)
    public static void navigate(Object navObj, String route) {
        ensureHostRefl();
        if (mNc2B == null || route == null) return;
        Object[] cands = new Object[4];
        cands[0] = navObj;
        cands[1] = sHomeNav;
        cands[2] = sSavedHomeNav;
        try {
            cands[3] = Class.forName("aurabuyfix.SettingsNav").getMethod("get").invoke(null, new Object[0]);
        } catch (Throwable ignored) {}
        for (int i = 0; i < cands.length; i++) {
            Object nav = cands[i];
            if (nav == null) continue;
            if (clsNc2 != null && !clsNc2.isInstance(nav)) continue;
            try {
                mNc2B.invoke(nav, new Object[]{route});
                sHomeNav = nav;
                return;
            } catch (Throwable t1) {
                try {
                    Object bd6 = Class.forName("bd6").getConstructor(String.class).newInstance(new Object[]{route});
                    mNc2B.invoke(nav, new Object[]{bd6});
                    sHomeNav = nav;
                    return;
                } catch (Throwable ignored) {
                }
            }
        }
        Log.w(TAG, "navigate failed for route: " + route);
    }

    public static void saveHomeTheme(Object sb6, boolean z) {
        if (sb6 != null) {
            sHomeSb6 = sb6;
            sHomeBool = z;
        }
    }

    public static void saveHomeNav(Object nav) {
        if (nav != null) {
            sSavedHomeNav = nav;
            sHomeNav = nav;
        }
    }

    public static Object getSavedNav() {
        Object n = sHomeNav != null ? sHomeNav : sSavedHomeNav;
        if (n != null) return n;
        try {
            return Class.forName("aurabuyfix.SettingsNav").getMethod("get").invoke(null, new Object[0]);
        } catch (Throwable t) {
            return null;
        }
    }

    // Native settings homepage card row: white t56 card via sn7.i + icon h21.d ("高级", summary=null, mask=6)
    public static void addHomeAdvancedItem(final Object scope, final Object navObj) {
        ensureCardRefl();
        if (scope == null) return;
        if (navObj != null && clsNc2 != null && clsNc2.isInstance(navObj)) saveHomeNav(navObj);
        try {
            final Object rowJ21 = makeJ21Obj(0x6b511021, new ItemBody() {
                @Override public void run(Object comp) {
                    if (comp == null) return;
                    final Object fComp = comp;
                    final Object iconJ21 = buildHomeIcon();
                    final Object lc2 = makeSafeLc2(new CRef.Cb0() {
                        @Override public Object run() {
                            navigate(getSavedNav(), "advanced_settings");
                            return CRef.unit();
                        }
                    });
                    CRef.group(fComp, 0x6b511022, new CRef.Body() {
                        @Override public void run() {
                            try {
                                if (mH21D != null) {
                                    mH21D.invoke(null, new Object[]{"高级", null, Boolean.FALSE, iconJ21, lc2, fComp,
                                            Integer.valueOf(0), Integer.valueOf(6)});
                                }
                            } catch (Throwable t) {
                                Log.w(TAG, "adv home row err: " + t);
                            }
                        }
                    });
                }
            });
            Object itemJ21;
            if (mSn7I != null) {
                itemJ21 = makeJ21Obj(0x6b511020, new ItemBody() {
                    @Override public void run(Object comp) {
                        if (comp == null) return;
                        final Object fComp = comp;
                        CRef.group(fComp, 0x6b511023, new CRef.Body() {
                            @Override public void run() {
                                try {
                                    mSn7I.invoke(null, new Object[]{rowJ21, fComp, Integer.valueOf(0)});
                                } catch (Throwable t) {
                                    Log.w(TAG, "sn7.i card err: " + t);
                                }
                            }
                        });
                    }
                });
            } else {
                itemJ21 = rowJ21;
            }
            callRg3M0(scope, "ab_home_advanced_entry_v2", itemJ21, 0);
        } catch (Throwable t) {
            Log.w(TAG, "addHomeAdvancedItem: " + t);
        }
    }

    private static Object buildHomeIcon() {
        ensureCardRefl();
        try {
            if (mN74A0 == null || mJv6A == null || sHomeSb6 == null) return null;
            Object gear = null;
            try { gear = Class.forName("ql2").getField("a").get(null); } catch (Throwable ignored) {}
            if (gear == null) {
                Class<?> ge7c = Class.forName("ge7");
                Class<?> iv6c = Class.forName("iv6");
                Object iv6 = iv6c.getField("i").get(null);
                gear = ge7c.getConstructor(String.class, iv6c, String.class, int.class, int.class)
                        .newInstance(new Object[]{"Settings", iv6, GEAR_PATH, Integer.valueOf(0), Integer.valueOf(4088)});
            }
            Object xy2 = mJv6A.invoke(null, new Object[]{gear});
            long colJ = 0L;
            try {
                Object v = Class.forName("aurabuyfix.SettingsPalette").getMethod("iconColorJ", long.class)
                        .invoke(null, new Object[]{Long.valueOf(880001L)});
                if (v instanceof Long) colJ = ((Long) v).longValue();
            } catch (Throwable ignored) {}
            return mN74A0.invoke(null, new Object[]{sHomeSb6, Boolean.valueOf(sHomeBool), xy2, Long.valueOf(colJ)});
        } catch (Throwable t) {
            Log.w(TAG, "buildHomeIcon err: " + t);
            return null;
        }
    }

    public interface ItemBody { void run(Object composer); }
    public interface Nc2Body { void run(Object arg) throws Throwable; }

    public static void ensureCardReflPublic() { ensureCardRefl(); }

    private static synchronized void ensureCardRefl() {
        if (sCardReflTried) return;
        sCardReflTried = true;
        ensureHostRefl();
        try {
            clsJ21 = Class.forName("j21");
            clsXc2 = Class.forName("xc2");
            clsLc2 = Class.forName("lc2");
            clsNc2 = Class.forName("nc2");
            clsYd2 = Class.forName("yd2");
            cJ21 = clsJ21.getConstructor(int.class, boolean.class, clsXc2);
            cJ21.setAccessible(true);
            try {
                mSn7I = Class.forName("sn7").getMethod("i", clsJ21, clsYd2, int.class);
                mSn7I.setAccessible(true);
            } catch (Throwable t) { Log.w(TAG, "sn7.i miss: " + t); }
            try {
                Class<?> sb6c = Class.forName("sb6");
                Class<?> xy2c = Class.forName("xy2");
                mN74A0 = Class.forName("n74").getMethod("a0", sb6c, boolean.class, xy2c, long.class);
                mN74A0.setAccessible(true);
                mJv6A = Class.forName("jv6").getMethod("a", Class.forName("ge7"));
                mJv6A.setAccessible(true);
            } catch (Throwable t) { Log.w(TAG, "icon refl miss: " + t); }
        } catch (Throwable t) {
            Log.w(TAG, "ensureCardRefl: " + t);
        }
    }

    public static Object makeSafeNc2(final Nc2Body body) {
        ensureCardRefl();
        if (clsNc2 == null || body == null) return null;
        return Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsNc2}, new InvocationHandler() {
            @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String mn = method.getName();
                if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraSafeNc2";
                if ("b".equals(mn)) {
                    try {
                        body.run(args != null && args.length > 0 ? args[0] : null);
                    } catch (Throwable t) {
                        Log.w(TAG, "safeNc2 body err: " + t);
                    }
                    return CRef.unit();
                }
                return CRef.unit();
            }
        });
    }

    public static Object makeSafeLc2(final CRef.Cb0 cb) {
        ensureCardRefl();
        if (clsLc2 == null || cb == null) return null;
        return Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsLc2}, new InvocationHandler() {
            @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                String mn = method.getName();
                if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraSafeLc2";
                if ("a".equals(mn)) {
                    try { cb.run(); } catch (Throwable t) { Log.w(TAG, "safeLc2 cb err: " + t); }
                    return CRef.unit();
                }
                return CRef.unit();
            }
        });
    }

    public static Object makeJ21Obj(final int key, final ItemBody body) {
        ensureCardRefl();
        if (cJ21 == null || body == null) return null;
        try {
            Object cd2Proxy = Proxy.newProxyInstance(SettingsModPatch.class.getClassLoader(), new Class<?>[]{clsCd2}, new InvocationHandler() {
                @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
                    String mn = method.getName();
                    if ("hashCode".equals(mn) && (args == null || args.length == 0)) return Integer.valueOf(System.identityHashCode(proxy));
                    if ("equals".equals(mn) && args != null && args.length == 1) return Boolean.valueOf(proxy == args[0]);
                    if ("toString".equals(mn) && (args == null || args.length == 0)) return "AuraJ21Lambda";
                    if ("d".equals(mn)) {
                        Object composer = null;
                        if (args != null) {
                            for (Object a : args) {
                                if (a != null && clsYd2 != null && clsYd2.isInstance(a)) { composer = a; break; }
                            }
                        }
                        if (composer == null && args != null && args.length > 1) composer = args[1];
                        try { body.run(composer); } catch (Throwable t) { Log.w(TAG, "j21 body err: " + t); }
                        return CRef.unit();
                    }
                    return CRef.unit();
                }
            });
            return cJ21.newInstance(new Object[]{Integer.valueOf(key), Boolean.TRUE, cd2Proxy});
        } catch (Throwable t) {
            Log.w(TAG, "makeJ21Obj err: " + t);
            return null;
        }
    }

'''
new_nav_and_home = new_nav_and_home.replace("GEAR_PATH", '"' + gear_path + '"')
sm = sm.replace(old_nav_block, new_nav_and_home, 1)

# 2) Replace toggleRow/clickRow/groupCard block with CRef.group + safe proxies
old_rows = sm[sm.find("    // Shared native h21 row helpers"):sm.find("    public static boolean readBoolPref(")]
assert old_rows
new_rows = r'''    // Shared native h21 row helpers (CRef.group wrapped, safe nc2/lc2 proxies)
    public static void toggleRow(String title, String summary, boolean checked, CRef.Cb1 cb, Object composer) {
        toggleCustom(composer, (title != null ? title.hashCode() : 1) & 0x7fffffff, title, summary, checked, cb);
    }

    public static void toggleCustom(final Object composer, final int key, final String title, final String summary,
                                    final boolean checked, final CRef.Cb1 cb) {
        ensureCardRefl();
        if (mH21F == null || composer == null) return;
        try {
            CRef.group(composer, key, new CRef.Body() {
                @Override public void run() {
                    try {
                        Object nc2 = makeSafeNc2(new Nc2Body() {
                            @Override public void run(Object arg) throws Throwable {
                                cb.run(arg);
                            }
                        });
                        mH21F.invoke(null, new Object[]{title, summary, Boolean.valueOf(checked), Boolean.TRUE, nc2, composer,
                                Integer.valueOf(0), Integer.valueOf(0)});
                    } catch (Throwable t) {
                        Log.w(TAG, "toggleCustom err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "toggleCustom: " + t);
        }
    }

    public static void clickRow(final String title, final String summary, final CRef.Cb0 cb, final Object composer) {
        ensureCardRefl();
        if (mH21D == null || composer == null) return;
        int k = ((title != null ? title.hashCode() : 1) * 31 + (summary != null ? summary.hashCode() : 0)) & 0x7fffffff;
        try {
            CRef.group(composer, k, new CRef.Body() {
                @Override public void run() {
                    try {
                        Object lc2 = makeSafeLc2(cb);
                        mH21D.invoke(null, new Object[]{title, summary, Boolean.TRUE, null, lc2, composer,
                                Integer.valueOf(0), Integer.valueOf(12)});
                    } catch (Throwable t) {
                        Log.w(TAG, "clickRow inner err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "clickRow: " + t);
        }
    }

    public static void groupCard(final String title, final Object contentJ21, final Object composer) {
        ensureCardRefl();
        if (mH21C == null || composer == null || contentJ21 == null) return;
        int gk = (title != null ? title.hashCode() : 1) & 0x7fffffff;
        try {
            CRef.group(composer, gk, new CRef.Body() {
                @Override public void run() {
                    try {
                        mH21C.invoke(null, new Object[]{title, contentJ21, composer, Integer.valueOf(0)});
                    } catch (Throwable t) {
                        Log.w(TAG, "groupCard inner err: " + t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "groupCard: " + t);
        }
    }

'''
sm = sm.replace(old_rows, new_rows, 1)

# 3) Add extra fields after sShizukuOnly/sHomeNav
field_anchor = "    private static volatile Object sHomeNav = null;"
assert field_anchor in sm
extra_fields = field_anchor + "\n" + "\n".join([
    "    private static volatile Object sHomeSb6 = null;",
    "    private static volatile boolean sHomeBool = false;",
    "    private static volatile Object sSavedHomeNav = null;",
    "    private static Method mSn7I;",
    "    private static Method mN74A0;",
    "    private static Method mJv6A;",
    "    private static Constructor<?> cJ21;",
    "    private static Class<?> clsJ21;",
    "    private static Class<?> clsXc2;",
    "    private static Class<?> clsLc2;",
    "    private static boolean sCardReflTried = false;",
])
sm = sm.replace(field_anchor, extra_fields, 1)

# ensure navigate uses clsNc2 from ensureHostRefl (already set at line 70)
sm_path = OUT_SRC / "SettingsModPatch.java"
sm_path.write_text(sm, encoding="utf-8")
ap_path = OUT_SRC / "AdvancedSettingsPage.java"
print("Wrote SettingsModPatch.java:", len(sm))

# 4) Compile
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
        print("FAILED:", r.stdout.decode("utf-8", "replace"), r.stderr.decode("utf-8", "replace"))
        raise SystemExit(r.returncode)
    err = r.stderr.decode("utf-8", "replace").strip()
    if err: print("stderr note:", err[:800])

run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-bootclasspath", ANDROID_JAR, "-d", str(BUILD / "stub_out"), str(BUILD / "stub_src/aurabuyfix/CRef.java")])
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-implicit:none", "-bootclasspath", ANDROID_JAR, "-cp", str(BUILD / "stub_out"), "-d", str(BUILD / "out_classes"),
     str(sm_path), str(ap_path)])

cls_files = sorted(str(p) for p in (BUILD / "out_classes").rglob("*.class"))
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--output", str(BUILD / "dex")] + cls_files)
run([JAVA, "-cp", BAKSMALI_CP, "org.jf.baksmali.Main", "disassemble", str(BUILD / "dex/classes.dex"),
     "-o", str(BUILD / "gen_smali"), "-a", "21"])

gen_ab = BUILD / "gen_smali/aurabuyfix"
gen_sm = sorted(gen_ab.glob("SettingsModPatch*.smali"))
gen_ap = sorted(gen_ab.glob("AdvancedSettingsPage*.smali"))
print("generated SettingsModPatch family:", len(gen_sm), [p.name for p in gen_sm])
print("generated AdvancedSettingsPage family:", len(gen_ap), [p.name for p in gen_ap])

# Check external references to inner classes of these two families across DEC smali
import re
new_sm_names = set(p.stem for p in gen_sm)
new_ap_names = set(p.stem for p in gen_ap)
missing_refs = set()
for sd in DEC.glob("smali*"):
    if not sd.is_dir(): continue
    for p in sd.glob("*.smali"):
        t = p.read_text(encoding="utf-8", errors="ignore")
        for m in re.finditer(r"Laurabuyfix/(SettingsModPatch|AdvancedSettingsPage)\$([A-Za-z0-9_$]+);", t):
            clsname = m.group(1) + "$" + m.group(2)
            allowed = new_sm_names if m.group(1) == "SettingsModPatch" else new_ap_names
            if clsname not in allowed:
                missing_refs.add((p.name, clsname))
print("external missing inner refs:", missing_refs)
assert not missing_refs, str(missing_refs)

# Install families into DEC at their original locations
for fam_prefix, new_files in [("SettingsModPatch", gen_sm), ("AdvancedSettingsPage", gen_ap)]:
    bdir = BACKUP / fam_prefix
    bdir.mkdir(exist_ok=True)
    installed = False
    for sd in sorted(DEC.glob("smali*"), key=lambda p: p.name):
        ab = sd / "aurabuyfix"
        if not ab.is_dir(): continue
        olds = list(ab.glob(fam_prefix + "*.smali"))
        if not olds: continue
        for o in olds:
            if not (bdir / o.name).exists():
                shutil.copy2(str(o), str(bdir / o.name))
            o.unlink()
        for nf in new_files:
            shutil.copy2(str(nf), str(ab / nf.name))
        installed = True
        print(f"Installed {fam_prefix} into {ab}, new={len(new_files)}")
    assert installed

print("B6_ADV_JAVA_COMPILE_AND_INSTALL_OK")
