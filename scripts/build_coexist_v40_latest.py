import os, io, re, subprocess, zipfile, shutil, time, hashlib

w = r"D:\melody_final_work\singfix_v3"
work = r"D:\melody_final_work\reb_fix"
DEC = os.path.join(w, "dec_clean")
serial = "3B162800GX700000"
java_home = r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2"
java_bin = java_home + r"\bin\java.exe"
env = os.environ.copy()
env["JAVA_HOME"] = java_home
env["PATH"] = java_home + r"\bin;" + env["PATH"]

apktool = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"
bt = r"D:\melody_final_work\tools\bt_extract\android-15"
keystore = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\AliveSmusic_debug.keystore"

def run(cmd, timeout=300):
    rr = subprocess.run([str(c) for c in cmd], env=env, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=timeout)
    if rr.returncode != 0:
        print("CMD FAILED:", cmd)
        print(rr.stdout[-3000:])
        print(rr.stderr[-3000:])
        raise RuntimeError("command failed rc=" + str(rr.returncode))
    return rr.stdout + rr.stderr

def adb_shell(cmd, timeout=240):
    r = subprocess.run(["adb", "-s", serial, "shell", cmd], capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=timeout)
    return r.stdout + r.stderr

def p(rel): return os.path.join(DEC, rel)
def read(rel): return io.open(p(rel), encoding="utf-8", newline="").read().replace("\r\n", "\n")
def write(rel, txt): io.open(p(rel), "w", encoding="utf-8", newline="\n").write(txt)

co_targets = [
    "AndroidManifest.xml", "apktool.yml", "smali/qm2.smali", "smali/jx2.smali",
    "smali/gk6.smali", "smali/pb6.smali", "smali/qo.smali", "smali/f53.smali",
    "smali/le0.smali", "smali_classes2/aurabuyfix/LikePl.smali",
]
orig_co_targets = list(co_targets)
for idx, rel in enumerate(list(co_targets)):
    if not os.path.exists(p(rel)) and rel.startswith("smali/"):
        import glob
        found = glob.glob(os.path.join(DEC, "smali*", rel.split("/", 1)[1]))
        assert found, "cannot locate " + rel
        co_targets[idx] = os.path.relpath(found[0], DEC).replace("\\", "/")
        print("relocated", rel, "->", co_targets[idx])

bak_dir = os.path.join(work, "bak_coexist_before_latest_" + time.strftime("%Y%m%d_%H%M%S"))
os.makedirs(bak_dir, exist_ok=True)
snap = {}
for rel in co_targets:
    snap[rel] = open(p(rel), "rb").read()
    open(os.path.join(bak_dir, rel.replace("/", "__")), "wb").write(snap[rel])
print("Backed up coexist target files to", bak_dir)

co_unsigned = os.path.join(w, "coexist_latest_unsigned.apk")
co_aligned = os.path.join(w, "coexist_latest_aligned.apk")
co_signed = os.path.join(w, "coexist_latest_signed.apk")

try:
    m = read("AndroidManifest.xml")
    assert 'package="com.tencent.qqmusic"' in m
    m2 = m.replace("com.tencent.qqmusic", "com.melodymusic")
    assert m2.count('android:label="QQ音乐"') == 1
    m2 = m2.replace('android:label="QQ音乐"', 'android:label="Melody Music"', 1)
    if 'android:versionName="V4.0.0-qq"' in m2:
        m2 = m2.replace('android:versionName="V4.0.0-qq"', 'android:versionName="V4.0.0"')
    write("AndroidManifest.xml", m2)

    y = read("apktool.yml")
    assert "versionName: V4.0.0-qq" in y
    y = y.replace("versionName: V4.0.0-qq", "versionName: V4.0.0")
    if "renameManifestPackage: null" in y:
        y = y.replace("renameManifestPackage: null", "renameManifestPackage: com.melodymusic")
    write("apktool.yml", y)

    rules = [
        ("smali/qm2.smali", '"V4.0.0-qq"', '"V4.0.0"'),
        ("smali/jx2.smali", '"\\uff1aV4.0.0-qq"', '"\\uff1aV4.0.0"'),
        ("smali/gk6.smali", '"V4.0.0-qq"', '"V4.0.0"'),
        ("smali/pb6.smali", '"V4.0.0-qq"', '"V4.0.0"'),
        ("smali/qo.smali", "Version: V4.0.0-qq (3000206)", "Version: V4.0.0 (3000206)"),
        ("smali/f53.smali", '"AuraPlayer/V4.0.0-qq"', '"AuraPlayer/V4.0.0"'),
        ("smali/le0.smali", "android.resource://com.tencent.qqmusic/2131165357", "android.resource://com.melodymusic/2131165357"),
        ("smali_classes2/aurabuyfix/LikePl.smali", "android.resource://com.tencent.qqmusic/2131165357", "android.resource://com.melodymusic/2131165357"),
    ]
    for rel, old, new in rules:
        r2 = co_targets[orig_co_targets.index(rel)]
        t = read(r2)
        c = t.count(old)
        print("coexist rule count", r2, repr(old), "=", c)
        assert c >= 1, f"coexist rule anchor missing for {r2}: {c}"
        write(r2, t.replace(old, new))

    run([java_bin, "-jar", apktool, "b", DEC, "-o", co_unsigned], timeout=360)
    run([bt + r"\zipalign.exe", "-f", "-p", "4", co_unsigned, co_aligned])
    run([java_bin, "-jar", bt + r"\lib\apksigner.jar", "sign", "--ks", keystore,
         "--ks-pass", "pass:android", "--key-pass", "pass:android", "--ks-key-alias", "androiddebugkey",
         "--v1-signing-enabled=false", "--v2-signing-enabled=false", "--v3-signing-enabled=true",
         "--out", co_signed, co_aligned])
    vout = run([java_bin, "-jar", bt + r"\lib\apksigner.jar", "verify", "-v", "--print-certs", co_signed])
    assert "Verified using v1 scheme (JAR signing): false" in vout
    assert "Verified using v2 scheme (APK Signature Scheme v2): false" in vout
    assert "Verified using v3 scheme (APK Signature Scheme v3): true" in vout
    assert "d953004aaae925b2f3117fa6823c2f0607a92a46b4a9b8bb65dc3ee4626b3b36" in vout, vout
    print("Coexist v3 pure signature & cert SHA-256 verified")
