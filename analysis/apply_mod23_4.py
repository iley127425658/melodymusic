# -*- coding: utf-8 -*-
"""mod23_4: restore native SongLocate glass locate button (replacing LocateNow), add debounce & safer margin.

Idempotent: restores the two touched smali files from patch_backup/mod23_4_before before applying hooks.
Does not touch any of the 20 protected files and preserves all mod23_1/mod23_3 changes.
"""
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

import apply_diag_hooks as adh  # noqa: E402
import build_mod  # noqa: E402

BAK_DIR = os.path.join(ROOT, 'patch_backup', 'mod23_4_before')
FILES = ['smali/dj2.smali', 'smali_classes2/aurabuyfix/SongLocate.smali']


def read_norm(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def backup_if_missing():
    os.makedirs(BAK_DIR, exist_ok=True)
    for rel in FILES:
        dst = os.path.join(BAK_DIR, rel.replace('/', '_'))
        if not os.path.exists(dst):
            shutil.copy2(os.path.join(ROOT, 'apk_decoded', rel), dst)
            print('backed up', rel)
    # Also refresh dj2 backup if it is still pre-mod23_4 (contains LocateNow or original SongLocate) - once.
    # First-time backup above already captured pre-mod23_4 dj2.


def restore_from_backup(rel):
    src = os.path.join(BAK_DIR, rel.replace('/', '_'))
    dst = os.path.join(ROOT, 'apk_decoded', rel)
    shutil.copy2(src, dst)


def patch_dj2():
    rel = 'smali/dj2.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_norm(p)
    loc_block = (
        '    :aura_loc_try_s\n'
        '    invoke-static {v2, v15, v3, v13}, Laurabuyfix/LocateNow;->onLazyColumn(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n'
        '    :aura_loc_try_e\n'
        '    goto :aura_loc_done\n'
        '    :aura_loc_c\n'
        '    move-exception v40\n'
        '    invoke-static/range {v40 .. v40}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V\n'
        '    :aura_loc_done\n\n'
        '    .catchall {:aura_loc_try_s .. :aura_loc_try_e} :aura_loc_c\n'
    )
    orig_line = '    invoke-static {v2, v15, v3, v13}, Laurabuyfix/SongLocate;->onLazyColumn(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V\n'

    if loc_block in s:
        # replace inside enclosing method to restore .locals 40 cleanly
        pos = s.index(loc_block)
        ms = s.rfind('.method ', 0, pos)
        me = s.index('.end method', pos)
        body = s[ms:me]
        body = body.replace(loc_block, orig_line.rstrip('\n'), 1)
        # remove extra blank line left from block replacement
        body = body.replace(orig_line + '\n\n\n', orig_line + '\n\n', 1)
        assert '    .locals 41\n' in body, 'expected .locals 41 in dj2 hook method'
        body = body.replace('    .locals 41\n', '    .locals 40\n', 1)
        s = s[:ms] + body + s[me:]
    elif orig_line in s and 'LocateNow' not in s:
        pass
    else:
        raise AssertionError('dj2 hook pattern not found')

    assert 'LocateNow' not in s, 'LocateNow still referenced in dj2.smali'
    assert s.count('Laurabuyfix/SongLocate;->onLazyColumn') == 1
    write_lf(p, s)
    print('dj2.smali restored to SongLocate.onLazyColumn OK')


def patch_song_locate():
    rel = 'smali_classes2/aurabuyfix/SongLocate.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_norm(p)

    # 1) debounce tick hide/show branch
    if 'Laurabuyfix/LocateGuard;' not in s:
        i = s.index('.method private static tick()V')
        e = s.index('.end method', i)
        body = s[i:e]
        assert body.count('    if-eqz v0, :cond_b\n') == 1, body.count('    if-eqz v0, :cond_b\n')
        assert body.count('\n    :cond_b\n') == 1, body.count('\n    :cond_b\n')
        assert ':aura_sl_miss' not in body

        body = body.replace('    if-eqz v0, :cond_b\n', '    if-eqz v0, :aura_sl_miss\n', 1)
        old_miss = '    :cond_b\n    invoke-static {}, Laurabuyfix/SongLocate;->hideButtonAnimated()V\n'
        assert old_miss in body, 'miss branch tail not matched'
        new_miss = (
            '    :aura_sl_miss\n'
            '    invoke-static {v2}, Laurabuyfix/LocateGuard;->onMiss(Ljava/lang/Object;)Z\n'
            '    move-result v0\n'
            '    if-eqz v0, :goto_5\n'
            '    invoke-static {}, Laurabuyfix/SongLocate;->hideButtonAnimated()V\n'
        )
        body = body.replace(old_miss, new_miss, 1)

        old_show = '    invoke-static {v1, v0, v5}, Laurabuyfix/SongLocate;->showButton(Landroid/app/Activity;Ljava/lang/Object;I)V\n'
        assert body.count(old_show) == 1
        body = body.replace(old_show, '    invoke-static {}, Laurabuyfix/LocateGuard;->onHit()V\n' + old_show, 1)
        s = s[:i] + body + s[e:]

        # 2) default margin: 196dp so button sits above mini player bar
        j = s.index('.method private static defaultTopMargin(')
        je = s.index('.end method', j)
        jb = s[j:je]
        assert '    :cond_1\n' in jb and '0x43440000' not in jb
        jb = jb.replace('    :cond_1\n', '    :cond_1\n    const/high16 v1, 0x43440000    # 196.0f\n', 1)
        s = s[:j] + jb + s[je:]

        write_lf(p, s)
    else:
        print('SongLocate already patched, skipping (restored backup should not contain it)')

    s2 = read_norm(p)
    assert 'Laurabuyfix/LocateGuard;->onMiss' in s2 and '0x43440000' in s2
    print('SongLocate.smali debounce + margin patched OK')


def main():
    backup_if_missing()
    for rel in FILES:
        restore_from_backup(rel)
    patch_dj2()
    patch_song_locate()

    # sanity: ReportData mod23_1 hook still present (untouched)
    rd = read_norm(os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportData.smali'))
    assert 'ReportPatch' in rd, 'mod23_1 ReportData hook missing!'

    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_4.apk')


if __name__ == '__main__':
    main()
