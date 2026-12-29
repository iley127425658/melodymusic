# -*- coding: utf-8 -*-
import glob, io, os, shutil, subprocess, zipfile

WORK = r"D:\melody_final_work\v410_work"
SRC_DIR = os.path.join(WORK, "src", "aurabuyfix")
STUB_DIR = os.path.join(WORK, "stubs")
STUBS_OUT = os.path.join(WORK, "stubs_classes")
OUT_CLASSES = os.path.join(WORK, "out_classes")
DEX_OUT = os.path.join(WORK, "dex_out")
GEN_DIR = os.path.join(WORK, "gen_smali")
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"

JDK = r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2"
JAVA = os.path.join(JDK, "bin", "java.exe")
JAVAC = os.path.join(JDK, "bin", "javac.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
APKTOOL = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"

env = dict(os.environ)
env["JAVA_HOME"] = JDK
env["PATH"] = os.path.join(JDK, "bin") + ";" + env.get("PATH", "")

for d in (STUBS_OUT, OUT_CLASSES, DEX_OUT, GEN_DIR):
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d, exist_ok=True)

# 1. Compile stubs alone
stub_srcs = [p for p in glob.glob(os.path.join(STUB_DIR, "**", "*.java"), recursive=True)]
print("stubs:", stub_srcs)
cmd = [JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline",
       "-bootclasspath", ANDROID_JAR, "-d", STUBS_OUT] + stub_srcs
