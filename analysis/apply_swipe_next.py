import os, shutil

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))

def read(p):
    with open(p, encoding='utf-8') as f:
        return f.read()

def write(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)

def backup_once(rel, tag):
    src = os.path.join(ROOT, rel)
    bk = os.path.join(ROOT, 'patch_backup', os.path.basename(rel) + '.' + tag + '.bak')
    if not os.path.exists(bk):
        shutil.copy2(src, bk)
        print('backed up', rel, '->', bk)

# 1. LikePl toast text: remove （仅本地）
like_rel = 'apk_decoded/smali_classes2/aurabuyfix/LikePl.smali'
like_path = os.path.join(ROOT, like_rel)
like = read(like_path)
old_esc = '"\\u5df2\\u52a0\\u5165\\u300c\\u559c\\u6b22\\u300d\\uff08\\u4ec5\\u672c\\u5730\\uff09"'
new_esc = '"\\u5df2\\u52a0\\u5165\\u300c\\u559c\\u6b22\\u300d"'
cnt = like.count(old_esc)
if cnt > 0:
    backup_once(like_rel, 'swipe')
    like = like.replace(old_esc, new_esc)
    write(like_path, like)
    print('LikePl.smali replaced %d occurrences of （仅本地） suffix' % cnt)
else:
    assert like.count(new_esc) >= 2, 'LikePl target string not found at all!'
    print('LikePl.smali already cleaned')

# 2. tk3.p :goto_1a wrap
tk_rel = 'apk_decoded/smali/tk3.smali'
tk_path = os.path.join(ROOT, tk_rel)
tk = read(tk_path)
st = tk.find('.method public static final p(')
en = tk.find('.end method', st)
assert st != -1 and en != -1
seg = tk[st:en]
hook = ('    :goto_1a\n'
        '    move-object/from16 v112, v43\n'
        '    move-object/from16 v113, v3\n'
        '    move-object/from16 v114, v14\n'
        '    move-object/from16 v115, v13\n'
        '    invoke-static/range {v112 .. v115}, Laurabuyfix/SwipeNext;->wrap(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n'
        '    move-result-object v43\n')
if 'Laurabuyfix/SwipeNext;->wrap' not in seg:
    label_only = '\n    :goto_1a\n'
    assert seg.count(label_only) == 1
    assert '    .locals 112\n' in seg[:300]
    seg2 = seg.replace('    .locals 112\n', '    .locals 116\n', 1)
    seg2 = seg2.replace(label_only, '\n' + hook, 1)
    tk = tk[:st] + seg2 + tk[en:]
    write(tk_path, tk)
    print('tk3.p SwipeNext.wrap injected (locals 112->116, range)')
else:
    print('tk3.p already patched')
