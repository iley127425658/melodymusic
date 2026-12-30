# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess, zipfile

ROOT = r"D:\melody_final_work\b2_work"
SRC = os.path.join(ROOT, "perf_src")
STUBS = os.path.join(ROOT, "perf_stubs")
STUBS_CLS = os.path.join(ROOT, "perf_stubs_classes")
CLASSES = os.path.join(ROOT, "perf_classes")
D8_OUT = os.path.join(ROOT, "perf_d8")
SMALI_OUT = os.path.join(ROOT, "perf_smali")
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
BACKUP = os.path.join(ROOT, "backup_pre_perf")

JDK = r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2"
JAVAC = os.path.join(JDK, "bin", "javac.exe")
JAVA = os.path.join(JDK, "bin", "java.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
APKTOOL = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"

for d in [STUBS_CLS, CLASSES, D8_OUT, SMALI_OUT, BACKUP]:
    if os.path.exists(d): shutil.rmtree(d)
    os.makedirs(d, exist_ok=True)

if os.path.exists(os.path.join(SRC, "HomePad.java")):
    os.remove(os.path.join(SRC, "HomePad.java"))

def run(cmd):
    print("RUN:", " ".join(cmd[:4]), "... (%d args)" % len(cmd))
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    if r.stdout.strip(): print(r.stdout[-2000:])
    if r.stderr.strip(): print(r.stderr[-3000:])
    if r.returncode != 0: raise RuntimeError("cmd failed rc=%s" % r.returncode)

# 1. compile stubs
stub_files = []
for r, _, fs in os.walk(STUBS):
    for f in fs:
        if f.endswith(".java"): stub_files.append(os.path.join(r, f))
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-bootclasspath", ANDROID_JAR, "-d", STUBS_CLS] + stub_files)

# 2. compile targets
target_srcs = [os.path.join(SRC, "aurabuyfix", n + ".java") for n in
               ["HomePad", "UniFavPerf", "UniFavBadgeOpt", "PlaybackQueueOpt", "IntroDotsOpt"]]
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-implicit:none",
     "-bootclasspath", ANDROID_JAR, "-classpath", STUBS_CLS, "-d", CLASSES] + target_srcs)

cls_files = []
for r, _, fs in os.walk(CLASSES):
    for f in fs:
        if f.endswith(".class"): cls_files.append(os.path.join(r, f))
print("generated .class files:", sorted(os.path.relpath(f, CLASSES) for f in cls_files))
for f in cls_files:
    rel = os.path.relpath(f, CLASSES).replace("\\", "/")
    assert rel.startswith("aurabuyfix/"), "unexpected stub class compiled: " + rel

# 3. D8
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--classpath", STUBS_CLS, "--output", D8_OUT] + cls_files)

dex = os.path.join(D8_OUT, "classes.dex")
zpath = os.path.join(D8_OUT, "perf_dex.zip")
with zipfile.ZipFile(zpath, "w") as z:
    z.write(dex, "classes.dex")
run([JAVA, "-jar", APKTOOL, "d", "-f", zpath, "-o", SMALI_OUT])

gen_smali_root = os.path.join(SMALI_OUT, "smali", "aurabuyfix")
if not os.path.isdir(gen_smali_root):
    # find any aurabuyfix folder under SMALI_OUT
    for r, ds, fs in os.walk(SMALI_OUT):
        if os.path.basename(r) == "aurabuyfix":
            gen_smali_root = r; break
print("gen_smali_root:", gen_smali_root, "files:", sorted(os.listdir(gen_smali_root)))

def method_sigs(text):
    return sorted(re.findall(r"\.method\s+[^\n]*\s(\w+\([^\n]*)", text))

# Verify HomePad method signatures match original
orig_hp_path = None
for sd in os.listdir(DEC):
    if sd.startswith("smali"):
        p = os.path.join(DEC, sd, "aurabuyfix", "HomePad.smali")
        if os.path.exists(p): orig_hp_path = p; break
assert orig_hp_path, "HomePad.smali not found in tree"
orig_hp_txt = io.open(orig_hp_path, encoding="utf-8").read()
new_hp_txt = io.open(os.path.join(gen_smali_root, "HomePad.smali"), encoding="utf-8").read()
os1 = method_sigs(orig_hp_txt)
os2 = method_sigs(new_hp_txt)
print("HomePad orig sigs:", os1)
print("HomePad new  sigs:", os2)
assert set(os1).issubset(set(os2)), "HomePad method signature missing!"

# Copy HomePad.smali to its original location (backup first)
hp_backup = os.path.join(BACKUP, os.path.relpath(orig_hp_path, DEC))
os.makedirs(os.path.dirname(hp_backup), exist_ok=True)
shutil.copy2(orig_hp_path, hp_backup)
shutil.copy2(os.path.join(gen_smali_root, "HomePad.smali"), orig_hp_path)

# Copy new tool classes (+ nested classes like UniFavPerf$Entry) into smali_classes3/aurabuyfix
target_s3 = os.path.join(DEC, "smali_classes3", "aurabuyfix")
os.makedirs(target_s3, exist_ok=True)
prefixes = ("UniFavPerf", "UniFavBadgeOpt", "PlaybackQueueOpt", "IntroDotsOpt")
copied = []
for f in sorted(os.listdir(gen_smali_root)):
    if not f.endswith(".smali"): continue
    if f[:-6].startswith(prefixes):
        dest = os.path.join(target_s3, f)
        assert not os.path.exists(dest), "target already exists: " + dest
        shutil.copy2(os.path.join(gen_smali_root, f), dest)
        copied.append(f)
print("copied new smali classes:", copied)
assert len(copied) >= 5, "missing generated classes!"
