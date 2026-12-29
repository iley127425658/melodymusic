# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess, zipfile, hashlib, time
from pathlib import Path

t0 = time.time()
work = Path(r"D:\melody_final_work\singfix_v3")
DEC = work / "dec_clean"
dist = work / "dist"
dist.mkdir(parents=True, exist_ok=True)
bdir = work / "v401_build"
shutil.rmtree(str(bdir), ignore_errors=True)
bdir.mkdir(parents=True, exist_ok=True)

jdk_bin = Path(r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin")
java_bin = str(jdk_bin / "java.exe")
apktool_jar = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"
bt = Path(r"D:\melody_final_work\tools\bt_extract\android-15")
keystore = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\AliveSmusic_debug.keystore"

env = os.environ.copy()
env["JAVA_HOME"] = str(jdk_bin.parent)
env["PATH"] = str(jdk_bin) + os.pathsep + env.get("PATH", "")

def run(args, check=True):
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
    if check and r.returncode != 0:
        print("CMD FAILED:", args, flush=True)
        print(r.stdout[-4000:], flush=True); print(r.stderr[-4000:], flush=True)
        raise RuntimeError("rc=" + str(r.returncode))
    return r

def build_and_sign(out_unsigned, out_aligned, out_signed):
    print("apktool b ->", out_unsigned, flush=True)
    run([java_bin, "-jar", apktool_jar, "b", str(DEC), "-o", str(out_unsigned)])
    print("zipalign...", flush=True)
    run([bt / "zipalign.exe", "-f", "-p", "4", str(out_unsigned), str(out_aligned)])
    print("sign...", flush=True)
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

# ---- 1. Main build ----
m_unsigned, m_aligned, m_signed = bdir / "main_unsigned.apk", bdir / "main_aligned.apk", dist / "MelodyMusicV4.0.1-qq.apk"
build_and_sign(m_unsigned, m_aligned, m_signed)
r = run([bt / "aapt.exe", "dump", "badging", str(m_signed)])
print("MAIN BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.tencent.qqmusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.0.1-qq'" in r.stdout and "label='QQ音乐'" in r.stdout
shutil.copyfile(str(m_signed), str(work / "main_signed.apk"))

# ---- 2. Coexist build ----
def p(rel): return DEC / rel
def read(rel): return io.open(str(p(rel)), encoding="utf-8", newline="").read().replace("\r\n", "\n")
def write(rel, txt): io.open(str(p(rel)), "w", encoding="utf-8", newline="\n").write(txt)

co_targets = [
    "AndroidManifest.xml", "apktool.yml", "smali/qm2.smali", "smali/jx2.smali",
    "smali/gk6.smali", "smali/pb6.smali", "smali/qo.smali", "smali/f53.smali",
    "smali/le0.smali", "smali_classes2/aurabuyfix/LikePl.smali",
    "smali_classes3/aurabuyfix/AppVer.smali", "smali_classes3/aurabuyfix/GhUpdater.smali",
]
orig_co_targets = list(co_targets)
for rel in list(co_targets):
    if not p(rel).exists() and rel.startswith("smali/"):
        found = list(DEC.glob("smali*/" + rel.split("/", 1)[1]))
        if found:
            co_targets[co_targets.index(rel)] = str(found[0].relative_to(DEC)).replace("\\", "/")
            print("relocated", rel, "->", co_targets[-1], flush=True)
missing = [r for r in co_targets if not p(r).exists()]
if missing: raise RuntimeError("missing coexist targets: " + str(missing))

snap_dir = bdir / "coexist_snap"
snap_dir.mkdir(exist_ok=True)
for rel in co_targets:
    shutil.copy2(str(p(rel)), str(snap_dir / rel.replace("/", "__")))

co_unsigned, co_aligned, co_signed = bdir / "coexist_unsigned.apk", bdir / "coexist_aligned.apk", dist / "MelodyMusicV4.0.1-coexist.apk"
try:
    m = read("AndroidManifest.xml")
    assert 'package="com.tencent.qqmusic"' in m
    m2 = m.replace("com.tencent.qqmusic", "com.melodymusic")
    assert m2.count('android:label="QQ音乐"') == 1
    m2 = m2.replace('android:label="QQ音乐"', 'android:label="Melody Music"', 1)
    write("AndroidManifest.xml", m2)

    y = read("apktool.yml")
    assert "versionName: V4.0.1-qq" in y
    y = y.replace("versionName: V4.0.1-qq", "versionName: V4.0.1")
    if "renameManifestPackage: null" in y:
        y = y.replace("renameManifestPackage: null", "renameManifestPackage: com.melodymusic")
    write("apktool.yml", y)

    rules = [
        ("smali/qm2.smali", '"V4.0.1-qq"', '"V4.0.1"'),
        ("smali/jx2.smali", '"\\uff1aV4.0.1-qq"', '"\\uff1aV4.0.1"'),
        ("smali/gk6.smali", '"V4.0.1-qq"', '"V4.0.1"'),
        ("smali/pb6.smali", '"V4.0.1-qq"', '"V4.0.1"'),
        ("smali/qo.smali", 'Version: V4.0.1-qq (3000206)', 'Version: V4.0.1 (3000206)'),
        ("smali/f53.smali", '"AuraPlayer/V4.0.1-qq"', '"AuraPlayer/V4.0.1"'),
        ("smali_classes3/aurabuyfix/AppVer.smali", '"V4.0.1-qq"', '"V4.0.1"'),
        ("smali_classes3/aurabuyfix/GhUpdater.smali", '"V4.0.1-qq"', '"V4.0.1"'),
        ("smali/le0.smali", "android.resource://com.tencent.qqmusic/2131165357", "android.resource://com.melodymusic/2131165357"),
        ("smali_classes2/aurabuyfix/LikePl.smali", "android.resource://com.tencent.qqmusic/2131165357", "android.resource://com.melodymusic/2131165357"),
    ]
    for rel, old, new in rules:
        r2 = co_targets[orig_co_targets.index(rel)]
        t = read(r2)
        c = t.count(old)
        print("rule count", r2, repr(old), "=", c, flush=True)
        if c >= 1: write(r2, t.replace(old, new))

    build_and_sign(co_unsigned, co_aligned, co_signed)
finally:
    for rel in co_targets:
        shutil.copy2(str(snap_dir / rel.replace("/", "__")), str(p(rel)))
    assert 'package="com.tencent.qqmusic"' in read("AndroidManifest.xml")
    assert "versionName: V4.0.1-qq" in read("apktool.yml")
    print("Main tree restored & verified", flush=True)

r = run([bt / "aapt.exe", "dump", "badging", str(co_signed)])
print("COEXIST BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.melodymusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.0.1'" in r.stdout and "label='Melody Music'" in r.stdout

# ---- 3. DEX dump & audit both ----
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
    all_txt = "\n".join(io.open(f, encoding="utf-8", errors="ignore").read() for f in ddir.glob("classes*.dex.txt"))
    # No leftover floating pill class
    assert "Laurabuyfix/AmbientPlayerEntry;" not in all_txt, label + " still references AmbientPlayerEntry"
    for cls in ["LoginRelayActivity", "AmbientSheet", "PlayerMode", "TrafficSaver", "ModelIdleGuard", "MemGuard", "AmbientBlockHelper", "UpstreamHubClean", "HubDialogs", "SfxSettingsPage"]:
        assert ("Laurabuyfix/" + cls) in all_txt, label + " missing class " + cls
    assert "renderAmbientRow" in all_txt, label + " missing renderAmbientRow"
    assert "onChannelInitFailed" in all_txt and "tickMemoryPressure" in all_txt and "attachVizView" in all_txt
    # Old jargon strings must be gone from DEX
    for bad in ["听歌海报模板（#6）", "本地收藏（#7）", "128 条 LRU 元数据", "官方 vkey 未返回流地址"]:
        assert bad not in all_txt, label + " still contains jargon " + bad
    assert "三平台登录状态" in all_txt and "伴听氛围声" in all_txt
    assert "appendItems" in all_txt and "SoundWave" in all_txt
    for req in ["音频淡入淡出", "歌曲响度统一", "防爆音削波保护"]:
        assert req in all_txt, label + " missing new sfx string " + req
    # Verify patched rp.smali hook is present in compiled DEX
    assert "Laurabuyfix/SfxSettingsPage" in all_txt and "appendItems" in all_txt, label + " missing rp hook call to appendItems"
    assert "V4.0.1" in all_txt, label + " missing V4.0.1 version string"
    if label == "main":
        assert "V4.0.1-qq" in all_txt, label + " missing V4.0.1-qq"
    print(label + " DEX audit PASSED", flush=True)

for fn in (m_signed, co_signed):
    print("DELIVERABLE:", fn, fn.stat().st_size, "SHA256:", hashlib.sha256(fn.read_bytes()).hexdigest(), flush=True)
print("ALL BUILDS & AUDITS COMPLETE in %.1fs" % (time.time() - t0), flush=True)
