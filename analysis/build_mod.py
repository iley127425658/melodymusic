import os
import subprocess
import sys
import zipfile

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
APKTOOL = os.path.join(ROOT, 'tools', 'apktool.jar')
DECODED = os.path.join(ROOT, 'apk_decoded')
BUILD_DIR = os.path.join(ROOT, 'build_mod')
NEW_DEX = os.path.join(ROOT, 'patch_build', 'dex', 'classes.dex')
# Original signing key (PrivateKeyEntry present, alias androiddebugkey, pass android)
# Matches phone installed cert SHA1 CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D -> direct overwrite install works.
KS = os.path.join(ROOT, 'tools', 'AliveSmusic_debug.keystore')

def main(out_name):
    os.makedirs(BUILD_DIR, exist_ok=True)
    unsigned1 = os.path.join(BUILD_DIR, 'unsigned_apktool.apk')
    unsigned2 = os.path.join(BUILD_DIR, 'unsigned_merged.apk')
    final = os.path.join(BUILD_DIR, out_name)

    print('=== 1. apktool build ===')
    r = subprocess.run(['java', '-jar', APKTOOL, 'b', '-o', unsigned1, DECODED],
                       cwd=ROOT, capture_output=True, text=True)
    print(r.stdout)
    if r.returncode != 0:
        print(r.stderr)
        sys.exit(r.returncode)

    print('=== 2. inject classes3.dex ===')
    with zipfile.ZipFile(unsigned1, 'r') as zin, zipfile.ZipFile(unsigned2, 'w') as zout:
        for item in zin.infolist():
            if item.filename == 'classes3.dex':
                continue
            data = zin.read(item.filename)
            # keep original compression & metadata
            zi = zipfile.ZipInfo(item.filename, date_time=item.date_time)
            zi.compress_type = item.compress_type
            zi.external_attr = item.external_attr
            zi.internal_attr = item.internal_attr
            zi.create_system = item.create_system
            zout.writestr(zi, data)
        with open(NEW_DEX, 'rb') as f:
            zout.writestr('classes3.dex', f.read(), compress_type=zipfile.ZIP_DEFLATED)
    print('classes3.dex size:', os.path.getsize(NEW_DEX))

    print('=== 3. sign & verify with apksig ===')
    cp = os.path.join(ROOT, 'tools', 'apksig.jar') + ';' + os.path.join(ROOT, 'tools', 'signcli')
    r2 = subprocess.run(['java', '-cp', cp, 'SignApk', KS, 'android', 'androiddebugkey', 'android',
                         unsigned2, final], cwd=ROOT, capture_output=True, text=True)
    print(r2.stdout)
    if r2.returncode != 0:
        print(r2.stderr)
        sys.exit(r2.returncode)
    print('OUTPUT APK:', final, 'size MB:', round(os.path.getsize(final) / 1024 / 1024, 2))

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'AliveSmusic_mod1.apk')
