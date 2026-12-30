# -*- coding: utf-8 -*-
"""生成「深色款」桌面图标资源（从当前默认图标派生：仅把白底换成 #1C1C1E，音符不变）。

用法：
    python scripts/gen_dark_icons.py --res <apktool 反编译树的 res 目录> --out patch_src/icon_dark_res

产出（镜像 res 目录结构，便于直接覆盖/拷贝进构建树）：
    res/drawable-nodpi/ic_launcher_background_dark.png      # 1024x1024 纯色底 #1C1C1E
    res/mipmap-anydpi/ic_launcher_dark.xml                  # 自适应图标（底=dark，前景=原 ic_launcher_foreground_flat）
    res/mipmap-anydpi/ic_launcher_round_dark.xml
    res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher_dark.png
    res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher_round_dark.png
    preview_512.png                                         # 合图预览（仅供参考）
"""
import argparse
import os
import sys

from PIL import Image

DARK = (0x1C, 0x1C, 0x1E)
DENSITIES = ["mdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi"]

ADAPTIVE_XML = '''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon
  xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background_dark" />
    <foreground android:drawable="@drawable/ic_launcher_foreground_flat" />
</adaptive-icon>
'''


def is_bg_pixel(r, g, b):
    """默认图标的白/浅灰底：三通道都很亮且接近中性色。蓝音符(蓝通道明显更高)不会被命中。"""
    return r >= 225 and g >= 225 and b >= 225 and (max(r, g, b) - min(r, g, b)) <= 16


def recolor(img):
    img = img.convert("RGBA")
    px = img.load()
    w, h = img.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a > 0 and is_bg_pixel(r, g, b):
                px[x, y] = (DARK[0], DARK[1], DARK[2], a)
    return img


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--res", required=True, help="apktool 反编译树的 res 目录")
    ap.add_argument("--out", default=os.path.join("patch_src", "icon_dark_res"))
    args = ap.parse_args()

    res = args.res
    out = args.out
    if not os.path.isdir(res):
        sys.exit("res 目录不存在: " + res)

    bg_src = os.path.join(res, "drawable-nodpi", "ic_launcher_background_flat.png")
    fg_src = os.path.join(res, "drawable-nodpi", "ic_launcher_foreground_flat.png")
    bg = Image.open(bg_src)
    W, H = bg.size

    # 1) 深色底
    d_dir = os.path.join(out, "drawable-nodpi")
    os.makedirs(d_dir, exist_ok=True)
    Image.new("RGBA", (W, H), DARK + (255,)).save(os.path.join(d_dir, "ic_launcher_background_dark.png"))

    # 2) 自适应 xml
    a_dir = os.path.join(out, "mipmap-anydpi")
    os.makedirs(a_dir, exist_ok=True)
    with open(os.path.join(a_dir, "ic_launcher_dark.xml"), "w", encoding="utf-8") as f:
        f.write(ADAPTIVE_XML)
    with open(os.path.join(a_dir, "ic_launcher_round_dark.xml"), "w", encoding="utf-8") as f:
        f.write(ADAPTIVE_XML)

    # 3) 旧式 mipmap PNG（改色白底）
    for d in DENSITIES:
        for name, suffix in [("ic_launcher.png", "ic_launcher_dark.png"),
                             ("ic_launcher_round.png", "ic_launcher_round_dark.png")]:
            src = os.path.join(res, "mipmap-" + d, name)
            if not os.path.isfile(src):
                continue
            im = recolor(Image.open(src))
            od = os.path.join(out, "mipmap-" + d)
            os.makedirs(od, exist_ok=True)
            im.save(os.path.join(od, suffix))

    # 4) 预览合图（自适应：底 + 前景缩放叠加）
    fg = Image.open(fg_src).convert("RGBA")
    comp = Image.new("RGBA", (W, H), DARK + (255,))
    comp.alpha_composite(fg.resize((W, H), Image.LANCZOS))
    comp.resize((512, 512), Image.LANCZOS).save(os.path.join(out, "preview_512.png"))
    print("done ->", os.path.abspath(out))


if __name__ == "__main__":
    main()