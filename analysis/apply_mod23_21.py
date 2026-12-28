# -*- coding: utf-8 -*-
"""mod23_21:
1) Home top-bar brand title: gk6.d renders "AliveSmusic" when current tab == HOME
   (v4 == 0, zc0.q[0] == zc0.HOME). Replace that literal with "MelodyMusic".
2) Revert the wrong mod23_20 n74.a override (it replaced ml5.a song title with
   "MelodyMusic"; n74.a is the player page big song title, not the home title).
   Restore n74.smali from patch_backup/mod23_20_before/n74.smali.
3) 收藏页 -> 我的歌单 grid card cover: in le0.M(*, *, *, ww0) the f32.d cover URL
   comes from ww0.d. If playlist name (ww0.b) == "喜欢", point cover to the
   bundled heart image via
   android.resource://com.tencent.qqmusic/drawable/melody_like_cover
"""
import os
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import apply_mod23_16 as m16


def read_lf(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def backup(rel):
    src = os.path.join(DEC, rel.replace('/', os.sep))
    bd = os.path.join(ROOT, 'patch_backup', 'mod23_21_before')
    os.makedirs(bd, exist_ok=True)
    dst = os.path.join(bd, os.path.basename(rel))
    if not os.path.exists(dst):
        shutil.copy2(src, dst)


def patch_gk6():
    rel = 'smali/gk6.smali'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    s = read_lf(p)
    a = s.index('.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
    b = s.index('.end method', a)
    body = s[a:b]
    old = 'const-string v12, "AliveSmusic"'
    new = 'const-string v12, "MelodyMusic"'
    if old in body:
        assert body.count(old) == 1, body.count(old)
        body = body.replace(old, new, 1)
        s = s[:a] + body + s[b:]
        write_lf(p, s)
        print('[ok] gk6.d home title literal -> MelodyMusic')
    elif new in body:
        print('[already] gk6.d title literal is MelodyMusic')
    else:
        raise AssertionError('gk6.d title literal not found')


def revert_n74():
    rel = 'smali/n74.smali'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    bak = os.path.join(ROOT, 'patch_backup', 'mod23_20_before', 'n74.smali')
    assert os.path.exists(bak), bak
    orig = read_lf(bak)
    cur = read_lf(p)
    if cur != orig:
        # only the injected const-string line should differ
        write_lf(p, orig)
        print('[ok] n74.smali reverted to pre-mod23_20 (mod23_19 state)')
    else:
        print('[already] n74.smali already pre-mod23_20 state')
    # sanity: n74.M keeps MelodyMusic brand fallback, n74.a no forced literal
    s = read_lf(p)
    a = s.index('.method public static final a(Lml5;Lyd2;I)V')
    b = s.index('.end method', a)
    body = s[a:b]
    anchor = '    iget-object v1, v0, Lml5;->a:Ljava/lang/String;\n'
    assert anchor in body
    after = body[body.index(anchor) + len(anchor):]
    assert not after.lstrip().startswith('const-string v1, "MelodyMusic"'), 'n74.a still forced'
    print('[ok] n74.a song title restored')


def patch_le0():
    rel = 'smali/le0.smali'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    s = read_lf(p)
    a = s.index('.method public static final M(ZLv50;Lnc2;Lik4;Lww0;)Lf32;')
    b = s.index('.end method', a)
    body = s[a:b]
    anchor = '    iget-object v4, p4, Lww0;->d:Ljava/lang/String;\n'
    marker = ':cond_melody_like_cover'
    if marker in body:
        print('[already] le0.M cover override present')
        return
    assert body.count(anchor) == 1, body.count(anchor)
    # Chinese "喜欢" must be \\uXXXX escaped inside smali string
    like_esc = ''.join('\\u%04x' % ord(c) for c in u'\u559c\u6b22')
    block = (
        anchor + '\n'
        '    const-string v5, "' + like_esc + '"\n\n'
        '    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n'
        '    move-result v5\n\n'
        '    if-eqz v5, ' + marker + '\n\n'
        '    const-string v4, "android.resource://com.tencent.qqmusic/drawable/melody_like_cover"\n\n'
        '    ' + marker + '\n'
    )
    body = body.replace(anchor, block, 1)
    s = s[:a] + body + s[b:]
    write_lf(p, s)
    print('[ok] le0.M: playlist 喜欢 cover -> bundled heart resource')


if __name__ == '__main__':
    patch_gk6()
    revert_n74()
    patch_le0()
    m16.verify_protected()
    print('[ok] protected files intact')