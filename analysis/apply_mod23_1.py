# -*- coding: utf-8 -*-
"""
mod23_1 incremental patch (idempotent, restores ReportData*.smali from mod23_1_before backup):
1. ReportData.compute: exclude "Other" genre from aggregation (pie, legend, topGenreLabel, pct total).
2. Hook ReportData.setListener + ReportData$5.run (notifyTask) -> ReportPatch.schedule() to:
   - replace genre footer text with 基于本音乐的听歌流派统计
   - apply unified blur (22px px-equivalent dp) on LiquidGlassTabs bgGlass + indGlass
Protected 20 mod13 rollback smali files are never touched.
"""
import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks as adh
import build_mod

DEC = os.path.join(ROOT, 'apk_decoded')
BK = os.path.join(ROOT, 'patch_backup', 'mod23_1_before')
FILES = [
    'smali_classes2/aurabuyfix/ReportData.smali',
    'smali_classes2/aurabuyfix/ReportData$5.smali',
]


def read_utf8(p):
    with open(p, 'r', encoding='utf-8', newline='') as f:
        return f.read().replace('\r\n', '\n')


def write_utf8(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def restore_backups():
    for rel in FILES:
        dst_bk = os.path.join(BK, rel)
        if not os.path.exists(dst_bk):
            os.makedirs(os.path.dirname(dst_bk), exist_ok=True)
            shutil.copy2(os.path.join(DEC, rel), dst_bk)
    for rel in FILES:
        shutil.copy2(os.path.join(BK, rel), os.path.join(DEC, rel))
    print('Restored clean mod23_1_before backups')


def patch_report_data(text):
    old_anchor = '    if-nez v15, :cond_16\n\n    .line 283\n'
    new_anchor = (
        '    if-nez v15, :cond_16\n\n'
        '    const-string v15, "Other"\n\n'
        '    invoke-virtual {v15, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z\n\n'
        '    move-result v15\n\n'
        '    if-nez v15, :goto_f\n\n'
        '    .line 283\n'
    )
    assert text.count(old_anchor) == 1, text.count(old_anchor)
    text = text.replace(old_anchor, new_anchor, 1)

    # setListener hook
    h = text.index('.method public static setListener(')
    e = text.index('.end method', h)
    body = text[h:e]
    assert body.count('    return-void\n') == 1
    body = body.replace('    return-void\n',
                        '    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V\n\n    return-void\n', 1)
    text = text[:h] + body + text[e:]
    return text


def patch_report_data_notify(text):
    h = text.index('.method public run()V')
    e = text.index('.end method', h)
    body = text[h:e]
    old = '    :cond_0\n    return-void\n'
    assert body.count(old) == 1
    body = body.replace(old,
                        '    :cond_0\n    invoke-static {}, Laurabuyfix/ReportPatch;->schedule()V\n\n    return-void\n', 1)
    return text[:h] + body + text[e:]


def main():
    print('Step 1: compile patch Java -> classes3 dex')
    adh.compile_java()

    print('Step 2: restore backups and patch ReportData smali')
    restore_backups()
    p_rd = os.path.join(DEC, FILES[0])
    write_utf8(p_rd, patch_report_data(read_utf8(p_rd)))
    p_n5 = os.path.join(DEC, FILES[1])
    write_utf8(p_n5, patch_report_data_notify(read_utf8(p_n5)))

    print('Step 3: build APK')
    build_mod.main('AliveSmusic_V3.9.6-mod23_1.apk')


if __name__ == '__main__':
    main()
