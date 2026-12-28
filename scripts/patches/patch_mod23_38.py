# -*- coding: utf-8 -*-
import io, os, re, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_38_before')
os.makedirs(BK, exist_ok=True)

TARGETS = [
    'apktool.yml',
    'smali/qm2.smali',
    'smali/jx2.smali',
    'smali/gk6.smali',
    'smali/pb6.smali',
    'smali/qo.smali',
    'smali/f53.smali',
    'smali/hk6.smali',
]

for rel in TARGETS:
    dst = os.path.join(BK, rel.replace('/', '__') + '.orig')
    src = os.path.join(DEC, rel.replace('/', os.sep))
    if not os.path.exists(dst):
        shutil.copy2(src, dst)
    else:
        shutil.copy2(dst, src)

def p(rel):
    return os.path.join(DEC, rel.replace('/', os.sep))

def read(rel):
    return io.open(p(rel), encoding='utf-8', newline='').read()

def write(rel, txt):
    io.open(p(rel), 'w', encoding='utf-8', newline='\n').write(txt)
    print('updated', rel)

# 1. apktool.yml versionName = V4.0.0, versionCode stays 3000206
y = read('apktool.yml')
assert 'versionCode: 3000206' in y
y2, n = re.subn(r'(?m)^(\s*versionName:\s*).*$', r'\g<1>V4.0.0', y, count=1)
assert n == 1
assert 'versionCode: 3000206' in y2 and 'versionName: V4.0.0' in y2
write('apktool.yml', y2)

# 2. Hardcoded V3.9.6-qq strings -> V4.0.0
for rel, old, new in [
    ('smali/qm2.smali', '"V3.9.6-qq"', '"V4.0.0"'),
    ('smali/jx2.smali', '"\\uff1aV3.9.6-qq"', '"\\uff1aV4.0.0"'),
    ('smali/gk6.smali', '"V3.9.6-qq"', '"V4.0.0"'),
    ('smali/pb6.smali', '"V3.9.6-qq"', '"V4.0.0"'),
    ('smali/qo.smali', 'Version: V3.9.6-qq (3000206)', 'Version: V4.0.0 (3000206)'),
    ('smali/f53.smali', '"AuraPlayer/V3.9.6-qq"', '"AuraPlayer/V4.0.0"'),
]:
    t = read(rel)
    assert t.count(old) == 1, (rel, old, t.count(old))
    write(rel, t.replace(old, new, 1))

# 3. hk6 download package file name format -> AppVer.apkFileName(v5)
rel = 'smali/hk6.smali'
t = read(rel)
seq = [
    'new-instance v2, Ljava/lang/StringBuilder;',
    'const-string v3, "AuraPlayer-v"',
    'invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V',
    'invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;',
    'const-string v0, ".apk"',
    'invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;',
    'invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;',
]
sep = r'\n(?:[ \t]*\n|[ \t]*\.line[^\n]*\n)*[ \t]*'
pat = re.compile(r'[ \t]*' + sep.join(re.escape(x) for x in seq) + r'[ \t]*(?=\n)')
ms = list(pat.finditer(t))
assert len(ms) == 1, ('hk6 seq matches', len(ms))
new_call = '    invoke-static {v5}, Laurabuyfix/AppVer;->apkFileName(Landroid/content/Context;)Ljava/lang/String;'
t = t[:ms[0].start()] + new_call + t[ms[0].end():]
# ensure following non-blank/non-line instruction is move-result-object v0
after = t[ms[0].start()+len(new_call):]
am = re.match(r'((?:\s|\.line[^\n]*)*)\s*(move-result-object v0)\s*\n', after)
assert am, 'expected move-result-object v0 after StringBuilder.toString'
# simplify any preceding replace(' ','-') result register use? v0 was used only for filename now;
# keep v0.replace block untouched (harmless) but result overwritten by AppVer call's move-result-object v0.
write(rel, t)

print('PATCH_V4_DONE')
