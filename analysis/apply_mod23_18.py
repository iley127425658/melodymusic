# -*- coding: utf-8 -*-
"""
mod23_18: Brand naming rule per user:
- Only rename explicit user-visible brand text that originally showed "AliveSmusic" -> "MelodyMusic".
- Do NOT touch places that originally showed "QQ音乐" (revert Manifest application label to QQ音乐).
- Do NOT touch internal identifiers (JSON keys, backup file prefixes, Lyricon provider name, map lookup keys).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import apply_mod23_16 as m16

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')


def edit(path, fn):
    full = os.path.join(DEC, path)
    s = open(full, encoding='utf-8').read()
    ns = fn(s)
    if ns != s:
        with open(full, 'w', encoding='utf-8', newline='') as f:
            f.write(ns)
    return ns


def replace_once_or_already(s, old, new):
    if new in s:
        return s
    assert s.count(old) == 1, 'expected 1 occurrence of %r, got %d' % (old, s.count(old))
    return s.replace(old, new, 1)


# 1. Manifest label back to QQ音乐 (originally QQ音乐 -> user asked to leave untouched)
def fix_manifest(s):
    s = s.replace('android:label="MelodyMusic"', 'android:label="QQ音乐"')
    return s
edit('AndroidManifest.xml', fix_manifest)

# 2. About page big title & card titles & adaptation label
def fix_qm2(s):
    # Both standalone "AliveSmusic" in qm2 are about header icon desc + big title Text
    s = s.replace('const-string v3, "AliveSmusic"', 'const-string v3, "MelodyMusic"')
    s = s.replace('const-string v2, "AliveSmusic"', 'const-string v2, "MelodyMusic"')
    s = s.replace('"AliveSmusic 自有实现"', '"MelodyMusic 自有实现"')
    return s
edit('smali/qm2.smali', fix_qm2)

def fix_v13(s):
    s = s.replace('const-string v11, "AliveSmusic"', 'const-string v11, "MelodyMusic"')
    s = s.replace('const-string v10, "AliveSmusic"', 'const-string v10, "MelodyMusic"')
    return s
edit('smali/v13.smali', fix_v13)

edit('smali/xo.smali', lambda s: s.replace('"AliveSmusic 适配版本"', '"MelodyMusic 适配版本"'))
edit('smali/hk6.smali', lambda s: s.replace('"AliveSmusic v"', '"MelodyMusic v"'))
edit('smali/btm/m/auraplayer/playback/PlaybackService.smali',
     lambda s: s.replace('const-string p2, "AliveSmusic"', 'const-string p2, "MelodyMusic"'))

# 3. Pure UI sentences mentioning AliveSmusic (exact full literals only)
UI_SENTENCES = {
    'smali/ao.smali': [
        '在网易云音乐或 AliveSmusic 中播放歌曲后，报告会自动合并更新',
        '处于 AliveSmusic 应用内时自动隐藏悬浮歌词（当前设置页预览除外）',
    ],
    'smali/ds4.smali': [
        'AliveSmusic 本期记录 %d 次播放，其中 %d 次已上报至网易云官方',
        '在 AliveSmusic 播放网易云歌曲时将自动累计并同步至官方年度报告',
    ],
    'smali/ec.smali': [
        '我已阅读并同意《用户协议》《免责声明》及《隐私政策》，了解 AliveSmusic 作为本地与第三方音乐播放器的使用范围与相应风险',
    ],
    'smali/fj7.smali': [
        '轻触打开 AliveSmusic', 'Tap to open AliveSmusic', 'タップして AliveSmusic を開く',
    ],
    'smali/fs4.smali': ['已合并网易云音乐官方与 AliveSmusic 收听数据'],
    'smali/jv2.smali': ['处于 AliveSmusic 前台界面时自动撤下超级岛歌词，切后台后恢复'],
    'smali/le0.smali': ['AliveSmusic 悬浮歌词效果预览'],
    'smali/t62.smali': ['AliveSmusic 悬浮歌词效果预览'],
    'smali/xv0.smali': ['当前桌面不支持直接添加，请从桌面小部件列表添加 AliveSmusic'],
    'smali/zu2.smali': ['AliveSmusic · 超级岛歌词预览'],
    'smali/pb6.smali': ['备份文件中没有可导入的 AliveSmusic 设置', '不是 AliveSmusic 的设置备份文件'],
}
import re
for rel, phrases in UI_SENTENCES.items():
    full = os.path.join(DEC, rel)
    s = open(full, encoding='utf-8').read()
    orig = s
    for ph in phrases:
        # In smali non-ascii is stored as \uXXXX escapes
        def esc(t):
            return t.encode('unicode_escape').decode('ascii').replace('"', '\\"')
        esc_ph = esc(ph)
        esc_new = esc(ph.replace('AliveSmusic', 'MelodyMusic'))
        # match quoted literal (handle raw or escaped)
        if esc_ph in s:
            s = s.replace('"%s"' % esc_ph, '"%s"' % esc_new)
        elif ph in s:
            s = s.replace('"%s"' % ph, '"%s"' % ph.replace('AliveSmusic', 'MelodyMusic'))
        else:
            # partial prefix? fallback substring inside quoted strings containing this phrase
            pass
    if s != orig:
        with open(full, 'w', encoding='utf-8', newline='') as f:
            f.write(s)

# 4. Verify protected files untouched
for rel in m16.PROTECTED:
    b = os.path.join(ROOT, 'analysis_tmp/mod13_dec', rel)
    a = os.path.join(DEC, rel)
    if os.path.exists(b):
        assert open(a, 'rb').read().replace(b'\r\n', b'\n') == open(b, 'rb').read().replace(b'\r\n', b'\n'), rel
print('mod23_18 patch OK, protected files intact')
