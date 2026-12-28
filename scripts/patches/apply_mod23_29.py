# -*- coding: utf-8 -*-
import os, re, shutil, io

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
BACK = os.path.join(ROOT, 'patch_backup', 'mod23_29_before')
os.makedirs(BACK, exist_ok=True)

def load(rel):
    return io.open(os.path.join(ROOT, rel), encoding='utf-8', newline='').read()

def save(rel, text):
    p = os.path.join(ROOT, rel)
    bak_name = rel.replace('/', '_').replace('\\', '_')
    bak_path = os.path.join(BACK, bak_name)
    if not os.path.exists(bak_path):
        shutil.copy2(p, bak_path)
    with io.open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(text)
    print('patched', rel)

def get_method(text, head):
    s = text.index(head)
    e = text.index('.end method', s) + len('.end method')
    return s, e, text[s:e]

def replace_in_method(text, head, old, new, expect=1):
    s, e, body = get_method(text, head)
    cnt = body.count(old)
    assert cnt == expect, f'expected {expect}, got {cnt} for {old[:60]} in {head}'
    body2 = body.replace(old, new)
    return text[:s] + body2 + text[e:]

# 1. Revert gk6 ArtTitle literal & remove an2.f mod23_28 prefix
rel = 'apk_decoded/smali/gk6.smali'
t = load(rel)
new_t, n = re.subn(r'invoke-static \{\}, Laurabuyfix/ArtTitle;->title\(\)Ljava/lang/String;\s+move-result-object v12', 'const-string v12, "MelodyMusic"', t)
assert n == 1, f'gk6 replace n={n}'
assert 'ArtTitle' not in new_t
save(rel, new_t)

rel = 'apk_decoded/smali/an2.smali'
t = load(rel)
new_t, n = re.subn(r'[ \t]*# --- mod23_28: home title artistic font.*?\s*:art_ff_done[ \t]*\r?\n', '', t, count=1, flags=re.S)
assert n == 1, f'an2 prefix remove n={n}'
assert 'ArtTitle' not in new_t and ':art_ff_done' not in new_t
save(rel, new_t)

# 2. n74.a0 icon palette J override + n74.b0 Lml5 artistic fontFamily override
rel = 'apk_decoded/smali/n74.smali'
t = load(rel)
t = replace_in_method(t, '.method public static final a0(Lsb6;ZLxy2;J)Lj21;',
    'iput-wide p3, v0, Ljc6;->k:J',
    'invoke-static {p3, p4}, Laurabuyfix/SettingsPalette;->iconColorJ(J)J\n\n    move-result-wide p3\n\n    iput-wide p3, v0, Ljc6;->k:J')
# b0 .locals 38 -> 40 and insert after r:Z iput
s, e, b = get_method(t, '.method public static final b0(Lj04;Ljava/lang/String;Ljava/lang/String;')
assert '.locals 38' in b
b2 = b.replace('.locals 38', '.locals 40', 1)
ins = ('iput-boolean v3, v0, Lml5;->r:Z\n\n'
       '    # mod23_29: artistic font for home MelodyMusic header via Lml5.l\n'
       '    invoke-static {}, Laurabuyfix/ArtTitle;->typeface()Landroid/graphics/Typeface;\n\n'
       '    move-result-object v38\n\n'
       '    invoke-static/range {v38 .. v38}, Ld9;->n(Landroid/graphics/Typeface;)Ljs3;\n\n'
       '    move-result-object v38\n\n'
       '    move-object/from16 v39, v0\n\n'
       '    invoke-static/range {v38 .. v39}, Laurabuyfix/ArtTitle;->applyFont(Ljava/lang/Object;Ljava/lang/Object;)V')
assert b2.count('iput-boolean v3, v0, Lml5;->r:Z') == 1
b2 = b2.replace('iput-boolean v3, v0, Lml5;->r:Z', ins, 1)
t = t[:s] + b2 + t[e:]
save(rel, t)

# 3. Hide home user card switch polarity fixes
rel = 'apk_decoded/smali_classes2/aurabuyfix/ModToggleClick.smali'
t = load(rel)
assert t.count('if-eqz v2, :cond_resume') == 1
save(rel, t.replace('if-eqz v2, :cond_resume', 'if-nez v2, :cond_resume'))

for fn, reg in [('lt0', 'v8'), ('ht0', 'v8'), ('yr0', 'v15')]:
    rel = f'apk_decoded/smali/{fn}.smali'
    t = load(rel)
    old = f'if-eqz {reg}, :mod23_{fn}_skip_welcome'
    assert t.count(old) == 1, f'{fn} count {t.count(old)}'
    save(rel, t.replace(old, f'if-nez {reg}, :mod23_{fn}_skip_welcome'))

# 4. Switch ON track color in all 3 theme switch widgets
rel = 'apk_decoded/smali/y44.smali'
t = load(rel)
t = replace_in_method(t, '.method public static final m(ZZZLyd2;I)V',
    'iget-wide v4, v14, Lut;->j:J',
    'invoke-static {}, Laurabuyfix/SettingsPalette;->checkedTrackJ()J\n\n    move-result-wide v4')
save(rel, t)

rel = 'apk_decoded/smali/mc0.smali'
t = load(rel)
t = replace_in_method(t, '.method public final onDraw(Landroid/graphics/Canvas;)V',
    'iget v7, v0, Lmc0;->i:I',
    'invoke-static {}, Laurabuyfix/SettingsPalette;->checkedArgb()I\n\n    move-result v7')
save(rel, t)

rel = 'apk_decoded/smali/av6.smali'
t = load(rel)
t = replace_in_method(t, '.method public static final a(ZLnc2;Lkf4;Luu6;ZLyd2;I)V',
    'iget-wide v2, v1, Luu6;->a:J',
    'invoke-static {}, Laurabuyfix/SettingsPalette;->checkedTrackJ()J\n\n    move-result-wide v2')
save(rel, t)

# 5. RhythmChartView peak/accent color & soft bar color via ReportPatch
rel = 'apk_decoded/smali_classes2/aurabuyfix/ReportUi$RhythmChartView.smali'
t = load(rel)
assert t.count('iget v15, v0, Laurabuyfix/ReportUi$RhythmChartView;->accent:I') == 1
assert t.count('const v15, 0x553482ff') == 1
assert t.count('iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->accent:I') == 1
t = t.replace('iget v15, v0, Laurabuyfix/ReportUi$RhythmChartView;->accent:I',
              'invoke-static {}, Laurabuyfix/ReportPatch;->accentColor()I\n\n    move-result v15')
t = t.replace('const v15, 0x553482ff',
              'invoke-static {}, Laurabuyfix/ReportPatch;->barSoftColor()I\n\n    move-result v15')
t = t.replace('iget v4, v0, Laurabuyfix/ReportUi$RhythmChartView;->accent:I',
              'invoke-static {}, Laurabuyfix/ReportPatch;->accentColor()I\n\n    move-result v4')
save(rel, t)

# runner script
runner = open('analysis_tmp/run_mod23_28.py', encoding='utf-8').read().replace('mod23_28', 'mod23_29')
with io.open('analysis_tmp/run_mod23_29.py', 'w', encoding='utf-8', newline='\n') as f:
    f.write(runner)
print('PATCH_SCRIPT_DONE')
