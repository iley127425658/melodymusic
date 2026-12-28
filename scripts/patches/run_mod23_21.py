# -*- coding: utf-8 -*-
import os, sys, shutil, subprocess
ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks, build_mod
apply_diag_hooks.compile_java()
build_mod.main('mod23_21.apk')
r = subprocess.run([sys.executable, os.path.join('analysis', 'verify_build.py'), 'mod23_21.apk'],
                   cwd=ROOT, capture_output=True, text=True)
print(r.stdout)
print(r.stderr)
assert r.returncode == 0, 'verify failed'
shutil.copy2(os.path.join('build_mod', 'mod23_21.apk'), os.path.join(ROOT, 'mod23_21.apk'))
print('COPIED', os.path.getsize('mod23_21.apk'))