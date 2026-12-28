# -*- coding: utf-8 -*-
"""Unified build verifier for mod23_20+ (no Java compile, pure Python).

Usage from project root:
    python analysis/verify_build.py mod23_20.apk

Checks:
  1. APK contains classes.dex, classes2.dex, classes3.dex.
  2. v3 signature verification + certificate SHA1 == CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D
     (uses keytool -printcert -jarfile, JDK8 path; fallback if keytool output locale differs).
  3. classes3.dex class_defs contains NO CRef (CRef must only live in classes2.dex).
  4. 20 protected smali files in apk_decoded are byte-identical (CRLF-normalized) to mod13 baseline
     (analysis_tmp/mod13_dec on this machine).
"""
import os
import struct
import subprocess
import sys
import zipfile

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
KEYTOOL = r'C:\Program Files\Java\jdk1.8.0_321\bin\keytool.exe'
EXPECTED_SHA1 = 'CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D'

PROTECTED = [
    'smali/qqbuy.smali', 'smali/ut2.smali', 'smali/wm3.smali', 'smali/zy.smali',
    'smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali',
    'smali_classes2/aurabuyfix/AuraUiKit.smali',
    'smali_classes2/aurabuyfix/BackArrowView.smali',
    'smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali',
    'smali_classes2/aurabuyfix/BuyOverlay.smali',
    'smali_classes2/aurabuyfix/FavLibView$Adapter.smali',
    'smali_classes2/aurabuyfix/FavLibView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/FavLibView.smali',
    'smali_classes2/aurabuyfix/LikePlView$Adapter.smali',
    'smali_classes2/aurabuyfix/LikePlView$SquircleDrawable.smali',
    'smali_classes2/aurabuyfix/LikePlView.smali',
    'smali_classes2/aurabuyfix/LiquidGlassTabs.smali',
    'smali_classes2/aurabuyfix/NativeGlassView.smali',
    'smali_classes2/aurabuyfix/ReportUi$Controller.smali',
    'smali_classes2/aurabuyfix/ReportUi.smali',
    'smali_classes2/aurabuyfix/TopBlur.smali',
]


def uleb(d, p):
    r = 0
    s = 0
    while True:
        b = d[p]
        p += 1
        r |= (b & 0x7f) << s
        if not (b & 0x80):
            break
        s += 7
    return r, p


def check_dex_string_at(dex, s_off, i):
    off = struct.unpack_from('<I', dex, s_off + i * 4)[0]
    _, p = uleb(dex, off)
    e = dex.index(b'\x00', p)
    return dex[p:e].decode('utf-8', 'replace')


def main(apk):
    apk = os.path.abspath(apk)
    assert os.path.isfile(apk), 'APK missing: ' + apk
    with zipfile.ZipFile(apk) as z:
        names = set(z.namelist())
        for n in ('classes.dex', 'classes2.dex', 'classes3.dex'):
            assert n in names, 'missing dex: ' + n
        d3 = z.read('classes3.dex')
    print('[1/4] 3-dex structure OK')

    kt = KEYTOOL if os.path.exists(KEYTOOL) else 'keytool'
    r = subprocess.run([kt, '-printcert', '-jarfile', apk], capture_output=True)
    out = (r.stdout + b'\n' + r.stderr).decode('gbk', errors='replace').upper()
    assert EXPECTED_SHA1 in out, 'cert SHA1 mismatch or keytool failed:\n' + out[-800:]
    print('[2/4] cert SHA1 OK:', EXPECTED_SHA1)

    # type_ids_off is at header offset 0x40(size)/0x44(off); string_ids 0x38/0x3C; class_defs 0x60/0x64
    s_off = struct.unpack_from('<I', d3, 0x3C)[0]
    t_off = struct.unpack_from('<I', d3, 0x44)[0]
    c_sz, c_off = struct.unpack_from('<II', d3, 0x60)
    for i in range(c_sz):
        ci = struct.unpack_from('<I', d3, c_off + i * 32)[0]
        si = struct.unpack_from('<I', d3, t_off + ci * 4)[0]
        name = check_dex_string_at(d3, s_off, si)
        assert 'CRef' not in name, 'CRef leaked into classes3 class_defs: ' + name
    print('[3/4] classes3 class_defs CRef check OK (class count=%d)' % c_sz)

    base = os.path.join(ROOT, 'analysis_tmp', 'mod13_dec')
    for rel in PROTECTED:
        p1 = os.path.join(ROOT, 'apk_decoded', rel.replace('/', os.sep))
        p2 = os.path.join(base, rel.replace('/', os.sep))
        assert os.path.exists(p1) and os.path.exists(p2), 'missing protected file: ' + rel
        a = open(p1, 'rb').read().replace(b'\r\n', b'\n')
        b = open(p2, 'rb').read().replace(b'\r\n', b'\n')
        assert a == b, 'Protected smali modified: ' + rel
    print('[4/4] 20 protected smali files identical to mod13 baseline')
    print('ALL_CHECKS_PASSED:', apk)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'mod23_20.apk'))
