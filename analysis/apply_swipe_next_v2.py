import os, shutil

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
tk_rel = 'apk_decoded/smali/tk3.smali'
tk_path = os.path.join(ROOT, tk_rel)
bk_path = os.path.join(ROOT, 'patch_backup/tk3.smali.swipe.bak')

tk = open(bk_path, encoding='utf-8').read()
assert 'ArtFxGuard' in tk and 'SwipeNext' not in tk

st = tk.find('.method public static final p(')
en = tk.find('.end method', st)
assert st != -1 and en != -1
seg = tk[st:en]
assert '    .locals 112\n' in seg[:200]

lines = seg.splitlines()
qr_indices = [i for i, l in enumerate(lines) if 'Lqr5;->B(Lyd2;Lkf4;)Lkf4;' in l]
assert len(qr_indices) == 12, 'expected 12 qr5.B in tk3.p, got %d' % len(qr_indices)

targets = [qr_indices[0], qr_indices[4], qr_indices[8]]
hook = [
    '    move-object/from16 v112, v0',
    '    move-object/from16 v113, p0',
    '    move-object/from16 v114, p1',
    '    move-object/from16 v115, p11',
    '    invoke-static/range {v112 .. v115}, Laurabuyfix/SwipeNext;->wrap(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;',
    '    move-result-object v0',
]

for t in targets:
    assert lines[t].strip() == 'invoke-static {v13, v0}, Lqr5;->B(Lyd2;Lkf4;)Lkf4;', lines[t]
    prev_row = any('Lb16;->a(' in lines[j] for j in range(max(0, t-50), t))
    next_rq = any('Ltk3;->r(' in lines[j] for j in range(t, min(len(lines), t+130))) and \
              any('Ltk3;->q(' in lines[j] for j in range(t, min(len(lines), t+130)))
    assert prev_row and next_rq, 'site %d structural check failed: prev_row=%s next_rq=%s' % (t, prev_row, next_rq)
    print('verified root Row modifier site at method line', t)

# replace locals and insert hooks bottom-up
seg_localized = seg.replace('    .locals 112\n', '    .locals 116\n', 1)
# re-find indices after replacing locals (line count unchanged)
lines2 = seg_localized.splitlines()
for t in sorted(targets, reverse=True):
    assert lines2[t].strip().startswith('invoke-static {v13, v0}, Lqr5;->B')
    lines2[t:t] = hook

new_seg = '\n'.join(lines2) + '\n'
tk_new = tk[:st] + new_seg + tk[en:]
with open(tk_path, 'w', encoding='utf-8', newline='\n') as f:
    f.write(tk_new)
print('tk3.p updated: removed v43 hook, added 3 root Row wrap hooks, SwipeNext count =', tk_new.count('Laurabuyfix/SwipeNext;->wrap'))
