# -*- coding: utf-8 -*-
import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
from apply_diag_hooks import compile_java

DEC = os.path.join(ROOT, 'apk_decoded')
BAK = os.path.join(ROOT, 'patch_backup', 'startup_fix1_before')


def read_utf8(p):
    return open(p, encoding='utf-8').read()


def write_utf8(p, s):
    open(p, 'w', encoding='utf-8').write(s)


def backup_once(rel, dst_name):
    os.makedirs(BAK, exist_ok=True)
    dst = os.path.join(BAK, dst_name)
    if not os.path.exists(dst):
        shutil.copy2(os.path.join(ROOT, rel), dst)


def patch_dj2():
    # Restore exact pre-mod21 dj2 (SongLocate hook proven on device through mod20)
    src = os.path.join(ROOT, 'patch_backup', 'mod21_before', 'dj2.smali')
    dst = os.path.join(DEC, 'smali', 'dj2.smali')
    backup_once('apk_decoded/smali/dj2.smali', 'dj2.smali.mod22')
    shutil.copy2(src, dst)
    txt = read_utf8(dst)
    assert 'LocateNow' not in txt
    assert 'Laurabuyfix/SongLocate;->onLazyColumn' in txt
    print('dj2 restored to pre-mod21 SongLocate baseline')


def patch_j14():
    rel_clean = os.path.join(ROOT, 'patch_backup', 'mod22_before', 'apk_decoded__smali__j14.smali')
    path = os.path.join(DEC, 'smali', 'j14.smali')
    txt = read_utf8(rel_clean)
    method_sig = '.method public final a(Landroid/graphics/Canvas;Liy3;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILcm2;Lrh5;)V'
    idx = txt.find(method_sig)
    assert idx != -1
    end = txt.find('.end method', idx)
    body = txt[idx:end]
    assert '    .locals 39\n' in body
    for lbl in (':aura_tc_j14_s', ':aura_tc_j14_e', ':aura_tc_j14_c', ':aura_tc_j14_done', ':lyric_style_fx_orig'):
        assert lbl not in txt

    desc = '(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILjava/lang/Object;Ljava/lang/Object;)Z'
    head = (
        '    .locals 41\n\n'
        '    :aura_tc_j14_s\n'
        '    invoke-static/range {p0 .. p13}, Laurabuyfix/LyricStyleFx;->onWordDraw' + desc + '\n'
        '    move-result v39\n'
        '    :aura_tc_j14_e\n'
        '    if-eqz v39, :lyric_style_fx_orig\n\n'
        '    return-void\n\n'
        '    goto :aura_tc_j14_done\n\n'
        '    :aura_tc_j14_c\n'
        '    move-exception v40\n'
        '    invoke-static/range {v40 .. v40}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V\n\n'
        '    :aura_tc_j14_done\n'
        '    :lyric_style_fx_orig\n'
    )
    locals_pos = body.index('    .locals 39\n') + len('    .locals 39\n')
    orig_after_locals = body[locals_pos:]
    inner = head + orig_after_locals
    inner = inner.rstrip('\n') + '\n\n    .catchall {:aura_tc_j14_s .. :aura_tc_j14_e} :aura_tc_j14_c\n\n'
    new_body = method_sig + '\n' + inner
    txt = txt[:idx] + new_body + txt[end:]
    write_utf8(path, txt)
    print('j14 patched with smali try/catch guard, .locals 41')


def patch_n24():
    clean = os.path.join(ROOT, 'patch_backup', 'mod22_before', 'apk_decoded__smali__n24.smali')
    path = os.path.join(DEC, 'smali', 'n24.smali')
    txt = read_utf8(clean)
    anchor = '    invoke-static {v14, v14}, Laurabuyfix/SettingsMenu;->appendLyricCard(Ljava/lang/Object;Ljava/lang/Object;)V\n'
    assert txt.count(anchor) == 1
    method_sig = '.method public final b(Ljava/lang/Object;)Ljava/lang/Object;'
    mpos = txt.find(method_sig)
    assert mpos != -1 and mpos < txt.find(anchor)
    mend = txt.find('.end method', mpos)
    mbody = txt[mpos:mend]
    assert '    .locals 16\n' in mbody
    assert 'v16' not in mbody

    repl = (
        anchor
        + '\n    :aura_tc_n24_s\n'
        + '    invoke-static {v14}, Laurabuyfix/LyricStyleMenu;->append(Ljava/lang/Object;)V\n'
        + '    :aura_tc_n24_e\n'
        + '    goto :aura_tc_n24_done\n\n'
        + '    :aura_tc_n24_c\n'
        + '    move-exception v16\n'
        + '    invoke-static/range {v16 .. v16}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V\n\n'
        + '    :aura_tc_n24_done\n'
    )
    new_mbody = mbody.replace('    .locals 16\n', '    .locals 17\n', 1).replace(anchor, repl, 1)
    new_mbody = new_mbody.rstrip('\n') + '\n\n    .catchall {:aura_tc_n24_s .. :aura_tc_n24_e} :aura_tc_n24_c\n\n'
    txt = txt[:mpos] + new_mbody + txt[mend:]
    write_utf8(path, txt)
    print('n24 patched with smali try/catch guard, .locals 17')


def patch_app():
    rel = 'apk_decoded/smali/btm/m/auraplayer/AuraApplication.smali'
    path = os.path.join(ROOT, rel)
    backup_once(rel, 'AuraApplication.smali')
    clean = os.path.join(BAK, 'AuraApplication.smali')
    txt = read_utf8(clean)
    method_sig = '.method public final onCreate()V'
    mpos = txt.find(method_sig)
    assert mpos != -1
    mend = txt.find('.end method', mpos)
    body = txt[mpos:mend]
    hook = '    invoke-static/range {p0 .. p0}, Laurabuyfix/StartupGuard;->install(Ljava/lang/Object;)V\n\n'
    cnt = body.count('    return-void')
    assert cnt >= 1, 'no return-void in onCreate'
    body = body.replace('    return-void', hook + '    return-void')
    txt = txt[:mpos] + body + txt[mend:]
    write_utf8(path, txt)
    print('AuraApplication StartupGuard.install hooked at %d onCreate exit(s)' % cnt)


if __name__ == '__main__':
    compile_java()
    patch_dj2()
    patch_j14()
    patch_n24()
    patch_app()
    print('ALL_STARTUP_FIX1_APPLIED')
