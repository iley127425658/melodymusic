import shutil
from pathlib import Path

ROOT = Path(r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41')
BAK = ROOT / 'patch_backup' / 'topblur_mod13'
BAK.mkdir(parents=True, exist_ok=True)

WRAP_LINE = '    invoke-static {v5}, Laurasmfix/TopBlurBridge;->wrapMod(Lkf4;)Lkf4;'
WRAP_RES_V5 = '    move-result-object v5'


def load(rel):
    p = ROOT / rel
    text = p.read_text(encoding='utf-8')
    nl = '\r\n' if '\r\n' in text else '\n'
    lines = text.splitlines()
    return p, lines, nl


def save(p, lines, nl):
    p.write_text(nl.join(lines) + nl, encoding='utf-8')


# --- vt2.smali: progressive top bar background (covers all ku2.f callers) ---
rel = 'apk_decoded/smali/vt2.smali'
p, lines, nl = load(rel)
if not (BAK / 'vt2.smali.bak').exists():
    shutil.copy2(p, BAK / 'vt2.smali.bak')
if 'TopBlurBridge' not in '\n'.join(lines):
    bh6_idx = [i for i, l in enumerate(lines) if 'invoke-static {p2, p1}, Lbh6;->e(Lkf4;F)Lkf4;' in l]
    assert len(bh6_idx) == 2, bh6_idx

    # second occurrence (ku2.e branch) -> p1 result (use /range because p1 == v11 > v15)
    i2 = bh6_idx[1]
    mr2 = next(i for i in range(i2, i2 + 15) if 'move-result-object p1' in lines[i])
    lines[mr2 + 1:mr2 + 1] = [
        '',
        '    invoke-static/range {p1 .. p1}, Laurasmfix/TopBlurBridge;->wrapMod(Lkf4;)Lkf4;',
        '',
        '    move-result-object p1',
    ]

    # first occurrence (ku2.d branch) -> v5 result
    i1 = bh6_idx[0]
    mr1 = next(i for i in range(i1, i1 + 15) if 'move-result-object v5' in lines[i])
    lines[mr1 + 1:mr1 + 1] = [
        '',
        WRAP_LINE,
        '',
        WRAP_RES_V5,
    ]
    save(p, lines, nl)
    print('patched vt2.smali')
else:
    print('vt2 already patched')

# --- ut2.smali: Material branch gradient Box background ---
rel = 'apk_decoded/smali/ut2.smali'
p, lines, nl = load(rel)
if not (BAK / 'ut2.smali.bak').exists():
    shutil.copy2(p, BAK / 'ut2.smali.bak')
# only count TopBlurBridge occurrences after line 300 (Material area) vs original single one at HIDDEN HYPER
cnt = sum(1 for l in lines if 'TopBlurBridge' in l)
assert cnt in (1, 2), cnt
if cnt == 1:
    q_idx = [i for i, l in enumerate(lines) if 'invoke-static {v15, v1}, Lql7;->q(Lkf4;Lcd6;)Lkf4;' in l]
    assert len(q_idx) == 1, q_idx
    mr = next(i for i in range(q_idx[0], q_idx[0] + 10) if 'move-result-object v0' in lines[i])
    lines[mr + 1:mr + 1] = [
        '',
        '    invoke-static {v0}, Laurasmfix/TopBlurBridge;->wrapMod(Lkf4;)Lkf4;',
        '',
        '    move-result-object v0',
    ]
    save(p, lines, nl)
    print('patched ut2.smali')
else:
    print('ut2 already patched')
