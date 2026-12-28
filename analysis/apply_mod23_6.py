# -*- coding: utf-8 -*-
"""mod23_6:
1) Audio visualizer: fix anchor lookup via nd3 interface (r() packed IntSize + m([F)V),
   align bar span exactly with progress track left/right, boost amplitude, strict clip bounds.
2) Lyric styles: rewrite LyricStyleFx with StaticLayout line-accurate run drawing and 4 clean modes.
3) Listening stats: clean "Other" at ReportData.compute return via ReportPatch.cleanStats,
   plus persistent UI footer/tab-blur enforcement inside ReportPatch.
Idempotent. Does not touch the 20 protected files.
"""
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))

import apply_diag_hooks as adh  # noqa: E402
import build_mod  # noqa: E402

BACKUP_DIR = os.path.join(ROOT, 'patch_backup', 'mod23_6_before')
REPORT_DATA = os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportData.smali')


def read_lf(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def patch_report_data_clean_stats():
    os.makedirs(BACKUP_DIR, exist_ok=True)
    bp = os.path.join(BACKUP_DIR, 'ReportData.smali')
    if not os.path.exists(bp):
        shutil.copy2(REPORT_DATA, bp)
        print('backed up ReportData.smali to mod23_6_before')

    s = read_lf(REPORT_DATA)
    if 'Laurabuyfix/ReportPatch;->cleanStats(Ljava/lang/Object;)V' in s:
        assert s.count('Laurabuyfix/ReportPatch;->cleanStats(Ljava/lang/Object;)V') == 1
        print('cleanStats hook already present, skip')
        return

    m_start = '.method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;'
    i = s.index(m_start)
    j = s.index('.end method', i)
    body = s[i:j]
    assert body.count('return-object v1') == 1, 'unexpected compute return v1 count'

    tail_anchor = '    :cond_24\n    return-object v1\n'
    assert body.endswith(tail_anchor), 'unexpected compute tail: %r' % body[-120:]
    new_tail = (
        '    :cond_24\n'
        '    invoke-static {v1}, Laurabuyfix/ReportPatch;->cleanStats(Ljava/lang/Object;)V\n'
        '\n'
        '    return-object v1\n'
    )
    body2 = body[:-len(tail_anchor)] + new_tail
    s2 = s[:i] + body2 + s[j:]
    assert s2.count('ReportPatch;->schedule()V') == 1, 'existing schedule hook disturbed'
    write_lf(REPORT_DATA, s2)
    print('ReportData.compute cleanStats hook added OK')


def main():
    patch_report_data_clean_stats()

    # Targeted sanity on existing hooks we depend on (no full smali scans).
    rd5 = read_lf(os.path.join(ROOT, 'apk_decoded', 'smali_classes2', 'aurabuyfix', 'ReportData$5.smali'))
    assert 'ReportPatch;->schedule()V' in rd5, 'ReportData$5 schedule hook missing'
    j14 = read_lf(os.path.join(ROOT, 'apk_decoded', 'smali', 'j14.smali'))
    assert 'LyricStyleFx;->onWordDraw(' in j14, 'j14 lyric hook missing'
    qh5 = read_lf(os.path.join(ROOT, 'apk_decoded', 'smali', 'qh5.smali'))
    assert 'AuraViz;->tagS(' in qh5 and 'AuraViz;->tagV(' in qh5, 'qh5 viz hooks missing'

    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_6.apk')


if __name__ == '__main__':
    main()
