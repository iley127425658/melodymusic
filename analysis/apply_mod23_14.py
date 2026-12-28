# -*- coding: utf-8 -*-
"""mod23_14: restore mod23_7 tag0 anchor on qh5.Q's outer R modifier v12.

- Removes the failed tagQ/setTrackLabel hooks from qh5.o and dk2.m (volume polluted them
  and song progress on this screen never called them).
- Removes tagTrack from xl2.p (xl2.p's inner d9.b is not reached on this screen either).
- Restores mod23_7's exact hook in qh5.Q right before Lqh5;->R with v12 (outer modifier).
Idempotent; touches no protected smali files.
"""
import io
import os

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))


def load(rel):
    with io.open(os.path.join(ROOT, rel), 'r', encoding='utf-8') as f:
        return f.read().replace('\r\n', '\n')


def save(rel, s):
    with io.open(os.path.join(ROOT, rel), 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def strip_block_in_method(s, method_sig, block, d9_call, reg):
    ms = s.index(method_sig)
    me = s.index('.end method', ms)
    body = s[ms:me]
    # strip any combination of the hook block before d9_call
    while True:
        target = None
        for cand in (
            '    invoke-static/range {p1 .. p1}, Laurabuyfix/AuraViz;->setTrackLabel(Ljava/lang/Object;)V\n'
            '    invoke-static {%s}, Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;)Ljava/lang/Object;\n'
            '    move-result-object %s\n' % (reg, reg),
            '    invoke-static {%s}, Laurabuyfix/AuraViz;->tagTrack(Ljava/lang/Object;)Ljava/lang/Object;\n'
            '    move-result-object %s\n' % (reg, reg),
        ):
            if cand + d9_call in body:
                target = cand
                break
        if target is None:
            break
        body = body.replace(target + d9_call, d9_call)
    assert 'tagQ' not in body and 'tagTrack' not in body and 'setTrackLabel' not in body, 'leftover hook in ' + method_sig
    return s[:ms] + body + s[me:]


qh = 'apk_decoded/smali/qh5.smali'
dk = 'apk_decoded/smali/dk2.smali'
xl = 'apk_decoded/smali/xl2.smali'

s_qh = load(qh)
s_qh = strip_block_in_method(
    s_qh,
    '.method public static final o(',
    '',
    '    invoke-static {v3, v9, v10, v15}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V',
    'v3',
)
save(qh, s_qh)

s_dk = load(dk)
s_dk = strip_block_in_method(
    s_dk,
    '.method public static final m(',
    '',
    '    invoke-static {v5, v6, v9, v0}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V',
    'v5',
)
save(dk, s_dk)

s_xl = load(xl)
s_xl = strip_block_in_method(
    s_xl,
    '.method public static final p(',
    '',
    '    invoke-static {v6, v10, v8, v7}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V',
    'v6',
)
save(xl, s_xl)

# Now insert mod23_7 hook in qh5.Q before Lqh5;->R range call
s_qh = load(qh)
Q_SIG = '.method public static final Q('
R_CALL = '    invoke-static/range {v0 .. v17}, Lqh5;->R(Lv50;Ljava/lang/String;Lev4;Lu81;Lnd5;Lvi5;ZZFJLjava/lang/Float;Lkf4;Lnc2;Llc2;Llc2;Lyd2;I)V'
HOOK = (
    '    invoke-static {v12}, Laurabuyfix/AuraViz;->tagQ(Ljava/lang/Object;)Ljava/lang/Object;\n'
    '    move-result-object v12\n'
)
qs = s_qh.index(Q_SIG)
qe = s_qh.index('.end method', qs)
qbody = s_qh[qs:qe]
assert qbody.count(R_CALL) == 1, 'expected 1 R call in qh5.Q, got %d' % qbody.count(R_CALL)
if HOOK + R_CALL in qbody:
    print('qh5.Q v12 tagQ hook already present')
else:
    assert 'tagQ' not in qbody, 'unexpected other tagQ in qh5.Q'
    qbody = qbody.replace(R_CALL, HOOK + R_CALL)
    s_qh = s_qh[:qs] + qbody + s_qh[qe:]
    save(qh, s_qh)
    print('restored mod23_7 tagQ hook on qh5.Q v12 before Lqh5;->R')