finally:
    for rel in co_targets:
        open(p(rel), "wb").write(snap[rel])
    assert 'package="com.tencent.qqmusic"' in read("AndroidManifest.xml")
    assert "versionName: V4.0.0-qq" in read("apktool.yml")
    print("Main dec_clean tree restored byte-for-byte")

bad_co = run([bt + r"\aapt.exe", "dump", "badging", co_signed])
print("Coexist badging:", bad_co.splitlines()[0])
assert "name='com.melodymusic'" in bad_co and "versionCode='3000206'" in bad_co and "versionName='V4.0.0'" in bad_co
assert "label='Melody Music'" in bad_co
assert "versionName='V4.0.0-qq'" not in bad_co

# DEX byte checks + zn slider removal check
with zipfile.ZipFile(co_signed) as z:
    dex_blobs = {n: z.read(n) for n in z.namelist() if re.match(r"^classes\d*\.dex$", n)}
assert b"aurabuyfix/SmartSwapEngine" in dex_blobs["classes3.dex"]
assert b"outCarry" in dex_blobs["classes3.dex"] and b"aurabuyfix/MssSepGuard" in dex_blobs["classes3.dex"]
assert b"aurabuyfix/UpstreamHubClean" in dex_blobs["classes4.dex"] or any(b"aurabuyfix/UpstreamHubClean" in b for b in dex_blobs.values())
assert b"audio_usb_volume_offset_y" not in b"".join(dex_blobs.values()), "4 volume slider pref key still in DEX!"

# Check runEngineBlock still intact via classes2
work_chk = os.path.join(work, "audit_coex_latest")
os.makedirs(work_chk, exist_ok=True)
with open(os.path.join(work_chk, "classes2.dex"), "wb") as f:
    f.write(dex_blobs["classes2.dex"])
dt = run([bt + r"\dexdump.exe", "-d", os.path.join(work_chk, "classes2.dex")])
assert "runEngineBlock" in dt
print("Coexist DEX checks passed (SmartSwapEngine, Guard v4 outCarry, UpstreamHubClean, runEngineBlock, 4 sliders removed)")

# Strict ART verify on phone in isolated /data/local/tmp dir (NO install)
remote_dir = "/data/local/tmp/mm_art_strict_coexlatest"
adb_shell(f"rm -rf {remote_dir}; mkdir -p {remote_dir}/oat")
r = subprocess.run(["adb", "-s", serial, "push", co_signed, f"{remote_dir}/test.apk"], capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=120)
assert r.returncode == 0, r.stderr
now_ts = adb_shell("date +'%m-%d %H:%M:%S.000'").strip()
out = adb_shell(f"/apex/com.android.art/bin/dex2oat --dex-file={remote_dir}/test.apk --oat-file={remote_dir}/oat/test.oat --compiler-filter=speed --runtime-arg -Xverify:all 2>&1; echo EXIT=$?", timeout=300)
lg = subprocess.run(["adb", "-s", serial, "logcat", "-d", "-v", "threadtime", "-T", now_ts], capture_output=True, text=True, encoding="utf-8", errors="replace").stdout
adb_shell(f"rm -rf {remote_dir}")
rc = re.search(r"EXIT=(\d+)", out)
rc = rc.group(1) if rc else "?"
failed = [l for l in lg.splitlines() if "dex2oat" in l and "failed to verify:" in l and "adbd" not in l]
non_base = [l for l in failed if "ks0.d(" not in l]
print(f"Strict ART [coexlatest] EXIT={rc}, total failed={len(failed)}, non-baseline={len(non_base)}")
for l in failed:
    print("  FAIL:", l[:200])
assert rc == "0" and len(non_base) == 0

# Copy to dist & desktop (backup previous desktop coexist first)
dist_co = os.path.join(w, "dist", "MelodyMusicV4.0.0-coexist.apk")
shutil.copyfile(co_signed, dist_co)
desk_dir = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic"
desk_co = os.path.join(desk_dir, "MelodyMusicV4.0.0-coexist.apk")
bak_desk = os.path.join(desk_dir, "previous_apk_backup")
os.makedirs(bak_desk, exist_ok=True)
if os.path.exists(desk_co):
    old_dst = os.path.join(bak_desk, "MelodyMusicV4.0.0-coexist_before_latest_" + time.strftime("%Y%m%d_%H%M%S") + ".apk")
    shutil.copy2(desk_co, old_dst)
    print("Backed up old desktop coexist to", old_dst)
shutil.copyfile(co_signed, desk_co)
sha = hashlib.sha256(open(desk_co, "rb").read()).hexdigest()
print("COEXIST DONE. Desktop APK:", desk_co, "size=", os.path.getsize(desk_co), "sha256=", sha)