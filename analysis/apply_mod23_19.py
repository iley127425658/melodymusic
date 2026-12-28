# -*- coding: utf-8 -*-
"""
mod23_19:
  - Home header brand text in n74.M: "AliveSmusic" -> "MelodyMusic"
  - Seamless expand ("一镜展开") scene adaptation & animation polish:
    * sw.b push gate -> SeamlessPlus.allowPush
    * vx.d scope flag -> SeamlessPlus.expandScope
    * ia6 backdrop dim ramp 0.18f -> 0.60f
    * x56 spring dampingRatio 0.96f -> 0.98f
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import apply_mod23_16 as m16

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')


def read(rel):
    return open(os.path.join(DEC, rel), encoding='utf-8').read()


def write(rel, s):
    with open(os.path.join(DEC, rel), 'w', encoding='utf-8', newline='') as f:
        f.write(s)


# 1. Home big title fallback "AliveSmusic" in n74.M
s = read('smali/n74.smali')
if 'const-string v1, "MelodyMusic"' not in s:
    assert s.count('const-string v1, "AliveSmusic"') == 1
    s = s.replace('const-string v1, "AliveSmusic"', 'const-string v1, "MelodyMusic"')
    write('smali/n74.smali', s)
    print('[ok] n74 home title -> MelodyMusic')
else:
    print('[already] n74')

# 2. sw.b push gate -> SeamlessPlus.allowPush
s = read('smali/sw.smali')
if 'SeamlessPlus;->allowPush' not in s:
    start_marker = '    iget-object v0, p0, Lsw;->k:Loh;\n'
    end_marker = '    invoke-virtual {v4}, Llj6;->size()I'
    i = s.find(start_marker)
    assert i > 0
    j = s.find(end_marker, i)
    assert j > i
    blk = s[i:j]
    new_blk = (
        '    iget-object v0, p0, Lsw;->k:Loh;\n\n'
        '    iget-boolean v0, v0, Loh;->j:Z\n\n'
        '    iget-boolean v1, p0, Lsw;->l:Z\n\n'
        '    iget-boolean v2, p0, Lsw;->m:Z\n\n'
        '    invoke-static {p1, v0, v1, v2}, Laurabuyfix/SeamlessPlus;->allowPush(Ljava/lang/String;ZZZ)Z\n\n'
        '    move-result p0\n\n'
    )
    ns = s[:i] + new_blk + s[j:]
    # Ensure no dangling labels from removed block
    for line in blk.splitlines():
        t = line.strip()
        if t.startswith(':'):
            assert ns.count(t) == 0, 'dangling label ref: ' + t
    write('smali/sw.smali', ns)
    print('[ok] sw.b push gate hooked')
else:
    print('[already] sw')

# 3. vx.d render scope -> SeamlessPlus.expandScope
s = read('smali/vx.smali')
if 'SeamlessPlus;->expandScope' not in s:
    lines = s.splitlines(keepends=True)
    cand = [i for i, l in enumerate(lines) if 'Lyr6;->d1(' in l and 2080 <= i + 1 <= 2100]
    assert len(cand) == 1, cand
    d1i = cand[0]
    ins = next(i for i in range(d1i + 1, d1i + 10) if lines[i].strip() == 'move-result-object v1')
    inject = (
        '    invoke-static {v6, v2}, Laurabuyfix/SeamlessPlus;->expandScope(Ljava/lang/String;Z)Z\n\n'
        '    move-result v2\n\n'
    )
    lines.insert(ins + 1, inject)
    ns = ''.join(lines)
    # Sanity: 'move v3, v2' still present after injection
    assert 'move v3, v2' in ns[ns.index('SeamlessPlus;->expandScope'):]
    write('smali/vx.smali', ns)
    print('[ok] vx.d scope hooked')
else:
    print('[already] vx')

# 4. ia6 backdrop dim smoothstep end 0.18f -> 0.60f (softer, gradual ramp)
s = read('smali/ia6.smali')
assert 'Lx56;->j:F' in s
if '0x3e3851ec' in s:
    assert s.count('0x3e3851ec') == 1
    s = s.replace('0x3e3851ec', '0x3f19999a', 1)
    write('smali/ia6.smali', s)
    print('[ok] ia6 backdrop dim ramp 0.18 -> 0.60')
else:
    assert '0x3f19999a' in s
    print('[already] ia6')

# 5. x56 spring dampingRatio 0.96f -> 0.98f (reduce jelly overshoot on settle)
s = read('smali/x56.smali')
if '0x3f75c28f' in s:
    assert s.count('0x3f75c28f') == 1
    s = s.replace('0x3f75c28f', '0x3f7ae148', 1)
    write('smali/x56.smali', s)
    print('[ok] x56 dampingRatio 0.96 -> 0.98')
else:
    assert '0x3f7ae148' in s
    print('[already] x56')

# 6. Verify 20 protected files intact
m16.verify_protected()
