# -*- coding: utf-8 -*-
"""
mod23 apply script (idempotent, replays from clean mod23_before backups):
1. Compile all patch Java sources into patch_build/dex/classes.dex.
2. Apply smali hooks for:
   - Lyrics style menu fix (LyricStyleMenu already hooked in n24 from mod22/fix1; Java now uses AuraPanelUi)
   - Artist & Album settings menu (rl) + artist/album field toggles + placeholder styles
   - Progress bar polish: follow-finger/no snap-back (nm2), remove progress drag vibrate (vd5 case 0 only),
     min touch height 28dp (qh5.Q), AuraProgress drawClassic proportion tweak
   - Locate current playing song floating button (dj2 -> LocateNow with smali try/catch + grace-period UI loop)
"""
import os
import re
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks as adh

DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_before')

TARGETS = [
    'smali/rl.smali',
    'smali/km0.smali',
    'smali/gk0.smali',
    'smali/vk0.smali',
    'smali/rk0.smali',
    'smali/tk3.smali',
    'smali/nm2.smali',
    'smali/vd5.smali',
    'smali/qh5.smali',
    'smali/dj2.smali',
    'smali_classes2/aurabuyfix/AuraProgress.smali',
]


def read_utf8(p):
    with open(p, 'r', encoding='utf-8', newline='') as f:
        return f.read().replace('\r\n', '\n')


