# -*- coding: utf-8 -*-
import io, os, shutil, subprocess, sys
from loguru import logger
logger.remove()
from androguard.core.apk import APK

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')
DEST_DIR = os.path.join(ROOT, 'out')
SNAP = os.path.join(ROOT, 'patch_backup', 'coexist_entry_snapshot')
os.makedirs(SNAP, exist_ok=True)
os.makedirs(DEST_DIR, exist_ok=True)

os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks, build_mod

def p(rel):
    return os.path.join(DEC, rel.replace('/', os.sep))

def read(rel):
    return io.open(p(rel), encoding='utf-8', newline='').read().replace('\r\n', '\n')

def write(rel, txt):
    io.open(p(rel), 'w', encoding='utf-8', newline='\n').write(txt)

assert 'versionName: V4.0.0-qq\n' in read('apktool.yml')
assert 'package="com.tencent.qqmusic"' in read('AndroidManifest.xml')

CO_TARGETS = [
    'AndroidManifest.xml',
    'apktool.yml',
    'smali/qm2.smali',
    'smali/jx2.smali',
    'smali/gk6.smali',
    'smali/pb6.smali',
    'smali/qo.smali',
    'smali/f53.smali',
    'smali/le0.smali',
    'smali_classes2/aurabuyfix/LikePl.smali',
]
for rel in CO_TARGETS:
    shutil.copy2(p(rel), os.path.join(SNAP, rel.replace('/', '__')))

def verify_apk(path, exp_pkg, exp_vn, exp_vc=3000206, exp_label=None):
    a = APK(path)
    pkg, vn, vc = a.get_package(), a.get_androidversion_name(), int(a.get_androidversion_code())
    label = a.get_app_name()
    print('VERIFY APK:', os.path.basename(path), pkg, vn, vc, 'label=', label)
    assert pkg == exp_pkg, (pkg, exp_pkg)
    assert vn == exp_vn, (vn, exp_vn)
    assert vc == exp_vc, (vc, exp_vc)
    if exp_label is not None:
        assert label == exp_label, (label, exp_label)

def run_verify_build(fname):
    r = subprocess.run([sys.executable, os.path.join('analysis', 'verify_build.py'), fname],
                       cwd=ROOT, capture_output=True, text=True)
    print(r.stdout)
    if r.returncode != 0:
        print(r.stderr)
        raise RuntimeError('verify_build failed for ' + fname)

def build_and_export(fname):
    build_mod.main(fname)
    src = os.path.join(ROOT, 'build_mod', fname)
    root_out = os.path.join(ROOT, fname)
    dest_out = os.path.join(DEST_DIR, fname)
    shutil.copy2(src, root_out)
    shutil.copy2(src, dest_out)
    run_verify_build(fname)
    return root_out

# 1. Java compile (shared classes3.dex)
apply_diag_hooks.compile_java()

# 2. Main package build
main_fname = 'MelodyMusicV4.0.0-qq.apk'
main_apk = build_and_export(main_fname)
verify_apk(main_apk, 'com.tencent.qqmusic', 'V4.0.0-qq', 3000206, 'QQ音乐')

# 3. Coexist overlay -> build -> always restore main tree
co_fname = 'MelodyMusicV4.0.0-coexist.apk'
co_apk = None
try:
    m = read('AndroidManifest.xml')
    import re
    occ = re.findall(r'.{0,30}com\.tencent\.qqmusic.{0,60}', m)
    print('manifest com.tencent.qqmusic occurrences:', len(occ))
    m2 = m.replace('com.tencent.qqmusic', 'com.melodymusic')
    assert m2.count('android:label="QQ音乐"') == 1
    m2 = m2.replace('android:label="QQ音乐"', 'android:label="Melody Music"', 1)
    write('AndroidManifest.xml', m2)

    y = read('apktool.yml')
    assert y.count('versionName: V4.0.0-qq') == 1
    assert y.count('renameManifestPackage: null') == 1
    y = y.replace('versionName: V4.0.0-qq', 'versionName: V4.0.0')
    y = y.replace('renameManifestPackage: null', 'renameManifestPackage: com.melodymusic')
    write('apktool.yml', y)

    for rel, old, new in [
        ('smali/qm2.smali', '"V4.0.0-qq"', '"V4.0.0"'),
        ('smali/jx2.smali', '"\\uff1aV4.0.0-qq"', '"\\uff1aV4.0.0"'),
        ('smali/gk6.smali', '"V4.0.0-qq"', '"V4.0.0"'),
        ('smali/pb6.smali', '"V4.0.0-qq"', '"V4.0.0"'),
        ('smali/qo.smali', 'Version: V4.0.0-qq (3000206)', 'Version: V4.0.0 (3000206)'),
        ('smali/f53.smali', '"AuraPlayer/V4.0.0-qq"', '"AuraPlayer/V4.0.0"'),
        ('smali/le0.smali', 'android.resource://com.tencent.qqmusic/2131165357', 'android.resource://com.melodymusic/2131165357'),
        ('smali_classes2/aurabuyfix/LikePl.smali', 'android.resource://com.tencent.qqmusic/2131165357', 'android.resource://com.melodymusic/2131165357'),
    ]:
        t = read(rel)
        assert t.count(old) == 1, (rel, old, t.count(old))
        write(rel, t.replace(old, new, 1))

    co_apk = build_and_export(co_fname)
    verify_apk(co_apk, 'com.melodymusic', 'V4.0.0', 3000206, 'Melody Music')
finally:
    for rel in CO_TARGETS:
        shutil.copy2(os.path.join(SNAP, rel.replace('/', '__')), p(rel))
    print('Restored main tree (com.tencent.qqmusic, V4.0.0-qq)')

# sanity re-verify main file unchanged on disk
verify_apk(main_apk, 'com.tencent.qqmusic', 'V4.0.0-qq', 3000206)
print('BOTH_BUILDS_DONE')
print('MAIN:', main_apk)
print('COEXIST:', co_apk)
