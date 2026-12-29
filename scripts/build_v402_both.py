# -*- coding: utf-8 -*-
"""Build and verify MelodyMusic V4.0.2 main + coexist APKs (pure v3 signature, versionCode 3000206).

Requires an apktool-decompiled main tree already patched to V4.0.2-qq (apply
scripts/patches/apply_v402_smali.py to a V4.0.1 tree first).

Optional environment variables (defaults match the Windows build workstation):
    MELODY_WORK        (default D:\melody_final_work\singfix_v3)
    MELODY_DEC         (default <MELODY_WORK>\dec_clean)
    MELODY_OUT         (default <MELODY_WORK>\dist)
    MELODY_BUILD_TMP   (default <MELODY_WORK>\v402_build)
    MELODY_JDK_BIN     (default D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin)
    MELODY_APKTOOL_JAR (default D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar)
    MELODY_BT_DIR      (default D:\melody_final_work\tools\bt_extract\android-15)
    MELODY_KEYSTORE    (default D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\AliveSmusic_debug.keystore)
"""
import hashlib
import io
import os
import re
import shutil
import subprocess
import time
import zipfile
from pathlib import Path

t0 = time.time()
work = Path(os.environ.get("MELODY_WORK", r"D:\melody_final_work\singfix_v3"))
DEC = Path(os.environ.get("MELODY_DEC", str(work / "dec_clean")))
dist = Path(os.environ.get("MELODY_OUT", str(work / "dist")))
dist.mkdir(parents=True, exist_ok=True)
bdir = Path(os.environ.get("MELODY_BUILD_TMP", str(work / "v402_build")))
shutil.rmtree(str(bdir), ignore_errors=True)
bdir.mkdir(parents=True, exist_ok=True)

