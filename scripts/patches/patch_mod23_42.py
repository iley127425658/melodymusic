# -*- coding: utf-8 -*-
import io, os, shutil

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
DEC = os.path.join(ROOT, 'apk_decoded')
BACK = os.path.join(ROOT, 'patch_backup', 'mod23_42_before')
os.makedirs(BACK, exist_ok=True)

def patch_file(rel, fn):
    p = os.path.join(DEC, rel.replace('/', os.sep))
    bp = os.path.join(BACK, rel.replace('/', '__') + '.orig')
    if not os.path.exists(bp):
        shutil.copy2(p, bp)
    # idempotent: restore from our pre-patch backup first
    txt = io.open(bp, encoding='utf-8').read().replace('\r\n', '\n')
    out = fn(txt)
    with io.open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(out)
    print('[OK]', rel)

def patch_homepad(t):
    if 'bannerRowMod' in t:
        raise RuntimeError('unexpected bannerRowMod in orig backup')
    method = (
        '\n\n.method public static bannerRowMod(Ljava/lang/Object;)Ljava/lang/Object;\n'
        '    .locals 4\n\n'
        '    const/4 v3, 0x2\n\n'
        '    const/4 v1, 0x0\n\n'
        '    const/high16 v0, 0x41800000    # 16.0f\n\n'
        '    check-cast p0, Lkf4;\n\n'
        '    invoke-static {p0, v0, v1, v3}, Lql7;->b0(Lkf4;FFI)Lkf4;\n\n'
        '    move-result-object v2\n\n'
        '    return-object v2\n'
        '.end method\n'
    )
    assert t.rstrip().endswith('.end method')
    return t.rstrip() + method

def patch_xl2(t):
    sig = '.method public static final h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkf4;JJJLbo3;Lyd2;II)V'
    i = t.index(sig)
    e = t.index('.end method', i)
    mb = t[i:e]
    anchor = '    move-object/from16 v4, p3\n\n    .line 359\n    .line 360\n    invoke-static {v10, v4}, Lqr5;->B(Lyd2;Lkf4;)Lkf4;'
    assert mb.count(anchor) == 1, 'anchor count %d' % mb.count(anchor)
    repl = (
        '    move-object/from16 v4, p3\n\n'
        '    invoke-static {v4}, Laurabuyfix/HomePad;->bannerRowMod(Ljava/lang/Object;)Ljava/lang/Object;\n\n'
        '    move-result-object v4\n\n'
        '    check-cast v4, Lkf4;\n\n'
        '    .line 359\n'
        '    .line 360\n'
        '    invoke-static {v10, v4}, Lqr5;->B(Lyd2;Lkf4;)Lkf4;'
    )
    return t[:i] + mb.replace(anchor, repl, 1) + t[e:]

patch_file('smali_classes2/aurabuyfix/HomePad.smali', patch_homepad)
patch_file('smali/xl2.smali', patch_xl2)
print('PATCH_MOD23_42_DONE')
