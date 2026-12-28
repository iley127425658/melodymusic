# -*- coding: utf-8 -*-
"""mod23_12: label-filtered inner track canvas tagQ in qh5.o and dk2.m.

Uses setTrackLabel via invoke-static/range {p1 .. p1} (works for high param registers
like v22/v34) immediately followed by 1-arg tagQ on low local register v3/v5.
Idempotent; touches no protected smali files.
"""
import io
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

NEW_2ARG_CALL = 'Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;'
SET_LABEL = '    invoke-static/range {p1 .. p1}, Laurabuyfix/AuraViz;->setTrackLabel(Ljava/lang/Object;)V\n'
TAG1 = 'Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;)Ljava/lang/Object;'


def read_u(rel):
    with io.open(os.path.join(ROOT, rel), 'r', encoding='utf-8') as f:
        return f.read().replace('\r\n', '\n')


def write_u(rel, s):
    with io.open(os.path.join(ROOT, rel), 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def patch_one(rel, reg, method_sig, d9_call):
    s = read_u(rel)
    want = SET_LABEL + '    invoke-static {%s}, %s\n    move-result-object %s\n' % (reg, TAG1, reg)
    if want in s:
        print(rel, 'already patched cleanly')
        return
    mstart = s.index(method_sig)
    mend = s.index('.end method', mstart)
    body = s[mstart:mend]
    # Strip any prior tagQ / setTrackLabel block on this register
    import re
    # remove 2-arg form
    pat2 = re.compile(r'\s*invoke-static \{p1, ' + reg + r'\}, ' + re.escape(NEW_2ARG_CALL) + r'\n\s*move-result-object ' + reg + r'\n')
    body2, n2 = pat2.subn('\n', body)
    # remove 1-arg + optional setTrackLabel form
    pat1 = re.compile(
        r'\n?[ \t]*invoke-static/range \{p1 \.\. p1\}, Laurabuyfix/AuraViz;->setTrackLabel\(Ljava/lang/Object;\)V\n'
        r'[ \t]*invoke-static \{' + reg + r'\}, ' + re.escape(TAG1) + r'\n'
        r'[ \t]*move-result-object ' + reg + r'\n')
    body2, n1 = pat1.subn('\n', body2)
    if 'Laurabuyfix/AuraViz;->tagQ' in body2:
        raise RuntimeError(rel + ': unexpected leftover tagQ in method')
    if body2.count(d9_call) != 1:
        raise RuntimeError(rel + ': d9.b target count != 1')
    # insert right before d9.b with matching indentation
    idx = body2.index(d9_call)
    line_start = body2.rindex('\n', 0, idx) + 1
    body2 = body2[:line_start] + want + body2[line_start:]
    s = s[:mstart] + body2 + s[mend:]

    bak_dir = os.path.join(ROOT, 'patch_backup', 'mod23_12_before')
    if not os.path.isdir(bak_dir):
        os.makedirs(bak_dir)
    dst = os.path.join(bak_dir, os.path.basename(rel) + '.cur12')
    write_u(rel, s)
    print(rel, 'patched OK (replaced prior=%d/%d)' % (n2, n1))


def main():
    patch_one('apk_decoded/smali/qh5.smali', 'v3',
              '.method public static final o(FLjava/lang/String;Lkf4;',
              'invoke-static {v3, v9, v10, v15}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V')
    patch_one('apk_decoded/smali/dk2.smali', 'v5',
              '.method public static final m(FLjava/lang/String;Lvi5;Lkf4;',
              'invoke-static {v5, v6, v9, v0}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V')
    import apply_diag_hooks as adh
    import build_mod
    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_12.apk')


if __name__ == '__main__':
    main()
