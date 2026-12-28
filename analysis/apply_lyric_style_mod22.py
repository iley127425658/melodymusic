import os
import shutil
import sys

ROOT = r'D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41'
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
from apply_diag_hooks import compile_java

BACKUP_DIR = os.path.join(ROOT, 'patch_backup', 'mod22_before')


def backup_rel(rel):
    os.makedirs(BACKUP_DIR, exist_ok=True)
    dst = os.path.join(BACKUP_DIR, rel.replace('/', '__'))
    if not os.path.exists(dst):
        shutil.copy2(os.path.join(ROOT, rel), dst)


def patch_j14():
    rel = 'apk_decoded/smali/j14.smali'
    path = os.path.join(ROOT, rel)
    backup_rel(rel)
    # Always start from clean pre-mod22 backup so re-runs cannot leave stale malformed hooks
    shutil.copy2(os.path.join(BACKUP_DIR, rel.replace('/', '__')), path)
    txt = open(path, encoding='utf-8').read()

    desc_types = [
        'Ljava/lang/Object;',
        'Landroid/graphics/Canvas;',
        'Ljava/lang/Object;',
        'Landroid/text/StaticLayout;',
        'Landroid/text/TextPaint;',
        '[F',
        'F', 'F', 'F', 'F',
        'I', 'I',
        'Ljava/lang/Object;',
        'Ljava/lang/Object;',
    ]
    assert len(desc_types) == 14
    desc = '(' + ''.join(desc_types) + ')Z'

    hook_call = (
        '    invoke-static/range {p0 .. p13}, Laurabuyfix/LyricStyleFx;->onWordDraw'
        + desc
        + '\n'
    )
    if 'Laurabuyfix/LyricStyleFx;->onWordDraw' in txt:
        print('j14.a already hooked')
        return

    method_sig = '.method public final a(Landroid/graphics/Canvas;Liy3;Landroid/text/StaticLayout;Landroid/text/TextPaint;[FFFFFIILcm2;Lrh5;)V'
    idx = txt.find(method_sig)
    assert idx != -1, 'j14.a signature not found'
    end = txt.find('.end method', idx)
    assert end != -1
    body = txt[idx:end]
    assert '    .locals 39\n' in body, 'unexpected j14.a .locals'
    new_body = body.replace('    .locals 39\n', '    .locals 40\n', 1)
    snippet = (
        '\n    # LyricStyleFx custom lyric text styles (returns true when handled)\n'
        + hook_call
        + '    move-result v39\n\n'
        + '    if-eqz v39, :lyric_style_fx_orig\n\n'
        + '    return-void\n\n'
        + '    :lyric_style_fx_orig\n\n'
    )
    insert_pos = new_body.index('\n') + 1
    # Insert right after the replaced .locals line
    locals_pos = new_body.index('    .locals 40\n') + len('    .locals 40\n')
    new_body = new_body[:locals_pos] + snippet + new_body[locals_pos:]
    txt = txt[:idx] + new_body + txt[end:]
    open(path, 'w', encoding='utf-8').write(txt)
    print('patched j14.a hook OK, desc =', '(' + ''.join(desc_types) + ')Z')


def patch_n24():
    rel = 'apk_decoded/smali/n24.smali'
    path = os.path.join(ROOT, rel)
    backup_rel(rel)
    txt = open(path, encoding='utf-8').read()
    if 'LyricStyleMenu;->append' in txt:
        print('n24 already hooked')
        return
    anchor = '    invoke-static {v14, v14}, Laurabuyfix/SettingsMenu;->appendLyricCard(Ljava/lang/Object;Ljava/lang/Object;)V\n'
    assert txt.count(anchor) == 1, 'n24 appendLyricCard anchor count=' + str(txt.count(anchor))
    hook = anchor + '\n    invoke-static {v14}, Laurabuyfix/LyricStyleMenu;->append(Ljava/lang/Object;)V\n'
    txt = txt.replace(anchor, hook, 1)
    open(path, 'w', encoding='utf-8').write(txt)
    print('patched n24 hook OK')


if __name__ == '__main__':
    patch_j14()
    patch_n24()
    compile_java()