r = subprocess.run(cmd, env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("stub javac rc=", r.returncode)
if r.stdout: print(r.stdout)
if r.stderr: print(r.stderr)
assert r.returncode == 0

# 2. Compile target classes only (no implicit stub class generation)
targets = ["UiTextScale.java", "DesignTokens.java", "UpdateDownloader.java", "UpdateFileProvider.java",
           "GhUpdater.java", "CheckUpdateUi.java", "PlaylistLocate.java", "SearchLock.java"]
t_srcs = [os.path.join(SRC_DIR, t) for t in targets]
for p in t_srcs: assert os.path.exists(p), p
cmd = [JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-implicit:none", "-XDstringConcat=inline",
       "-bootclasspath", ANDROID_JAR, "-classpath", STUBS_OUT, "-sourcepath", STUB_DIR,
       "-d", OUT_CLASSES] + t_srcs
r = subprocess.run(cmd, env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("target javac rc=", r.returncode)
if r.stdout: print(r.stdout)
if r.stderr: print(r.stderr)
assert r.returncode == 0

classes = sorted(glob.glob(os.path.join(OUT_CLASSES, "**", "*.class"), recursive=True))
print("compiled target class count:", len(classes))
for c in classes:
    rel = os.path.relpath(c, OUT_CLASSES)
    assert rel.startswith("aurabuyfix\\") or rel.startswith("SearchLock"), "unexpected class in out_classes: " + rel

# 3. D8
list_file = os.path.join(WORK, "d8_list.txt")
with io.open(list_file, "w", encoding="utf-8", newline="\n") as f:
    for c in classes:
        f.write(c + "\n")
cmd = [JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
       "--lib", ANDROID_JAR, "--classpath", STUBS_OUT, "--output", DEX_OUT, "@" + list_file]
r = subprocess.run(cmd, env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("D8 rc=", r.returncode)
if r.stdout: print(r.stdout)
if r.stderr: print(r.stderr[-4000:])
assert r.returncode == 0

dex_file = os.path.join(DEX_OUT, "classes.dex")
assert os.path.exists(dex_file), os.listdir(DEX_OUT)
zip_p = os.path.join(WORK, "gen_dex.zip")
with zipfile.ZipFile(zip_p, "w", zipfile.ZIP_DEFLATED) as z:
    z.write(dex_file, "classes.dex")

r = subprocess.run([JAVA, "-jar", APKTOOL, "d", zip_p, "-o", GEN_DIR, "-f"], env=env,
                   capture_output=True, text=True, encoding="utf-8", errors="replace")
print("apktool d rc=", r.returncode)
if r.returncode != 0:
    print(r.stdout, r.stderr)
assert r.returncode == 0

# Verify no stub smali generated
for bad in ["CRef", "AppVer", "lu6", "n81", "c90", "m81"]:
    found = glob.glob(os.path.join(GEN_DIR, "**", bad + ".smali"), recursive=True)
    assert not found, "stub leaked into gen smali: " + str(found)
assert not os.path.exists(os.path.join(GEN_DIR, "smali", "androidx")), "androidx stub leaked"

gen_root = os.path.join(GEN_DIR, "smali")
prefixes = ["UiTextScale", "DesignTokens", "UpdateDownloader", "UpdateFileProvider", "GhUpdater", "CheckUpdateUi", "PlaylistLocate"]
for p in prefixes:
    files = sorted(os.path.basename(x) for x in glob.glob(os.path.join(gen_root, "aurabuyfix", p + "*.smali")))
    print(p, "generated:", files[:8], "total", len(files))
    assert p + ".smali" in files, "missing outer class smali for " + p

sl_files = sorted(glob.glob(os.path.join(gen_root, "SearchLock*.smali")))
print("SearchLock smali files:", [os.path.basename(x) for x in sl_files])
assert os.path.exists(os.path.join(gen_root, "SearchLock.smali"))

# Locate destinations in DEC
def find_existing_dir(rel_prefix):
    for smali_dir in sorted(os.listdir(DEC)):
        if not smali_dir.startswith("smali"): continue
        cand = os.path.join(DEC, smali_dir, rel_prefix.replace("/", os.sep))
        if os.path.exists(cand):
            return os.path.join(DEC, smali_dir), os.path.relpath(cand, DEC).replace(os.sep, "/")[:-5]
    return None, None

BACKUP = os.path.join(WORK, "backup_smali_pre")
placed = {}

def place_group(prefix, rel_dir_pkg, src_files):
    # find existing outer smali directory (aurabuyfix/... or root for SearchLock)
    sm_dir, rel_noext = find_existing_dir((rel_dir_pkg + "/" if rel_dir_pkg else "") + prefix)
    if sm_dir is None:
        sm_dir = os.path.join(DEC, "smali_classes3")
        rel_base = os.path.join("smali_classes3", (rel_dir_pkg + "/" if rel_dir_pkg else "") + prefix).replace(os.sep, "/")
    else:
        rel_base = rel_noext
    dest_dir = os.path.dirname(os.path.join(DEC, rel_base.replace("/", os.sep)))
    os.makedirs(dest_dir, exist_ok=True)
    for old_f in glob.glob(os.path.join(dest_dir, prefix + ".smali")) + glob.glob(os.path.join(dest_dir, prefix + "$*.smali")):
        bk = os.path.join(BACKUP, os.path.relpath(old_f, DEC))
        os.makedirs(os.path.dirname(bk), exist_ok=True)
        shutil.copyfile(old_f, bk)
        os.remove(old_f)
    n = 0
    for sf in src_files:
        shutil.copyfile(sf, os.path.join(dest_dir, os.path.basename(sf)))
        n += 1
    placed[prefix] = (dest_dir, n)

for p in prefixes:
    files = glob.glob(os.path.join(gen_root, "aurabuyfix", p + ".smali")) + glob.glob(os.path.join(gen_root, "aurabuyfix", p + "$*.smali"))
    place_group(p, "aurabuyfix", files)
    assert placed[p][1] == len(files)

place_group("SearchLock", "", sl_files)

for k, (d, n) in sorted(placed.items()):
    print("placed", k, "->", d, n, "files")

# Mirror Java sources into repo patch_src
PSRC = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo\patch_src\src"
for j in ["UiTextScale.java", "DesignTokens.java", "UpdateDownloader.java", "UpdateFileProvider.java", "GhUpdater.java", "CheckUpdateUi.java", "PlaylistLocate.java"]:
    shutil.copyfile(os.path.join(WORK, "src", "aurabuyfix", j), os.path.join(PSRC, "aurabuyfix", j))
shutil.copyfile(os.path.join(WORK, "src", "aurabuyfix", "SearchLock.java"), os.path.join(PSRC, "SearchLock.java"))
print("patch_src mirrored OK")