jdk_bin = Path(os.environ.get("MELODY_JDK_BIN", r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin"))
java_bin = str(jdk_bin / "java.exe")
apktool_jar = os.environ.get("MELODY_APKTOOL_JAR", r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar")
bt = Path(os.environ.get("MELODY_BT_DIR", r"D:\melody_final_work\tools\bt_extract\android-15"))
keystore = os.environ.get("MELODY_KEYSTORE", r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\AliveSmusic_debug.keystore")

env = os.environ.copy()
env["JAVA_HOME"] = str(jdk_bin.parent)
env["PATH"] = str(jdk_bin) + os.pathsep + env.get("PATH", "")


def run(args, check=True):
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True, text=True,
                       encoding="utf-8", errors="replace")
    if check and r.returncode != 0:
        print("CMD FAILED:", args, flush=True)
        print("STDOUT:", r.stdout[-4000:], flush=True)
        print("STDERR:", r.stderr[-4000:], flush=True)
        raise RuntimeError("rc=" + str(r.returncode))
    return r


def build_and_sign(out_unsigned, out_aligned, out_signed):
    print("apktool b ->", out_unsigned, flush=True)
    run([java_bin, "-jar", apktool_jar, "b", str(DEC), "-o", str(out_unsigned)])
    run([bt / "zipalign.exe", "-f", "-p", "4", str(out_unsigned), str(out_aligned)])
    run([java_bin, "-jar", bt / "lib" / "apksigner.jar", "sign", "--ks", keystore,
         "--ks-pass", "pass:android", "--key-pass", "pass:android", "--ks-key-alias", "androiddebugkey",
         "--v1-signing-enabled", "false", "--v2-signing-enabled", "false", "--v3-signing-enabled", "true",
         "--out", str(out_signed), str(out_aligned)])
    vout = run([java_bin, "-jar", bt / "lib" / "apksigner.jar", "verify", "-v", "--print-certs", str(out_signed)]).stdout
    assert "Verified using v1 scheme (JAR signing): false" in vout
    assert "Verified using v2 scheme (APK Signature Scheme v2): false" in vout
    assert "Verified using v3 scheme (APK Signature Scheme v3): true" in vout
    assert "d953004aaae925b2f3117fa6823c2f0607a92a46b4a9b8bb65dc3ee4626b3b36" in vout
    print("Signed & cert verified:", out_signed, flush=True)


def p(rel):
    return DEC / rel


def read(rel):
    return io.open(str(p(rel)), encoding="utf-8", newline="").read().replace("\r\n", "\n")


def write(rel, txt):
    io.open(str(p(rel)), "w", encoding="utf-8", newline="\n").write(txt)


assert "versionName: V4.0.2-qq" in read("apktool.yml"), "main tree versionName must be V4.0.2-qq"
assert 'package="com.tencent.qqmusic"' in read("AndroidManifest.xml")

ver_resolved = []
for rel in ["smali/qm2.smali", "smali/jx2.smali", "smali/gk6.smali", "smali/pb6.smali",
            "smali/qo.smali", "smali/f53.smali", "smali_classes3/aurabuyfix/AppVer.smali",
            "smali_classes3/aurabuyfix/GhUpdater.smali"]:
    if not p(rel).exists():
        hits = list(DEC.glob("smali*/" + rel.split("/", 1)[1]))
        assert len(hits) == 1, (rel, hits)
        rel = str(hits[0].relative_to(DEC)).replace("\\", "/")
    assert "V4.0.2-qq" in read(rel), rel + " missing V4.0.2-qq"
    ver_resolved.append(rel)

# ---- 1. Main ----
m_signed = dist / "MelodyMusicV4.0.2-qq.apk"
if m_signed.exists():
    m_signed.unlink()
build_and_sign(bdir / "main_unsigned.apk", bdir / "main_aligned.apk", m_signed)
r = run([bt / "aapt.exe", "dump", "badging", str(m_signed)])
print("MAIN BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.tencent.qqmusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.0.2-qq'" in r.stdout and "label='QQ音乐'" in r.stdout

# ---- 2. Coexist ----
co_extra = []
for fn in ["le0.smali", "LikePl.smali"]:
    hits = list(DEC.glob("smali*/" + fn)) + list(DEC.glob("smali*/aurabuyfix/" + fn))
    hits = list(dict.fromkeys(hits))
    assert len(hits) == 1, (fn, hits)
    co_extra.append(str(hits[0].relative_to(DEC)).replace("\\", "/"))
resolved_targets = ["AndroidManifest.xml", "apktool.yml"] + ver_resolved + co_extra

snap_dir = bdir / "coexist_snap"
snap_dir.mkdir(exist_ok=True)
for rel in resolved_targets:
    shutil.copy2(str(p(rel)), str(snap_dir / rel.replace("/", "__")))

co_signed = dist / "MelodyMusicV4.0.2-coexist.apk"
if co_signed.exists():
    co_signed.unlink()
try:
    m = read("AndroidManifest.xml")
    m2 = m.replace("com.tencent.qqmusic", "com.melodymusic")
    assert m2.count('android:label="QQ音乐"') == 1
    m2 = m2.replace('android:label="QQ音乐"', 'android:label="Melody Music"', 1)
    write("AndroidManifest.xml", m2)

    y = read("apktool.yml").replace("versionName: V4.0.2-qq", "versionName: V4.0.2")
    if "renameManifestPackage: null" in y:
        y = y.replace("renameManifestPackage: null", "renameManifestPackage: com.melodymusic")
    write("apktool.yml", y)

    for rel in ver_resolved:
        t = read(rel)
        t2 = t.replace("V4.0.2-qq", "V4.0.2")
        if t2 != t:
            write(rel, t2)
    for rel in co_extra:
        t = read(rel)
        if "android.resource://com.tencent.qqmusic/2131165357" in t:
            write(rel, t.replace("android.resource://com.tencent.qqmusic/2131165357", "android.resource://com.melodymusic/2131165357"))

    build_and_sign(bdir / "coexist_unsigned.apk", bdir / "coexist_aligned.apk", co_signed)
finally:
    for rel in resolved_targets:
        shutil.copy2(str(snap_dir / rel.replace("/", "__")), str(p(rel)))
    assert 'package="com.tencent.qqmusic"' in read("AndroidManifest.xml")
    assert "versionName: V4.0.2-qq" in read("apktool.yml")
    print("Main tree restored & verified V4.0.2-qq", flush=True)

r = run([bt / "aapt.exe", "dump", "badging", str(co_signed)])
print("COEXIST BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.melodymusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.0.2'" in r.stdout and "label='Melody Music'" in r.stdout

# ---- 3. DEX audit ----
for label, apk in (("main", m_signed), ("co", co_signed)):
    ddir = bdir / ("dex_" + label)
    ddir.mkdir(exist_ok=True)
    with zipfile.ZipFile(str(apk)) as z:
        for n in z.namelist():
            if re.match(r"^classes\d*\.dex$", n):
                dp = ddir / n
                dp.write_bytes(z.read(n))
                with open(str(dp) + ".txt", "w", encoding="utf-8") as fout:
                    subprocess.run([str(bt / "dexdump.exe"), "-d", str(dp)], stdout=fout, check=True, env=env)
    all_txt = "\n".join(io.open(f, encoding="utf-8", errors="ignore").read() for f in sorted(ddir.glob("classes*.dex.txt")))
    for cls in ["LoginHealth", "CutSpeed", "PlaySession", "MetaSync", "AuraMixV3", "NativeUi",
                "UpstreamHubClean", "GhUpdater", "CheckUpdateUi", "AutoResume", "AuraToggles", "CoverOverlay"]:
        assert all_txt.count("Class descriptor  : 'Laurabuyfix/" + cls + ";'") == 1, cls
    for gone in ["Laurabuyfix/QueueTools", "CoverOverlay$CoverView", "CoverOverlay$TransitionState",
                 "allowMove", "onPlayState", "isRandomMaskOn", "random_cover_mask",
                 "当前播放队列管理", "切歌与起播耗时统计", "随机模式取色封面遮罩", "音量条显示位置", "V4.0.1-qq"]:
        assert gone not in all_txt, (label, gone)
    for req in ["登录健康与异常记录", "智能混音增强算法", "切歌预热与队列加速", "伴听氛围声", "人声伴奏分离"]:
        assert req in all_txt, (label, req)
    print(label + " DEX audit PASSED", flush=True)

for apk in (m_signed, co_signed):
    print("SHA256:", hashlib.sha256(apk.read_bytes()).hexdigest(), apk, flush=True)
print("ALL V4.0.2 BUILDS PASSED in %.1fs" % (time.time() - t0), flush=True)
