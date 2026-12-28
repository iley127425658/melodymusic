# -*- coding: utf-8 -*-
import os, sys, shutil, subprocess
ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks, build_mod
apply_diag_hooks.compile_java()
build_mod.main('mod23_22.apk')
shutil.copy2(os.path.join('build_mod', 'mod23_22.apk'), os.path.join(ROOT, 'mod23_22.apk'))
r = subprocess.run([sys.executable, os.path.join('analysis', 'verify_build.py'), 'mod23_22.apk'],
                   cwd=ROOT, capture_output=True, text=True)
print(r.stdout)
print(r.stderr)
assert r.returncode == 0, 'verify failed'

# verify resource id inside built apk by decoding resources only
dec = os.path.join(ROOT, 'analysis_tmp', 'dec22_res')
if os.path.exists(dec):
    shutil.rmtree(dec)
r2 = subprocess.run(['java', '-jar', os.path.join('tools', 'apktool.jar'), 'd', '-f', '-s', '-o', dec, 'mod23_22.apk'],
                    cwd=ROOT, capture_output=True, text=True)
print('decode rc', r2.returncode)
pub = os.path.join(dec, 'res', 'values', 'public.xml')
s = open(pub, encoding='utf-8').read()
import re
m = re.search(r'<public type="drawable" name="melody_like_cover" id="(0x[0-9a-f]+)"', s)
print('melody_like_cover id in built apk:', m.group(1) if m else None)
assert m and m.group(1) == '0x7f0700ad', 'res id mismatch'
import zipfile
z = zipfile.ZipFile('mod23_22.apk')
print('drawable entry:', [n for n in z.namelist() if 'melody_like_cover' in n])
print('ALL OK')