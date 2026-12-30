import io, os, shutil, subprocess, sys
from pathlib import Path

WORK = Path(r"D:\melody_final_work\b3_work")
DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
JDK = Path(r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin")
JAVAC = str(JDK / "javac.exe")
JAVA = str(JDK / "java.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
APKTOOL = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"

env = os.environ.copy()
env["JAVA_HOME"] = str(JDK.parent)
env["PATH"] = str(JDK) + os.pathsep + env.get("PATH", "")


def run(cmd, desc):
    print("== " + desc + " ==", flush=True)
    r = subprocess.run([str(x) for x in cmd], env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
    if r.stdout.strip():
        print(r.stdout[-6000:], flush=True)
    if r.stderr.strip():
        print(r.stderr[-6000:], flush=True)
    if r.returncode != 0:
        raise RuntimeError(desc + " failed rc=" + str(r.returncode))
    return r

# 1. Compile stubs
stubs = WORK / "stubs_classes"
shutil.rmtree(str(stubs), ignore_errors=True)
stubs.mkdir(parents=True, exist_ok=True)
stub_cref = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo\patch_src\stubs\aurabuyfix\CRef.java"
stub_cd2 = str(WORK / "stubs_src" / "cd2.java")
run([JAVAC, "-J-Duser.language=en", "-source", "8", "-target", "8", "-encoding", "UTF-8",
     "-classpath", ANDROID_JAR, "-d", str(stubs), stub_cref, stub_cd2], "compile stubs")

# 2. Compile app sources
classes = WORK / "javac_classes"
shutil.rmtree(str(classes), ignore_errors=True)
classes.mkdir(parents=True, exist_ok=True)
sources = [str(p) for p in (WORK / "src" / "aurabuyfix").glob("*.java")]
sources.append(str(WORK / "src_root" / "PrRadioLambda.java"))
jargs = [JAVAC, "-J-Duser.language=en", "-J-Dfile.encoding=UTF-8", "-source", "8", "-target", "8",
         "-XDstringConcat=inline", "-encoding", "UTF-8", "-proc:none",
         "-classpath", ANDROID_JAR + ";" + str(stubs), "-d", str(classes)] + sources
run(jargs, "compile app java")

cls_files = [str(p) for p in classes.rglob("*.class")]
print("compiled class count:", len(cls_files))
for p in cls_files:
    if "CRef" in p or p.endswith("cd2.class"):
        raise RuntimeError("stub class leaked into app classes: " + p)

# 3. D8 -> classes.dex (only --lib android.jar, no stub classpath)
dex_dir = WORK / "d8_out"
shutil.rmtree(str(dex_dir), ignore_errors=True)
dex_dir.mkdir(parents=True, exist_ok=True)
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--min-api", "26", "--lib", ANDROID_JAR,
     "--output", str(dex_dir)] + cls_files, "d8 dex")

# 4. apktool d the dex wrapper to smali: wrap classes.dex into a minimal apk zip (without resources/manifest apktool d -s? Use apktool on a minimal apk or use baksmali directly!)
# Use apktool's baksmali via 'java -jar apktool.jar' only works on full apk; simpler: build minimal zip with AndroidManifest.xml + classes.dex? apktool d on dex-only apk needs manifest.
# Instead run baksmali directly from apktool bundled classes? apktool 2.9.3 fat jar contains com.android.tools.smali.baksmali!
smali_dir = WORK / "d8_smali"
shutil.rmtree(str(smali_dir), ignore_errors=True)
smali_dir.mkdir(parents=True, exist_ok=True)
import subprocess
r = subprocess.run([JAVA, "-cp", APKTOOL, "com.android.tools.smali.baksmali.Main", "disassemble", str(dex_dir / "classes.dex"),
                    "-o", str(smali_dir), "-a", "21"], env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
if r.returncode != 0:
    print("smali3 main failed, trying org.jf.baksmali.Main:", r.stderr[-500:])
    run([JAVA, "-cp", APKTOOL, "org.jf.baksmali.Main", str(dex_dir / "classes.dex"),
         "-o", str(smali_dir), "-a", "21"], "baksmali disassemble fallback")
else:
    print("smali disassembled cleanly")

# 5. Copy ONLY our generated smali classes into dec_clean
dst_pkg = DEC / "smali_classes3" / "aurabuyfix"
dst_root = DEC / "smali_classes3"

copied = []
for f in sorted(smali_dir.rglob("*.smali")):
    rel = f.relative_to(smali_dir).as_posix()
    if rel.startswith("aurabuyfix/PrivateRadio"):
        target = dst_pkg / Path(rel).name
        shutil.copy2(str(f), str(target))
        copied.append(target)
    elif rel.startswith("aurabuyfix/LoginVault") or rel.startswith("aurabuyfix/KugouSessionKeeper"):
        target = dst_pkg / Path(rel).name
        shutil.copy2(str(f), str(target))
        copied.append(target)
    elif rel.startswith("PrRadioLambda"):
        target = dst_root / rel
        if target.exists():
            raise RuntimeError("target root smali already exists: " + str(target))
        shutil.copy2(str(f), str(target))
        copied.append(target)
    else:
        raise RuntimeError("unexpected smali emitted (check stub leak!): " + rel)

# 6. Verify no invokedynamic and list copied files
for t in copied:
    txt = io.open(str(t), encoding="utf-8").read()
    if "invoke-custom" in txt or "invokedynamic" in txt.lower():
        raise RuntimeError("invokedynamic/invoke-custom found in " + str(t))
print("copied smali count:", len(copied))
for t in copied:
    print("  ", t.relative_to(DEC).as_posix(), t.stat().st_size)
