# -*- coding: utf-8 -*-
"""mod23_20:
Fix home hero big title still showing "AliveSmusic" after mod23_19.

Root cause of mod23_19 miss:
  - mod23_19 changed `const-string v1, "AliveSmusic"` inside `n74.M(Lml5;Lyd2;I)V`,
    which is a Polaroid card fallback brand label (14sp), NOT the home hero title.
  - The home top-left hero title (46sp, Lya2.o weight, lineHeight 48sp) is rendered in
    `n74.a(Lml5;Lyd2;I)V` via `Lan2.f(v1, ...)` where `v1` comes from `Lml5;->a`.
  - `ml5.a` is already non-blank ("AliveSmusic"), so any conditional "fallback if blank"
    branch never executes.

Fix: in `n74.a`, immediately after `iget-object v1, v0, Lml5;->a:Ljava/lang/String;`,
force `const-string v1, "MelodyMusic"`. Keeps ml5.a non-blank check on the branch path.
Idempotent. Does not touch any protected files.
"""
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import apply_mod23_16 as m16


def apply_n74():
    rel = os.path.join('smali', 'n74.smali')
    path = os.path.join(DEC, rel)
    bak_dir = os.path.join(ROOT, 'patch_backup', 'mod23_20_before')
    bak = os.path.join(bak_dir, 'n74.smali')
    if not os.path.exists(bak):
        os.makedirs(bak_dir, exist_ok=True)
        shutil.copy2(path, bak)

    with open(path, 'rb') as f:
        s = f.read().decode('utf-8').replace('\r\n', '\n')

    m_start = s.index('.method public static final a(Lml5;Lyd2;I)V')
    m_end = s.index('.end method', m_start)
    body = s[m_start:m_end]
    anchor = '    iget-object v1, v0, Lml5;->a:Ljava/lang/String;\n'
    assert body.count(anchor) == 1, 'n74.a ml5.a anchor count=%d' % body.count(anchor)
    after = body[body.index(anchor) + len(anchor):]
    if not after.lstrip().startswith('const-string v1, "MelodyMusic"'):
        body = body.replace(anchor, anchor + '\n    const-string v1, "MelodyMusic"\n', 1)
        s = s[:m_start] + body + s[m_end:]
        with open(path, 'wb') as f:
            f.write(s.encode('utf-8'))
        print('[ok] n74.a hero title forced to MelodyMusic')
    else:
        print('[already] n74.a hero title already MelodyMusic')


if __name__ == '__main__':
    apply_n74()
    m16.verify_protected()
