import os
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'analysis'))
import apply_diag_hooks as adh
import build_mod

BAK = os.path.join(ROOT, 'patch_backup', 'mod23_3_before')


def read_u(p):
    with open(p, 'r', encoding='utf-8', newline=None) as f:
        return f.read()


def write_u(p, s):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        f.write(s)


def backup(rel):
    dst = os.path.join(BAK, rel)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    src = os.path.join(ROOT, 'apk_decoded', rel)
    if not os.path.exists(dst):
        shutil.copy2(src, dst)


def patch_y7():
    rel = 'smali/y7.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_u(p)
    if 'Laurabuyfix/CanvasSafe;' in s:
        print('y7 already patched')
        return
    backup(rel)
    old1 = '    invoke-virtual {v0, p1, v1, p0, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V'
    new1 = '    invoke-static {v0, p1, v1, p0, p2}, Laurabuyfix/CanvasSafe;->drawBitmapRect(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V'
    old2 = '    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V'
    new2 = '    invoke-static {p0, p1, v0, p2, p3}, Laurabuyfix/CanvasSafe;->drawBitmapXY(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V'
    assert s.count(old1) == 1, s.count(old1)
    assert s.count(old2) == 1, s.count(old2)
    s = s.replace(old1, new1, 1).replace(old2, new2, 1)
    write_u(p, s)
    print('patched y7 drawBitmap safety')


def patch_u8():
    rel = 'smali/u8.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_u(p)
    i = s.find('.method public final dispatchDraw(Landroid/graphics/Canvas;)V')
    e = s.find('.end method', i)
    assert i >= 0 and e > i
    body = s[i:e]
    if 'iput-object v7, v6, Ly7;->a:Landroid/graphics/Canvas;' in body:
        print('u8 already patched')
        return
    backup(rel)
    old_hdr = '.method public final dispatchDraw(Landroid/graphics/Canvas;)V\n    .locals 6\n'
    assert body.count(old_hdr) == 1
    body = body.replace(old_hdr, '.method public final dispatchDraw(Landroid/graphics/Canvas;)V\n    .locals 8\n', 1)

    # Move try_start_0 to AFTER v6/v7 are initialized, so catchall has definite types.
    ts_old = '    :try_start_0\n    invoke-direct {p0}, Lu8;->getCanvasHolder()Luj0;'
    assert body.count(ts_old) == 1
    body = body.replace(ts_old, '    invoke-direct {p0}, Lu8;->getCanvasHolder()Luj0;', 1)

    iput_anchor = '    iput-object p1, v2, Ly7;->a:Landroid/graphics/Canvas;\n'
    assert body.count(iput_anchor) == 1
    inject = (
        '    move-object/from16 v6, v2\n\n'
        '    move-object/from16 v7, v3\n\n'
        '    :try_start_0\n'
        + iput_anchor
    )
    body = body.replace(iput_anchor, inject, 1)

    co_old = '    :catchall_0\n    move-exception p0\n'
    assert body.count(co_old) == 1
    co_new = (
        '    :catchall_0\n'
        '    move-exception p0\n\n'
        '    iput-object v7, v6, Ly7;->a:Landroid/graphics/Canvas;\n'
    )
    body = body.replace(co_old, co_new, 1)

    s = s[:i] + body + s[e:]
    write_u(p, s)
    print('patched u8 dispatchDraw canvas restore on exception')


def patch_topblur_node():
    rel = 'smali/aurasmfix/TopBlurNode.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_u(p)
    if 'Laurabuyfix/TopBlur;->onDraw' not in s:
        print('TopBlurNode already patched')
        return
    backup(rel)
    i = s.find('.method public final K0(Lge3;)V')
    e = s.find('.end method', i) + len('.end method')
    assert i >= 0 and e > i
    new_m = (
        '.method public final K0(Lge3;)V\n'
        '    .locals 0\n\n'
        '    invoke-virtual {p1}, Lge3;->c()V\n\n'
        '    return-void\n'
        '.end method'
    )
    s = s[:i] + new_m + s[e:]
    write_u(p, s)
    print('patched TopBlurNode to skip re-entrant decorView capture')


def patch_about_qq():
    rel = 'smali/t13.smali'
    p = os.path.join(ROOT, 'apk_decoded', rel)
    s = read_u(p)
    if ':goto_skip_qq_group' in s:
        print('t13 QQ group already skipped')
        return
    backup(rel)
    a = s.find('    const-string v3, "qq_group"')
    b = s.find('    const-string v3, "license"', a)
    assert a >= 0 and b > a
    seg = s[a:b]
    assert ':cond_3' in seg and ':cond_4' in seg
    s = s[:a] + '    goto :goto_skip_qq_group\n\n' + seg + '    :goto_skip_qq_group\n\n' + s[b:]
    write_u(p, s)
    print('patched About page to remove QQ group item')


def main():
    patch_y7()
    patch_u8()
    patch_topblur_node()
    patch_about_qq()
    adh.compile_java()
    build_mod.main('AliveSmusic_V3.9.6-mod23_3.apk')


if __name__ == '__main__':
    main()
