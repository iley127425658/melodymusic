# -*- coding: utf-8 -*-
"""mod23_9:
- Remove outer tagQ hook on R's modifier v12 (outer slider width was ~1089px vs inner Canvas track 1034px).
- Attach tagQ directly to inner track Canvas draw modifier:
    qh5.o : wrap v3 right before d9.b(v3, v9, v10, v15)
    dk2.m : wrap v5 right before d9.b(v5, v6, v9, v0)
- Java AuraViz uses proven window->VizView local subtraction and keeps the 4 distinct styles.
"""
import io
import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

TAGQ = 'Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;)Ljava/lang/Object;'


def read_u(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_u(p, s):
    with open(p, 'wb') as f:
        f.write(s.replace('\n', '\r\n').encode('utf-8'))


def patch():
    backup_dir = os.path.join('patch_backup', 'mod23_9_before')
    if not os.path.isdir(backup_dir):
        os.makedirs(backup_dir)

    qh5_p = os.path.join('apk_decoded', 'smali', 'qh5.smali')
    dk2_p = os.path.join('apk_decoded', 'smali', 'dk2.smali')

    qh5 = read_u(qh5_p)
    dk2 = read_u(dk2_p)

    if TAGQ not in qh5 and 'd9;->b(Lkf4;Lnc2;Lyd2;I)V' in qh5:
        pass

    # 1. Remove old tagQ wrapper on R's v12 (exact block produced by previous hook):
    #    invoke-static {v12}, ...->tagQ(...)
    #    move-result-object v12
    old_r = (
        '    invoke-static {v12}, Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;)Ljava/lang/Object;\n'
        '    move-result-object v12\n\n'
        '    invoke-static/range {v0 .. v17}, Lqh5;->R('
    )
    if old_r in qh5:
        shutil.copy2(qh5_p, os.path.join(backup_dir, 'qh5.smali'))
        qh5 = qh5.replace(old_r, '    invoke-static/range {v0 .. v17}, Lqh5;->R(', 1)

    # Fallback in case line endings/blank lines differ slightly
    if old_r not in qh5 and ('    invoke-static {v12}, ' + TAGQ) in qh5:
        target = '    invoke-static {v12}, ' + TAGQ
        idx = qh5.index(target)
        end_idx = qh5.index('move-result-object v12', idx) + len('move-result-object v12')
        # also consume following blank lines
        while end_idx < len(qh5) and qh5[end_idx] in '\r\n':
            end_idx += 1
        qh5 = qh5[:idx] + qh5[end_idx:]
        if not os.path.exists(os.path.join(backup_dir, 'qh5.smali')):
            shutil.copy2(qh5_p, os.path.join(backup_dir, 'qh5.smali'))

    # 2. Inner track Canvas in qh5.o
    anchor_o = '    invoke-static {v3, v9, v10, v15}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V'
    wrap_o = '    invoke-static {v3}, ' + TAGQ + '\n    move-result-object v3\n'
    if wrap_o not in qh5:
        assert qh5.count(anchor_o) == 1, 'qh5 d9.b anchor not unique'
        shutil.copy2(qh5_p, os.path.join(backup_dir, 'qh5.smali'))
        qh5 = qh5.replace(anchor_o, wrap_o + '\n' + anchor_o, 1)

    # 3. Inner track Canvas in dk2.m
    anchor_m = '    invoke-static {v5, v6, v9, v0}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V'
    wrap_m = '    invoke-static {v5}, ' + TAGQ + '\n    move-result-object v5\n'
    if wrap_m not in dk2:
        assert dk2.count(anchor_m) == 1, 'dk2 d9.b anchor not unique'
        shutil.copy2(dk2_p, os.path.join(backup_dir, 'dk2.smali'))
        dk2 = dk2.replace(anchor_m, wrap_m + '\n' + anchor_m, 1)

    write_u(qh5_p, qh5)
    write_u(dk2_p, dk2)

    # Verify
    q2 = read_u(qh5_p)
    d2 = read_u(dk2_p)
    assert q2.count('Laurabuyfix/AuraViz;->tagQ(') == 1, 'qh5 should have exactly 1 inner tagQ'
    assert d2.count('Laurabuyfix/AuraViz;->tagQ(') == 1, 'dk2 should have exactly 1 inner tagQ'
    print('smali inner tagQ hooks OK')


if __name__ == '__main__':
    patch()
    import apply_diag_hooks as adh
    import build_mod
    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_9.apk')
