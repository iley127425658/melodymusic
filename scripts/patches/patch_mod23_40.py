# -*- coding: utf-8 -*-
import io, os, re, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_40_before')
os.makedirs(BK, exist_ok=True)

TARGETS = [
    'apktool.yml',
    'smali/qm2.smali',
    'smali/jx2.smali',
    'smali/gk6.smali',
    'smali/pb6.smali',
    'smali/qo.smali',
    'smali/f53.smali',
]

def p(rel):
    return os.path.join(DEC, rel.replace('/', os.sep))

for rel in TARGETS:
    dst = os.path.join(BK, rel.replace('/', '__') + '.orig')
    src = p(rel)
    if not os.path.exists(dst):
        shutil.copy2(src, dst)
    else:
        shutil.copy2(dst, src)

def read(rel):
    return io.open(p(rel), encoding='utf-8', newline='').read().replace('\r\n', '\n')

def write(rel, txt):
    io.open(p(rel), 'w', encoding='utf-8', newline='\n').write(txt)
    print('updated', rel)

# apktool.yml versionName -> V4.0.0-qq, versionCode unchanged
y = read('apktool.yml')
assert 'versionCode: 3000206' in y and 'versionName: V4.0.0\n' in y
y = y.replace('versionName: V4.0.0\n', 'versionName: V4.0.0-qq\n', 1)
write('apktool.yml', y)

for rel, old, new in [
    ('smali/qm2.smali', '"V4.0.0"', '"V4.0.0-qq"'),
    ('smali/jx2.smali', '"\\uff1aV4.0.0"', '"\\uff1aV4.0.0-qq"'),
    ('smali/gk6.smali', '"V4.0.0"', '"V4.0.0-qq"'),
    ('smali/pb6.smali', '"V4.0.0"', '"V4.0.0-qq"'),
    ('smali/qo.smali', 'Version: V4.0.0 (3000206)', 'Version: V4.0.0-qq (3000206)'),
    ('smali/f53.smali', '"AuraPlayer/V4.0.0"', '"AuraPlayer/V4.0.0-qq"'),
]:
    t = read(rel)
    assert t.count(old) == 1, (rel, old, t.count(old))
    write(rel, t.replace(old, new, 1))

print('PATCH_MAIN_V4_0_0_QQ_DONE')
