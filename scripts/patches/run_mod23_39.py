# -*- coding: utf-8 -*-
import os, sys, shutil, subprocess
ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks, build_mod
apply_diag_hooks.compile_java()
name = 'MelodyMusicV4.0.0-qq.apk'
build_mod.main(name)
shutil.copy2(os.path.join('build_mod', name), os.path.join(ROOT, name))
r = subprocess.run([sys.executable, os.path.join('analysis', 'verify_build.py'), name],
                   cwd=ROOT, capture_output=True, text=True)
print(r.stdout)
print(r.stderr)
assert r.returncode == 0, 'verify failed'
print('ALL OK', os.path.join(ROOT, name))
