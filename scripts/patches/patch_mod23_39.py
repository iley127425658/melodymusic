# -*- coding: utf-8 -*-
import io, os, re, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_39_before')
os.makedirs(BK, exist_ok=True)

TARGETS = [
    'smali/v13.smali',
    'smali/pn1.smali',
    'smali/f53.smali',
    'smali/hk6.smali',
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

# 1. v13: replace ChevronForward icon block with CheckUpdateUi pill button render
v = read('smali/v13.smali')
chev_start = v.index('    sget-object v2, Lh05;->T:Lge7;')
chev_invoke = '    invoke-static/range {v10 .. v15}, Ldk2;->c(Lxy2;Ljava/lang/String;Lkf4;Lfy0;Lyd2;I)V'
ci = v.index(chev_invoke, chev_start)
chev_end = ci + len(chev_invoke)
# verify immediately following non-blank line is composer q(Z)
after_lines = v[chev_end:].splitlines()
next_nonempty = next(l.strip() for l in after_lines if l.strip() and not l.strip().startswith('.line'))
assert next_nonempty == 'invoke-virtual {v14, v9}, Lyd2;->q(Z)V', next_nonempty
# also check 4-line before chev_start includes composer v14
before_chunk = v[max(0, chev_start - 120):chev_start]
assert 'Lyd2;->q(Z)V' in before_chunk, before_chunk[-120:]

new_call = '    invoke-static {v14}, Laurabuyfix/CheckUpdateUi;->render(Ljava/lang/Object;)V'
v = v[:chev_start] + new_call + v[chev_end:]
write('smali/v13.smali', v)

# 2. pn1: replace case 9 coolapk link open with CheckUpdateUi entry click
pn = read('smali/pn1.smali')
url = '"https://www.coolapk.com/u/5232499"'
assert pn.count(url) == 1
ui = pn.index(url)
old_inv = 'invoke-static {p0, v0}, Ln74;->J0(Landroid/content/Context;Ljava/lang/String;)V'
ii = pn.index(old_inv, ui)
assert ii - ui < 200
new_inv = 'invoke-static {p0}, Laurabuyfix/CheckUpdateUi;->onEntryClick(Landroid/content/Context;)V'
pn = pn[:ii] + new_inv + pn[ii + len(old_inv):]
write('smali/pn1.smali', pn)

# 3. f53: F -> GitHub Releases JSON bridge; E -> cached release notes hook
f = read('smali/f53.smali')
fm = list(re.finditer(r'(?ms)^\.method public static F\(Lhc7;\)Lic7;\n.*?^\.end method', f))
assert len(fm) == 1
new_F = (
    '.method public static F(Lhc7;)Lic7;\n'
    '    .locals 2\n\n'
    '    invoke-static {p0}, Laurabuyfix/GhUpdater;->fetchNativeJson(Ljava/lang/Object;)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lf53;->U(Ljava/lang/String;)Lic7;\n\n'
    '    move-result-object v0\n\n'
    '    return-object v0\n'
    '.end method'
)
f = f[:fm[0].start()] + new_F + f[fm[0].end():]

em = list(re.finditer(r'(?ms)^\.method public static E\(Ljava/lang/String;\)Ljava/lang/String;\n.*?^\.end method', f))
assert len(em) == 1
e_block = em[0].group(0)
assert '.locals 4' in e_block and ':cond_gh_notes_fallback' not in e_block
e_head_old = '.method public static E(Ljava/lang/String;)Ljava/lang/String;\n    .locals 4\n'
assert e_block.startswith(e_head_old)
e_head_new = (
    '.method public static E(Ljava/lang/String;)Ljava/lang/String;\n'
    '    .locals 4\n\n'
    '    invoke-static {p0}, Laurabuyfix/GhUpdater;->cachedNotes(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    if-eqz v0, :cond_gh_notes_fallback\n\n'
    '    return-object v0\n\n'
    '    :cond_gh_notes_fallback\n'
)
e_block_new = e_head_new + e_block[len(e_head_old):]
f = f[:em[0].start()] + e_block_new + f[em[0].end():]
write('smali/f53.smali', f)

# 4. hk6: pass remote versionName v0 to AppVer.apkFileName so update APK is named with target version
h = read('smali/hk6.smali')
old_h = 'invoke-static {v5}, Laurabuyfix/AppVer;->apkFileName(Landroid/content/Context;)Ljava/lang/String;'
assert h.count(old_h) == 1
h = h.replace(old_h, 'invoke-static {v5, v0}, Laurabuyfix/AppVer;->apkFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;', 1)
write('smali/hk6.smali', h)

print('PATCH_MOD23_39_DONE')
