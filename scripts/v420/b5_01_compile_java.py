# -*- coding: utf-8 -*-
import os, re, shutil, subprocess, sys
from pathlib import Path

BASE = Path(r"D:\melody_final_work\b4_work")
SRC = BASE / "b5_src"
BUILD = BASE / "b5_build"
STUB_SRC = BUILD / "stub_src"
STUB_OUT = BUILD / "stub_out"
OUT_CLS = BUILD / "out_classes"
DEX_DIR = BUILD / "dex"
GEN_SMALI = BUILD / "gen_smali"

for d in [STUB_SRC, STUB_OUT, OUT_CLS, DEX_DIR, GEN_SMALI]:
    shutil.rmtree(str(d), ignore_errors=True)
    d.mkdir(parents=True, exist_ok=True)

# Clean CRef compile stub matching exact runtime descriptors (NOT packaged)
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
(STUB_SRC / "aurabuyfix").mkdir(parents=True, exist_ok=True)
(STUB_SRC / "aurabuyfix" / "CRef.java").write_text(cref, encoding="utf-8")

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
    print("RUN:", " ".join(str(a) for a in args[:8]), "...", flush=True)
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
    if r.returncode != 0:
        print("STDOUT:", r.stdout)
        print("STDERR:", r.stderr)
        raise SystemExit(r.returncode)
    if r.stderr.strip():
        print("WARN/stderr:", r.stderr[:2000])

run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-bootclasspath", ANDROID_JAR, "-d", str(STUB_OUT), str(STUB_SRC / "aurabuyfix" / "CRef.java")])

targets = [
    SRC / "aurabuyfix" / "AuraProgress.java",
    SRC / "aurabuyfix" / "ProgressPolish.java",
    SRC / "aurabuyfix" / "ProgressEnhance.java",
    SRC / "aurabuyfix" / "SettingsModPatch.java",
    SRC / "aurabuyfix" / "AdvancedSettingsPage.java",
    SRC / "aurabuyfix" / "SettingsDedup.java",
]
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-implicit:none", "-bootclasspath", ANDROID_JAR, "-cp", str(STUB_OUT), "-d", str(OUT_CLS)] + [str(p) for p in targets])

cls_files = sorted(str(p) for p in OUT_CLS.rglob("*.class"))
print("Compiled class files:", len(cls_files))
assert len(cls_files) > 10

run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--output", str(DEX_DIR)] + cls_files)
dex_path = DEX_DIR / "classes.dex"
assert dex_path.exists()

run([JAVA, "-cp", BAKSMALI_CP, "org.jf.baksmali.Main", "disassemble", str(dex_path), "-o", str(GEN_SMALI), "-a", "21"])
smali_files = list(GEN_SMALI.rglob("*.smali"))
print("Generated smali count:", len(smali_files))
for s in smali_files:
    txt = s.read_text(encoding="utf-8", errors="replace")
    assert "StringConcatFactory" not in txt and "make-string" not in txt, s
    print("  ", s.relative_to(GEN_SMALI))
print("COMPILE_OK")
