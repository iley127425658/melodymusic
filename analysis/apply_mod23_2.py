# -*- coding: utf-8 -*-
"""mod23_2:
1. Fix fatal smali register bug in gk0/vk0 (composer moved to v16 before long J overwrites v14..v15;
   previous patch read v15 = low 32 bits of color long as Object composer -> memory corruption / native crash).
2. Rebuild classes3.dex with native-composable settings panels (h21.c / h21.f / pf2.d).
Runs incrementally on current apk_decoded so mod23_1 ReportData patches stay intact.
"""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks as adh
import build_mod


def read_u(p):
    with open(p, 'r', encoding='utf-8', newline='') as f:
        return f.read().replace('\r\n', '\n')


def write_u(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def main():
    # 1. Sync apply_mod23.py source so future replays produce correct code
    am_path = os.path.join(ROOT, 'analysis', 'apply_mod23.py')
    am = read_u(am_path)
    if 'move-object/from16 v50, v15' in am:
        assert am.count('move-object/from16 v50, v15') == 1
        am = am.replace('move-object/from16 v50, v15', 'move-object/from16 v50, v16', 1)
    if 'invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields' in am:
        assert am.count('invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields') == 1
        am = am.replace('invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields',
                        'invoke-static {v16, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields', 1)
    write_u(am_path, am)

    # 2. Patch live decoded smali (idempotent)
    gk0_p = os.path.join(ROOT, 'apk_decoded', 'smali', 'gk0.smali')
    gk0 = read_u(gk0_p)
    if 'move-object/from16 v50, v15' in gk0:
        assert gk0.count('move-object/from16 v50, v15') == 1
        gk0 = gk0.replace('move-object/from16 v50, v15', 'move-object/from16 v50, v16', 1)
        write_u(gk0_p, gk0)
    assert 'move-object/from16 v50, v16' in gk0

    vk0_p = os.path.join(ROOT, 'apk_decoded', 'smali', 'vk0.smali')
    vk0 = read_u(vk0_p)
    if 'invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields' in vk0:
        assert vk0.count('invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields') == 1
        vk0 = vk0.replace('invoke-static {v15, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields',
                          'invoke-static {v16, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields', 1)
        write_u(vk0_p, vk0)
    assert 'invoke-static {v16, v6}, Laurabuyfix/ArtistAlbumFx;->appendAlbumExtraFields' in vk0
    print('smali gk0/vk0 composer register fixed -> v16')

    # 3. Verify mod23_1 ReportData hooks still intact (never touched by this script)
    rd = read_u(os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportData.smali'))
    assert 'Laurabuyfix/ReportPatch;->schedule()V' in rd, 'ReportPatch schedule missing in ReportData'
    assert 'equalsIgnoreCase' in rd and '"Other"' in rd, 'ReportData Other filter missing'

    # 4. Compile patch Java -> classes3 dex
    adh.compile_java()

    # 5. Build & sign APK
    out_name = 'AliveSmusic_V3.9.6-mod23_2.apk'
    build_mod.main(out_name)
    print('BUILT:', os.path.join(ROOT, out_name))


if __name__ == '__main__':
    main()