def write_utf8(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def restore_backups():
    if not os.path.isdir(BK):
        for rel in TARGETS:
            dst = os.path.join(BK, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            shutil.copy2(os.path.join(DEC, rel), dst)
        print('Created mod23_before backups for %d files' % len(TARGETS))
    else:
        for rel in TARGETS:
            src = os.path.join(BK, rel)
            if not os.path.exists(src):
                raise RuntimeError('Missing backup: ' + src)
            shutil.copy2(src, os.path.join(DEC, rel))
        print('Restored clean mod23_before smali files')


def replace_once_in_method(text, header_sub, old, new, locals_pair=None):
    lines = text.splitlines(True)
    hidx = None
    for i, l in enumerate(lines):
        if l.startswith('.method') and header_sub in l:
            if header_sub == 'm(Ljava/lang/String;Ljava/lang/String;Lkf4;Lyd2;II)V' and l.strip() != '.method public static final m(Ljava/lang/String;Ljava/lang/String;Lkf4;Lyd2;II)V':
                continue
            hidx = i
            break
    if hidx is None:
        raise RuntimeError('Method header not found: ' + header_sub)
    eidx = next(i for i in range(hidx, len(lines)) if lines[i].strip() == '.end method')
    body = ''.join(lines[hidx:eidx + 1])
    if locals_pair is not None:
        lo, ln = locals_pair
        assert body.count('    .locals %d\n' % lo) == 1, (header_sub, lo)
        body = body.replace('    .locals %d\n' % lo, '    .locals %d\n' % ln, 1)
    cnt = body.count(old)
    if cnt != 1:
        raise RuntimeError('Anchor count %d != 1 in %s: %s' % (cnt, header_sub, old.strip()))
    body = body.replace(old, new, 1)
    return ''.join(lines[:hidx]) + body + ''.join(lines[eidx + 1:])


def javap_desc(cls, method_name):
    javap = os.path.join(adh.JAVA8, 'javap.exe')
    out = subprocess.check_output([javap, '-s', '-cp', os.path.join(ROOT, 'patch_build', 'classes'), cls]).decode('utf-8', 'replace')
    pat = re.compile(r'public static [^\n]*\s' + re.escape(method_name) + r'\([^\n]*\);\s*\n\s*descriptor:\s*(\S+)')
    m = pat.search(out)
    if not m:
        raise RuntimeError('javap descriptor not found for %s.%s:\n%s' % (cls, method_name, out))
    return m.group(1).strip()


def patch_rl(txt):
    # rl.b :pswitch_2 branch is the last segment before .end packed-switch; insert before its return-object v1
    hidx = txt.index('.method public final b(Ljava/lang/Object;)Ljava/lang/Object;')
    eidx = txt.index('\n.end method', hidx)
    body = txt[hidx:eidx]
    anchor = '    return-object v1\n'
    pos = body.rfind(anchor)
    assert pos != -1
    # ensure it's after the second m0 call
    m0line = '    invoke-static {p1, v2, p0, v4}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V'
    assert body.count(m0line) == 1, body.count(m0line)
    assert body.rfind(m0line) < pos
    body = body[:pos] + '    invoke-static {p1}, Laurabuyfix/ArtistAlbumMenu;->append(Ljava/lang/Object;)V\n\n' + body[pos:]
    return txt[:hidx] + body + txt[eidx:]


def patch_km0(txt):
    # 1. km0.m hideStat early return
    txt = replace_once_in_method(
        txt, '.method public static final m(Ljava/lang/String;Ljava/lang/String;Lkf4;Lyd2;II)V',
        '    .locals 30\n',
        '    .locals 31\n\n'
        '    invoke-static/range {p0 .. p0}, Laurabuyfix/ArtistAlbumFx;->hideStat(Ljava/lang/String;)Z\n'
        '    move-result v30\n\n'
        '    if-eqz v30, :aa_stat_keep\n\n'
        '    return-void\n\n'
        '    :aa_stat_keep\n'
    )

    # 2. km0.e onArtistPage(p1=xi4, p2=xw0) via /range {p1..p2}
    txt = replace_once_in_method(
        txt, '.method public static final e(Li35;Lxi4;Lxw0;Ljava/lang/String;Lyd2;I)V',
        '    .locals 37\n',
        '    .locals 37\n\n'
        '    invoke-static/range {p1 .. p2}, Laurabuyfix/ArtistAlbumFx;->onArtistPage(Ljava/lang/Object;Ljava/lang/Object;)V\n'
    )

    # 3. km0.c onAlbumPage(p2=xi4, p4=s1, p5=s2) via scratch locals v22..v24
    txt = replace_once_in_method(
        txt, '.method public static final c(Lv50;Li35;Lxi4;Lxw0;Ljava/lang/String;Ljava/lang/String;Lyd2;I)V',
        '    .locals 22\n',
        '    .locals 25\n\n'
        '    move-object/from16 v22, p2\n\n'
        '    move-object/from16 v23, p4\n\n'
        '    move-object/from16 v24, p5\n\n'
        '    invoke-static/range {v22 .. v24}, Laurabuyfix/ArtistAlbumFx;->onAlbumPage(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V\n',
        None
    )
    # Note: replace_once_in_method above replaced .locals 22 itself, so no extra locals_pair needed

    # 4. km0.j onCollectionPage(xi4=p2, logoUrl=p9, s10=p10, s11=p11, xw0=p3) via scratch v80..v84
    txt = replace_once_in_method(
        txt, '.method public static final j(Lv50;Li35;Lxi4;Lxw0;JLnc2;Lev4;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lyd2;I)V',
        '    .locals 80\n',
        '    .locals 85\n\n'
        '    move-object/from16 v80, p2\n\n'
        '    move-object/from16 v81, p9\n\n'
        '    move-object/from16 v82, p10\n\n'
        '    move-object/from16 v83, p11\n\n'
        '    move-object/from16 v84, p3\n\n'
        '    invoke-static/range {v80 .. v84}, Laurabuyfix/ArtistAlbumFx;->onCollectionPage(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V\n'
    )

    # 5. Rename km0.l -> l$aura_orig and append bridge l
    orig_sig = '.method public static final l(Ljava/lang/String;Ljava/lang/String;ZFLlc2;Lyd2;I)V'
    assert txt.count(orig_sig) == 1
    txt = txt.replace(orig_sig, '.method public static final l$aura_orig(Ljava/lang/String;Ljava/lang/String;ZFLlc2;Lyd2;I)V', 1)

    bridge = '''
.method public static l(Ljava/lang/String;Ljava/lang/String;ZFLlc2;Lyd2;I)V
    .locals 2

    :aa_cover_try_start
    invoke-static {p1, p5}, Laurabuyfix/ArtistAlbumFx;->enterBigCover(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p0 .. p6}, Lkm0;->l$aura_orig(Ljava/lang/String;Ljava/lang/String;ZFLlc2;Lyd2;I)V
    :aa_cover_try_end

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->leaveBigCover()V

    return-void

    :aa_cover_catch
    move-exception v0

    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->leaveBigCover()V

    throw v0

    .catchall {:aa_cover_try_start .. :aa_cover_try_end} :aa_cover_catch
.end method
'''
    if not txt.endswith('\n'):
        txt += '\n'
    txt = txt + bridge
    return txt


def patch_gk0(txt):
    anchor_div = '    invoke-static/range {v12 .. v18}, Lbr;->j(Lkf4;FJLyd2;II)V\n'
    new_div = (
        '    move-object/from16 v49, p0\n\n'
        '    move-object/from16 v50, v16\n\n'
        '    invoke-static/range {v49 .. v50}, Laurabuyfix/ArtistAlbumFx;->appendArtistExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V\n\n'
        '    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->showArtistBio()Z\n\n'
        '    move-result v49\n\n'
        '    if-eqz v49, :aa_bio_div_done\n\n'
        + anchor_div +
        '    :aa_bio_div_done\n'
    )
    txt = replace_once_in_method(
        txt, '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;',
        anchor_div, new_div, (49, 51)
    )

    anchor_an2 = '    invoke-static/range {v12 .. v35}, Lan2;->f(Ljava/lang/String;Lkf4;JJLwa2;Lya2;Lia2;JLez6;JIZIILnc2;Lv27;Lyd2;III)V\n'
    new_an2 = (
        '    invoke-static {}, Laurabuyfix/ArtistAlbumFx;->showArtistBio()Z\n\n'
        '    move-result v49\n\n'
        '    if-eqz v49, :aa_bio_text_done\n\n'
        + anchor_an2 +
        '    :aa_bio_text_done\n'
    )
    return replace_once_in_method(
        txt, '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;',
        anchor_an2, new_an2, None
    )


def patch_vk0(txt):
    anchor_div = '    invoke-static/range {v12 .. v18}, Lbr;->j(Lkf4;FJLyd2;II)V\n'
    new_div = (
        '    move-object/from16 v15, v16\n\n'
        '    invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields(Ljava/lang/Object;Ljava/lang/Object;)V\n\n'
        + anchor_div
    )
    # vk0.d has packed-switch multi-branch; assert the single br.j inside vk0 is our target line
    assert txt.count(anchor_div) == 1
    return txt.replace(anchor_div, new_div, 1)


def patch_rk0(txt):
    anchor = '    if-nez v2, :cond_f\n'
    ins = (
        '    move-object/from16 v30, v2\n\n'
        '    move-object/from16 v31, p0\n\n'
        '    invoke-static/range {v30 .. v31}, Laurabuyfix/ArtistAlbumFx;->filterReleaseLine1(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;\n\n'
        '    move-result-object v2\n\n'
        '    move-object/from16 v30, v0\n\n'
        '    invoke-static/range {v30 .. v31}, Laurabuyfix/ArtistAlbumFx;->filterReleaseLine2(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;\n\n'
        '    move-result-object v0\n\n'
        + anchor
    )
    return replace_once_in_method(
        txt, '.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;',
        anchor, ins, (30, 32)
    )


def patch_tk3(txt, ph_desc):
    marker = r'const-string v3, "\u266b"'
    assert txt.count(marker) == 1
    pos = txt.index(marker)
    tail = txt[pos:]
    m = re.search(r'invoke-static/range \{v3 \.\. v26\}, Lan2;->f\([^\n]+\n', tail)
    if not m:
        raise RuntimeError('tk3 target an2.f not found after u266b')
    old_call = m.group(0)
    new_call = 'invoke-static/range {v3 .. v26}, Laurabuyfix/ArtistAlbumFx;->placeholderDraw' + ph_desc + '\n'
    new_tail = tail[:m.start()] + new_call + tail[m.end():]
    return txt[:pos] + new_tail


def patch_nm2(txt):
    label_anchor = '    :goto_29\n'
    assert txt.count(label_anchor) == 1
    ins = (
        label_anchor + '\n'
        '    move/from16 v37, v11\n\n'
        '    move-object/from16 v38, v24\n\n'
        '    invoke-static/range {v37 .. v38}, Laurabuyfix/ProgressPolish;->resolveProgress(FLjava/lang/Object;)F\n\n'
        '    move-result v11\n'
    )
    return replace_once_in_method(
        txt, '.method public static final e(Ltj2;FZLjava/lang/String;JJZLh25;ZLkf4;Lnc2;Llc2;Llc2;ZFLyd2;II)V',
        label_anchor, ins, (37, 39)
    )


def patch_vd5(txt):
    # Remove vibrate ONLY in progress-bar branch :pswitch_0 (key 0 from nm2.e); keep dk2 slider (fall-through key 1) untouched
    idx = txt.index('    :pswitch_0\n')
    sub = txt[idx:]
    target = '    invoke-virtual {v0, v2}, Ly85;->a(I)V\n'
    assert sub.count(target) == 1
    sub = sub.replace(target, '', 1)
    return txt[:idx] + sub


def patch_qh5(txt):
    # Only inside Q(...): .locals 68 -> 69 and min height max(v9, 28f) using scratch v68
    lines = txt.splitlines(True)
    hidx = next(i for i, l in enumerate(lines) if l.startswith('.method') and ' Q(Lv50;' in l)
    eidx = next(i for i in range(hidx, len(lines)) if lines[i].strip() == '.end method')
    body = ''.join(lines[hidx:eidx + 1])
    assert '    .locals 68\n' in body
    assert body.count('    invoke-static {v4, v9}, Lbh6;->i(Lkf4;F)Lkf4;\n') == 1
    body = body.replace('    .locals 68\n', '    .locals 70\n', 1)
    rep = (
        '    const/high16 v68, 0x41e00000    # 28.0f\n\n'
        '    move/from16 v69, v9\n\n'
        '    invoke-static/range {v68 .. v69}, Ljava/lang/Math;->max(FF)F\n\n'
        '    move-result v9\n\n'
        '    invoke-static {v4, v9}, Lbh6;->i(Lkf4;F)Lkf4;\n'
    )
    body = body.replace('    invoke-static {v4, v9}, Lbh6;->i(Lkf4;F)Lkf4;\n', rep, 1)
    return ''.join(lines[:hidx]) + body + ''.join(lines[eidx + 1:])


def patch_dj2(txt):
    anchor = '    invoke-static {v2, v15, v3, v13}, Laurabuyfix/SongLocate;->onLazyColumn(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n'
    assert txt.count(anchor) == 1
    hook = (
        '    :aura_loc_try_s\n'
        '    invoke-static {v2, v15, v3, v13}, Laurabuyfix/LocateNow;->onLazyColumn(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n'
        '    :aura_loc_try_e\n'
        '    goto :aura_loc_done\n'
        '    :aura_loc_c\n'
        '    move-exception v40\n'
        '    invoke-static/range {v40 .. v40}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V\n'
        '    :aura_loc_done\n'
    )
    # find method containing anchor and add .catchall + .locals 40->41
    lines = txt.splitlines(True)
    pos = ''.join(lines).index(anchor)
    # simpler: operate on text slice of enclosing method
    raw = ''.join(lines)
    mstart = raw.rfind('.method ', 0, raw.index(anchor))
    mend = raw.index('.end method', raw.index(anchor)) + len('.end method')
    body = raw[mstart:mend]
    assert '    .locals 40\n' in body
    body = body.replace('    .locals 40\n', '    .locals 41\n', 1)
    assert anchor in body
    body = body.replace(anchor, hook + '\n    .catchall {:aura_loc_try_s .. :aura_loc_try_e} :aura_loc_c\n', 1)
    return raw[:mstart] + body + raw[mend:]


def patch_auraprogress(txt):
    start = txt.index('.method private static drawClassic')
    end = txt.index('.end method', start)
    seg = txt[start:end]
    for old, new in [
        ('0x40a66666', '0x4099999a'),  # thumb radius max 5.2 -> 4.8
        ('0x3fc66666', '0x3fb33333'),  # thickness ratio cap 1.55 -> 1.4
        ('0x40333333', '0x40266666'),  # track thickness factor 2.8 -> 2.6
    ]:
        assert seg.count(old) == 1, (old, seg.count(old))
        seg = seg.replace(old, new, 1)
    return txt[:start] + seg + txt[end:]


def main():
    print('Step 1: compiling patch Java...')
    adh.compile_java()
    print('Java compile OK')

    # Sanity descriptors from javap
    check_pairs = [
        ('aurabuyfix.ArtistAlbumFx', 'hideStat', '(Ljava/lang/String;)Z'),
        ('aurabuyfix.ArtistAlbumFx', 'onArtistPage', '(Ljava/lang/Object;Ljava/lang/Object;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'onAlbumPage', '(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'onCollectionPage', '(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'appendArtistExtraFields', '(Ljava/lang/Object;Ljava/lang/Object;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'appendAlbumExtraFields', '(Ljava/lang/Object;Ljava/lang/Object;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'filterReleaseLine1', '(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;'),
        ('aurabuyfix.ArtistAlbumFx', 'filterReleaseLine2', '(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;'),
        ('aurabuyfix.ArtistAlbumFx', 'enterBigCover', '(Ljava/lang/String;Ljava/lang/Object;)V'),
        ('aurabuyfix.ArtistAlbumFx', 'leaveBigCover', '()V'),
        ('aurabuyfix.ArtistAlbumFx', 'showArtistBio', '()Z'),
        ('aurabuyfix.ArtistAlbumMenu', 'append', '(Ljava/lang/Object;)V'),
        ('aurabuyfix.LocateNow', 'onLazyColumn', '(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V'),
        ('aurabuyfix.ProgressPolish', 'resolveProgress', '(FLjava/lang/Object;)F'),
        ('aurabuyfix.StartupGuard', 'logHookError', '(Ljava/lang/Throwable;)V'),
    ]
    for cls, mname, exp in check_pairs:
        got = javap_desc(cls, mname)
        assert got == exp, (cls, mname, got, exp)
    ph_desc = javap_desc('aurabuyfix.ArtistAlbumFx', 'placeholderDraw')
    print('placeholderDraw descriptor verified:', ph_desc)
    assert ph_desc.count('J') == 4

    print('Step 2: restoring clean smali backups...')
    restore_backups()

    jobs = [
        ('smali/rl.smali', patch_rl),
        ('smali/km0.smali', patch_km0),
        ('smali/gk0.smali', patch_gk0),
        ('smali/vk0.smali', patch_vk0),
        ('smali/rk0.smali', patch_rk0),
        ('smali/tk3.smali', lambda t: patch_tk3(t, ph_desc)),
        ('smali/nm2.smali', patch_nm2),
        ('smali/vd5.smali', patch_vd5),
        ('smali/qh5.smali', patch_qh5),
        ('smali/dj2.smali', patch_dj2),
        ('smali_classes2/aurabuyfix/AuraProgress.smali', patch_auraprogress),
    ]
    for rel, fn in jobs:
        p = os.path.join(DEC, rel)
        orig = read_utf8(p)
        new = fn(orig)
        write_utf8(p, new)
        print('Patched', rel)

    # Verify n24 still hooks LyricStyleMenu.append (from mod22/fix1)
    n24 = read_utf8(os.path.join(DEC, 'smali/n24.smali'))
    assert 'LyricStyleMenu;->append' in n24
    print('ALL_MOD23_PATCHES_APPLIED_OK')


if __name__ == '__main__':
    main()
