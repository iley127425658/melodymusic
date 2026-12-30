# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess, zipfile, hashlib, time, json
from pathlib import Path

t0 = time.time()
work = Path(r"D:\melody_final_work\singfix_v3")
DEC = work / "dec_clean"
out_dir = Path(r"D:\melody_final_work\b3_work\dist_b3")
out_dir.mkdir(parents=True, exist_ok=True)
for f in out_dir.glob("*.apk"):
    f.unlink()
bdir = Path(r"D:\melody_final_work\b3_work\build_tree")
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
        print("STDOUT:", r.stdout[-8000:], flush=True)
        print("STDERR:", r.stderr[-8000:], flush=True)
        raise RuntimeError("rc=" + str(r.returncode))
    return r


def build_and_sign(out_unsigned, out_aligned, out_signed):
    shutil.rmtree(str(DEC / "build"), ignore_errors=True)
    print("apktool b ->", out_unsigned.name, flush=True)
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
    print("Signed & cert verified:", out_signed.name, flush=True)


def p(rel): return DEC / rel
def read(rel): return io.open(str(p(rel)), encoding="utf-8", newline="").read().replace("\r\n", "\n")
def write(rel, txt): io.open(str(p(rel)), "w", encoding="utf-8", newline="\n").write(txt)


y = read("apktool.yml")
assert "versionName: V4.1.0-qq" in y
assert "versionCode: 3000206" in y
mf0 = read("AndroidManifest.xml")
assert 'package="com.tencent.qqmusic"' in mf0
assert "com.tencent.qqmusic.aurafiles" in mf0
assert "aurabuyfix.UpdateFileProvider" in mf0
assert mf0.count('android:label="QQ音乐"') == 3
assert mf0.count("android.intent.category.LAUNCHER") == 2
assert "btm.m.auraplayer.LauncherDefault" in mf0 and "btm.m.auraplayer.LauncherDark" in mf0
assert (DEC / "res/xml/aurabuy_update_paths.xml").exists()

ver_smali_names = ["qm2.smali", "jx2.smali", "gk6.smali", "pb6.smali", "qo.smali", "f53.smali", "AppVer.smali", "GhUpdater.smali"]
ver_resolved = []
for fn in ver_smali_names:
    hits = [s for s in DEC.glob("smali*/" + fn)] + [s for s in DEC.glob("smali*/aurabuyfix/" + fn)]
    hits = list(dict.fromkeys(hits))
    assert len(hits) == 1, (fn, hits)
    rel = str(hits[0].relative_to(DEC)).replace("\\", "/")
    assert "V4.1.0-qq" in read(rel) or fn == "GhUpdater.smali"
    ver_resolved.append(rel)

# ---- Build Main ----
m_unsigned, m_aligned = bdir / "main_unsigned.apk", bdir / "main_aligned.apk"
m_signed = out_dir / "MelodyMusicV4.1.0-b3-qq.apk"
build_and_sign(m_unsigned, m_aligned, m_signed)
r = run([bt / "aapt.exe", "dump", "badging", str(m_signed)])
print("MAIN BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.tencent.qqmusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.1.0-qq'" in r.stdout and "label='QQ音乐'" in r.stdout

# ---- Coexist overlay ----
co_rel_files = ["AndroidManifest.xml", "apktool.yml"] + ver_resolved
snap_dir = bdir / "coexist_snap"
snap_dir.mkdir(exist_ok=True)
for rel in co_rel_files:
    sp = snap_dir / rel.replace("/", "__")
    sp.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(str(p(rel)), str(sp))

co_unsigned, co_aligned = bdir / "coexist_unsigned.apk", bdir / "coexist_aligned.apk"
co_signed = out_dir / "MelodyMusicV4.1.0-b3-coexist.apk"
try:
    m = read("AndroidManifest.xml")
    m2 = m.replace("com.tencent.qqmusic", "com.melodymusic")
    assert m2.count('android:label="QQ音乐"') == 3
    m2 = m2.replace('android:label="QQ音乐"', 'android:label="Melody Music"')
    assert m2.count('android:label="Melody Music"') == 3
    assert "com.melodymusic.aurafiles" in m2 and "com.tencent.qqmusic.aurafiles" not in m2
    assert 'targetActivity="btm.m.auraplayer.MainActivity"' in m2
    write("AndroidManifest.xml", m2)

    y = read("apktool.yml")
    y = y.replace("versionName: V4.1.0-qq", "versionName: V4.1.0")
    if "renameManifestPackage: null" in y:
        y = y.replace("renameManifestPackage: null", "renameManifestPackage: com.melodymusic")
    write("apktool.yml", y)

    for rel in ver_resolved:
        t = read(rel)
        t2 = t.replace("V4.1.0-qq", "V4.1.0")
        if t2 != t: write(rel, t2)
    build_and_sign(co_unsigned, co_aligned, co_signed)
finally:
    for rel in co_rel_files:
        shutil.copy2(str(snap_dir / rel.replace("/", "__")), str(p(rel)))
    assert 'package="com.tencent.qqmusic"' in read("AndroidManifest.xml")
    assert "versionName: V4.1.0-qq" in read("apktool.yml")
    print("Main tree restored & verified V4.1.0-qq", flush=True)

r = run([bt / "aapt.exe", "dump", "badging", str(co_signed)])
print("COEXIST BADGING:", r.stdout.splitlines()[0], flush=True)
assert "name='com.melodymusic'" in r.stdout and "versionCode='3000206'" in r.stdout and "versionName='V4.1.0'" in r.stdout and "label='Melody Music'" in r.stdout

hashes = {}
for label, fn in (("main", m_signed), ("co", co_signed)):
    with zipfile.ZipFile(str(fn)) as z:
        joined = b"\n".join(z.read(n) for n in sorted(z.namelist()) if re.match(r"^classes\d*\.dex$", n))
        assert b"Laurabuyfix/UniFav;" in joined
        assert b"Laurabuyfix/PrivateRadio;" in joined and b"LPrRadioLambda;" in joined
        assert b"Laurabuyfix/KugouSessionKeeper;" in joined and b"onExternalPlayStart" in joined and b"onServerStartCheck" in joined
        for res_name in ["radio_glow.webp", "radio_vinyl.webp", "radio_ic.webp", "radio_play.webp", "radio_pause.webp"]:
            assert "res/drawable-nodpi/" + res_name in z.namelist(), (fn, res_name)
        assert b"Laurabuyfix/IconSwitch;" in joined
        assert b"Laurabuyfix/UniFavPerf;" in joined and b"Laurabuyfix/UniFavBadgeOpt;" in joined
        assert b"Laurabuyfix/PlaybackQueueOpt;" in joined and b"Laurabuyfix/IntroDotsOpt;" in joined
        if label == "main":
            assert b"V4.1.0-qq" in joined
        else:
            assert b"V4.1.0-qq" not in joined
    sha = hashlib.sha256(fn.read_bytes()).hexdigest()
    hashes[fn.name] = sha
    print("DELIVERABLE:", fn, fn.stat().st_size, "SHA256:", sha, flush=True)
json.dump(hashes, io.open(str(out_dir / "sha256.json"), "w", encoding="utf-8"), indent=2)
print("ALL B3 BUILDS COMPLETE in %.1fs" % (time.time() - t0), flush=True)
