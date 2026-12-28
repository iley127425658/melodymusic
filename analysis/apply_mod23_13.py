# -*- coding: utf-8 -*-
"""mod23_13: hook the default song progress track renderer xl2.p directly.

On this device xl2.s takes the :cond_8e branch (p17==0) and calls xl2.p(FJJ...),
which draws its track through Ld9;->b with modifier v6 and never calls qh5.o / dk2.m.
xl2.p is song-progress exclusive (float progress + long position + long duration).
Wrap v6 with AuraViz.tagTrack(mod) right before d9.b. Idempotent.
"""
import io
import os

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
SMALI = os.path.join(ROOT, 'apk_decoded', 'smali', 'xl2.smali')
SIG = '.method public static final p(FJJLkf4;Lnc2;Llc2;Llc2;Lyd2;II)V'
D9_CALL = '    invoke-static {v6, v10, v8, v7}, Ld9;->b(Lkf4;Lnc2;Lyd2;I)V'
HOOK = (
    '    invoke-static {v6}, Laurabuyfix/AuraViz;->tagTrack(Ljava/lang/Object;)Ljava/lang/Object;\n'
    '    move-result-object v6\n'
)

with io.open(SMALI, 'r', encoding='utf-8') as f:
    s = f.read().replace('\r\n', '\n')

ms = s.index(SIG)
me = s.index('.end method', ms)
body = s[ms:me]
assert body.count(D9_CALL) == 1, 'expected exactly 1 d9.b on v6 in xl2.p, got %d' % body.count(D9_CALL)

if HOOK + D9_CALL in body:
    print('xl2.p already patched')
else:
    # remove any prior tagTrack block on v6
    body = body.replace(HOOK + D9_CALL, D9_CALL)
    assert HOOK not in body, 'unexpected partial hook in xl2.p'
    new_body = body.replace(D9_CALL, HOOK + D9_CALL)
    s = s[:ms] + new_body + s[me:]
    with io.open(SMALI, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)
    print('patched xl2.p inner track modifier v6 with tagTrack')
