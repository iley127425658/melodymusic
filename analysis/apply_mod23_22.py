# -*- coding: utf-8 -*-
"""mod23_22: fix 收藏页自建歌单 first card "喜欢" cover.

Root cause of mod23_21 miss:
  The "喜欢" card is NOT built from ww0 via le0.M; it is injected first by
  Laurabuyfix/LikePl.wrapGrid -> buildLikeCard() which constructs f32
  ("playlist:aura_like_local:like", "喜欢", "<n> 首", coverUrlOf(...), lc2).
  Its cover string came from coverUrlOf(v50, key) (QQ liked cover 潜流).

Also: Coil's AndroidResourceUriMapper only accepts numeric resId form
  android.resource://<package>/<decimalResId>
  so pin drawable/melody_like_cover to 0x7f0700ad in public.xml and use
  android.resource://com.tencent.qqmusic/2131165357 (= 0x7f0700ad).
"""
import os
import re
import shutil
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DEC = os.path.join(ROOT, 'apk_decoded')
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import apply_mod23_16 as m16

RES_ID = 0x7f0700ad
COVER_URI = 'android.resource://com.tencent.qqmusic/%d' % RES_ID


def read_lf(p):
    with open(p, 'rb') as f:
        return f.read().decode('utf-8').replace('\r\n', '\n')


def write_lf(p, s):
    with open(p, 'wb') as f:
        f.write(s.encode('utf-8'))


def backup(rel):
    src = os.path.join(DEC, rel.replace('/', os.sep))
    bd = os.path.join(ROOT, 'patch_backup', 'mod23_22_before')
    os.makedirs(bd, exist_ok=True)
    dst = os.path.join(bd, os.path.basename(rel))
    if not os.path.exists(dst):
        shutil.copy2(src, dst)


def patch_public():
    rel = 'res/values/public.xml'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    s = read_lf(p)
    if 'name="melody_like_cover"' in s:
        print('[already] public.xml has melody_like_cover')
        return
    # ensure id unused by drawable type
    assert ('id="0x%08x"' % RES_ID) not in s, 'resource id already used'
    line = '    <public type="drawable" name="melody_like_cover" id="0x%08x" />\n' % RES_ID
    idx = s.rindex('</resources>')
    s = s[:idx] + line + s[idx:]
    write_lf(p, s)
    print('[ok] public.xml pinned drawable/melody_like_cover = 0x%08x' % RES_ID)


def patch_likepl():
    rel = 'smali_classes2/aurabuyfix/LikePl.smali'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    s = read_lf(p)
    old = ('    invoke-static {p0, p1}, Laurabuyfix/LikePl;->coverUrlOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;\n'
           '\n'
           '    move-result-object p0\n')
    new = '    const-string p0, "%s"\n' % COVER_URI
    if new in s:
        print('[already] LikePl.buildLikeCard cover already overridden')
    else:
        assert s.count(old) == 1, s.count(old)
        s = s.replace(old, new, 1)
        write_lf(p, s)
        print('[ok] LikePl.buildLikeCard cover ->', COVER_URI)


def patch_le0_uri():
    rel = 'smali/le0.smali'
    p = os.path.join(DEC, rel.replace('/', os.sep))
    backup(rel)
    s = read_lf(p)
    old = 'const-string v4, "android.resource://com.tencent.qqmusic/drawable/melody_like_cover"'
    new = 'const-string v4, "%s"' % COVER_URI
    if old in s:
        assert s.count(old) == 1
        s = s.replace(old, new, 1)
        write_lf(p, s)
        print('[ok] le0.M fallback uri updated to numeric resId form')
    else:
        print('[info] le0.M URI already numeric or absent')


if __name__ == '__main__':
    patch_public()
    patch_likepl()
    patch_le0_uri()
    m16.verify_protected()
    print('[ok] protected files intact')