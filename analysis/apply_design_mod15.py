#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""mod15: fix buy-page outer top bar skip under Compose subcomposition."""
import os
import shutil

BAK_DIR = 'patch_backup/design_mod15'
os.makedirs(BAK_DIR, exist_ok=True)


def load(rel):
    with open(rel, 'rb') as f:
        raw = f.read()
    crlf = b'\r\n' in raw
    text = raw.decode('utf-8').replace('\r\n', '\n')
    return text, crlf


def save(rel, text, crlf):
    if crlf:
        text = text.replace('\n', '\r\n')
    with open(rel, 'wb') as f:
        f.write(text.encode('utf-8'))


def backup(rel):
    dst = os.path.join(BAK_DIR, rel.replace('/', '__').replace('\\', '__'))
    if not os.path.exists(dst):
        shutil.copy2(rel, dst)


# 1. ut2: check identity of ut2.C in DesignTokens skip table
rel = 'apk_decoded/smali/ut2.smali'
backup(rel)
s, crlf = load(rel)
if 'shouldSkipOuterTopBarTitle' in s:
    print('ut2 already patched')
else:
    old = (
        '    move-object/from16 v68, v2\n'
        '\n'
        '    const/4 v2, 0x0\n'
        '\n'
        '    invoke-static {}, Laurabuyfix/DesignTokens;->shouldSkipOuterTopBar()Z\n'
        '\n'
        '    move-result v68'
    )
    new = (
        '    move-object/from16 v68, v2\n'
        '\n'
        '    invoke-static/range {v68 .. v68}, Laurabuyfix/DesignTokens;->shouldSkipOuterTopBarTitle(Ljava/lang/Object;)Z\n'
        '\n'
        '    move-result v68'
    )
    assert s.count(old) == 1, 'ut2 old block count = %d' % s.count(old)
    s = s.replace(old, new)
    assert 'shouldSkipOuterTopBar()Z' not in s
    save(rel, s, crlf)
    print('ut2 patched OK')

# 2. zy: record title reference identity without mutating v0 or resetting after ku2.a
rel = 'apk_decoded/smali/zy.smali'
backup(rel)
s, crlf = load(rel)
if 'markSkipOuterTopBar' in s:
    print('zy already patched')
else:
    old = (
        '    move-object/from16 v85, v87\n'
        '\n'
        '    invoke-static/range {v85 .. v85}, Laurabuyfix/Bridge;->shouldSkipOuterTopBar(Ljava/lang/String;)Z\n'
        '\n'
        '    move-result v85\n'
        '\n'
        '    invoke-static/range {v85 .. v85}, Laurabuyfix/DesignTokens;->setSkipOuterTopBar(Z)V\n'
        '\n'
        '    :cond_111\n'
        '    invoke-static/range {v0 .. v21}, Lku2;->a(Ljava/lang/String;Llc2;Lbd2;ZLcd2;ILbd2;ZLmn4;Lcd2;ZLdy0;ZLbd2;Lcd2;ZZLj21;Lyd2;III)V\n'
        '\n'
        '    const/16 v85, 0x0\n'
        '\n'
        '    invoke-static/range {v85 .. v85}, Laurabuyfix/DesignTokens;->setSkipOuterTopBar(Z)V'
    )
    new = (
        '    move-object/from16 v85, v87\n'
        '\n'
        '    invoke-static/range {v85 .. v85}, Laurabuyfix/Bridge;->shouldSkipOuterTopBar(Ljava/lang/String;)Z\n'
        '\n'
        '    move-result v85\n'
        '\n'
        '    move-object/from16 v88, v0\n'
        '\n'
        '    move/from16 v89, v85\n'
        '\n'
        '    invoke-static/range {v88 .. v89}, Laurabuyfix/DesignTokens;->markSkipOuterTopBar(Ljava/lang/Object;Z)V\n'
        '\n'
        '    :cond_111\n'
        '    invoke-static/range {v0 .. v21}, Lku2;->a(Ljava/lang/String;Llc2;Lbd2;ZLcd2;ILbd2;ZLmn4;Lcd2;ZLdy0;ZLbd2;Lcd2;ZZLj21;Lyd2;III)V'
    )
    assert s.count(old) == 1, 'zy old block count = %d' % s.count(old)
    s = s.replace(old, new)

    # bump .locals in zy.o method only (v88/v89 must be local registers)
    hdr = '.method public static final o(Ljava/lang/String;Lv50;Llc2;Lnc2;ZLlc2;Lyd2;II)V'
    hi = s.find(hdr)
    assert hi != -1, 'zy.o header not found'
    mi = s.rfind('.method', 0, hi)
    me = s.find('.end method', hi)
    seg = s[mi:me]
    assert seg.count('    .locals 88\n') == 1, 'locals 88 line not unique: %d' % seg.count('    .locals 88\n')
    seg = seg.replace('    .locals 88\n', '    .locals 90\n', 1)
    s = s[:mi] + seg + s[me:]
    save(rel, s, crlf)
    print('zy patched OK')

print('=== MOD15 SMALI DONE ===')
