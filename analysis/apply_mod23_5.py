# -*- coding: utf-8 -*-
"""mod23_5:
1) Completely remove song-locate feature:
   - Remove SongLocate.onLazyColumn hook line from dj2.smali
   - Remove all SongLocate*.smali class files (moved to backup outside apk_decoded)
   - Remove LocateNow.java / LocateGuard.java from patch_src (moved to backup outside patch_src)
2) Audio visualizer:
   - Anchor time labels S via new AuraViz.tagS modifier on qh5.Q's S() call (tag 4)
   - Java AuraViz updated to 2 positions only, tighter transparency, strict non-occluding clip bounds.

Idempotent. Preserves mod23_1, mod23_2, mod23_3 changes and all 20 protected files.
"""
import glob
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

import apply_diag_hooks as adh  # noqa: E402
import build_mod  # noqa: E402

BACKUP_DIR = os.path.join(ROOT, 'patch_backup', 'mod23_5_before')
LOCATE_BAK = os.path.join(ROOT, 'patch_backup', 'locate_removed')


def read_lf(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def patch_dj2_remove_locate():
    p = os.path.join(ROOT, 'apk_decoded', 'smali', 'dj2.smali')
    s = read_lf(p)
    lines = s.split('\n')
    out = []
    removed = 0
    for ln in lines:
        if 'Laurabuyfix/SongLocate;->onLazyColumn' in ln or 'Laurabuyfix/LocateNow;' in ln:
            removed += 1
            continue
        out.append(ln)
    s2 = '\n'.join(out)
    # collapse accidental 3+ consecutive blank lines created by removal
    while '\n\n\n' in s2:
        s2 = s2.replace('\n\n\n', '\n\n')
    assert 'SongLocate' not in s2 and 'LocateNow' not in s2, 'locate call still in dj2'
    write_lf(p, s2)
    print('dj2.smali locate hook removed (removed lines=%d)' % removed)


def move_locate_classes_out():
    sdir = os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix')
    bdir = os.path.join(LOCATE_BAK, 'smali_classes2', 'aurabuyfix')
    os.makedirs(bdir, exist_ok=True)
    moved = []
    for p in sorted(glob.glob(os.path.join(sdir, 'SongLocate*.smali'))):
        dst = os.path.join(bdir, os.path.basename(p))
        if os.path.exists(dst):
            os.remove(dst)
        shutil.move(p, dst)
        moved.append(os.path.basename(p))
    left = glob.glob(os.path.join(sdir, 'SongLocate*.smali'))
    assert not left, 'SongLocate smali files remain'
    print('moved SongLocate smali count:', len(moved))

    jdir = os.path.join(ROOT, 'patch_src', 'src', 'aurabuyfix')
    jbdir = os.path.join(LOCATE_BAK, 'java')
    os.makedirs(jbdir, exist_ok=True)
    for name in ['LocateNow.java', 'LocateGuard.java']:
        src = os.path.join(jdir, name)
        if os.path.exists(src):
            dst = os.path.join(jbdir, name)
            if os.path.exists(dst):
                os.remove(dst)
            shutil.move(src, dst)
            print('moved java source out of patch_src:', name)

    # sanity: no Java patch source references removed locate classes
    for fn in os.listdir(jdir):
        if fn.endswith('.java'):
            t = read_lf(os.path.join(jdir, fn))
            for kw in ['SongLocate', 'LocateNow', 'LocateGuard']:
                assert kw not in t, '%s still references %s' % (fn, kw)


def patch_qh5_tag_s():
    rel = 'smali/qh5.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    bp = os.path.join(BACKUP_DIR, 'smali_qh5.smali')
    os.makedirs(BACKUP_DIR, exist_ok=True)
    if not os.path.exists(bp):
        shutil.copy2(p, bp)
        print('backed up qh5.smali for mod23_5')
    # Restore from pre-tagS backup for clean idempotency
    s = read_lf(bp)

    anchor = (
        '    move-object v7, v13\n'
        '\n'
        '    .line 912\n'
    )
    assert s.count(anchor) == 1, 'tagS anchor count: %d' % s.count(anchor)
    repl = (
        '    move-object v7, v13\n'
        '\n'
        '    invoke-static {v7}, Laurabuyfix/AuraViz;->tagS(Ljava/lang/Object;)Ljava/lang/Object;\n'
        '\n'
        '    move-result-object v7\n'
        '\n'
        '    .line 912\n'
    )
    s = s.replace(anchor, repl, 1)
    assert s.count('Laurabuyfix/AuraViz;->tagS(') == 1
    write_lf(p, s)
    print('qh5.smali tagS hook added OK')


def main():
    patch_dj2_remove_locate()
    move_locate_classes_out()
    patch_qh5_tag_s()

    # sanity: existing hooks intact
    rd = read_lf(os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportData.smali'))
    assert 'ReportPatch' in rd, 'mod23_1 ReportData hook missing'
    u8 = read_lf(os.path.join(ROOT, 'apk_decoded', 'smali', 'u8.smali'))
    assert 'Laurabuyfix/CanvasSafe;' in read_lf(os.path.join(ROOT, 'apk_decoded', 'smali', 'y7.smali'))
    assert 'move-object/from16 v7, v3' in u8

    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_5.apk')


if __name__ == '__main__':
    main()
