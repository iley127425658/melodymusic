# -*- coding: utf-8 -*-
"""Generate Private Radio visual assets (WebP RGBA) into repo backup and decompiled res/drawable-nodpi."""
import io, math, os, shutil
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT_DIRS = [
    Path(r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo\patch_src\radio_res"),
    Path(r"D:\melody_final_work\singfix_v3\dec_clean\res\drawable-nodpi"),
]
for d in OUT_DIRS:
    d.mkdir(parents=True, exist_ok=True)


def save_webp(im, name):
    for d in OUT_DIRS:
        p = d / name
        im.save(str(p), format="WEBP", lossless=True, quality=100, method=6)
    print("generated", name, im.size, im.mode)


def make_glow():
    w, h = 640, 360
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    canvas = np.zeros((h, w, 4), dtype=np.float32)

    def blob(cx, cy, sx, sy, rgb, peak_a):
        nonlocal canvas
        g = np.exp(-(((xx - cx) ** 2) / (2.0 * sx * sx) + ((yy - cy) ** 2) / (2.0 * sy * sy)))
        a = (g * peak_a).clip(0, 255)
        out = np.zeros_like(canvas)
        out[..., 0] = rgb[0]
        out[..., 1] = rgb[1]
        out[..., 2] = rgb[2]
        out[..., 3] = a
        # alpha-over onto canvas
        ca = canvas[..., 3:4] / 255.0
        na = a[..., None] / 255.0
        oa = na + ca * (1.0 - na)
        for c in range(3):
            canvas[..., c:c+1] = (out[..., c:c+1] * na + canvas[..., c:c+1] * ca * (1.0 - na)) / np.maximum(oa, 1e-5)
        canvas[..., 3:4] = oa * 255.0

    blob(w * 0.42, h * 0.42, w * 0.23, h * 0.34, (0xB7, 0x9C, 0xFF), 235.0)  # #B79CFF purple
    blob(w * 0.66, h * 0.62, w * 0.24, h * 0.36, (0xF2, 0xA6, 0xD8), 235.0)  # #F2A6D8 pink
    blob(w * 0.56, h * 0.30, w * 0.20, h * 0.26, (0xD9, 0xB8, 0xFF), 150.0)
    im = Image.fromarray(canvas.clip(0, 255).astype(np.uint8), "RGBA")
    im = im.filter(ImageFilter.GaussianBlur(22))
    save_webp(im, "radio_glow.webp")


def make_vinyl():
    S = 512
    c = S / 2.0
    yy, xx = np.mgrid[0:S, 0:S].astype(np.float32)
    dx, dy = xx - c, yy - c
    r = np.sqrt(dx * dx + dy * dy)
    ang = (np.degrees(np.arctan2(dy, dx)) + 360.0) % 360.0

    # Base groove tone
    base = 24.0 + 5.0 * np.sin(r * (2.0 * math.pi / 4.2)) + 2.5 * np.sin(r * (2.0 * math.pi / 11.0))
    # Sheen sectors (4 angled soft light sectors)
    sheen = np.zeros_like(r)
    for center_deg in (28.0, 208.0, 118.0, 298.0):
        d_ang = ((ang - center_deg + 180.0) % 360.0) - 180.0
        width = 26.0
        wedge = np.exp(-(d_ang * d_ang) / (2.0 * (width * 0.55) ** 2))
        radial = np.clip((r - 70.0) / 80.0, 0, 1) * np.clip((250.0 - r) / 45.0, 0, 1)
        sheen += wedge * radial * 30.0
    # Outer label-area rim subtle ring
    ring = np.exp(-((r - 112.0) ** 2) / 2.0) * 18.0 + np.exp(-((r - 246.0) ** 2) / 2.0) * 22.0
    lum = (base + sheen + ring).clip(14.0, 82.0)

    arr = np.zeros((S, S, 4), dtype=np.uint8)
    arr[..., 0] = lum.astype(np.uint8)
    arr[..., 1] = lum.astype(np.uint8)
    arr[..., 2] = np.clip(lum * 1.06 + 1.5, 0, 255).astype(np.uint8)
    alpha = np.where(r <= 249.0, 255.0, np.clip((250.5 - r) / 1.5 * 255.0, 0.0, 255.0))
    # Transparent center hole (code draws color label beneath, plus ring & spindle dot)
    alpha = np.where(r < 20.0, 0.0, np.where(r < 21.5, (r - 20.0) / 1.5 * 255.0, alpha))
    arr[..., 3] = alpha.astype(np.uint8)
    im = Image.fromarray(arr, "RGBA")
    save_webp(im, "radio_vinyl.webp")


def make_radio_icon():
    S = 192
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    col = (0x52, 0x52, 0x58, 255)
    w = 10
    # Body rounded rect
    d.rounded_rectangle([22, 66, 170, 164], radius=24, outline=col, width=w)
    # Antenna slant
    d.line([52, 66, 146, 22], fill=col, width=w)
    # Small round tuning knob / speaker detail inside
    d.ellipse([46, 96, 94, 144], outline=col, width=w)
    # Frequency lines on right
    d.line([114, 100, 148, 100], fill=col, width=w - 2)
    d.line([114, 128, 142, 128], fill=col, width=w - 2)
    im = im.resize((24, 24), Image.LANCZOS)
    save_webp(im, "radio_ic.webp")


def make_play_pause():
    S = 384
    col = (0x11, 0x11, 0x13, 255)
    # Play triangle
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.polygon([(132, 86), (300, 192), (132, 298)], fill=col)
    im = im.resize((48, 48), Image.LANCZOS)
    save_webp(im, "radio_play.webp")

    im2 = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d2 = ImageDraw.Draw(im2)
    d2.rounded_rectangle([116, 90, 162, 294], radius=6, fill=col)
    d2.rounded_rectangle([222, 90, 268, 294], radius=6, fill=col)
    im2 = im2.resize((48, 48), Image.LANCZOS)
    save_webp(im2, "radio_pause.webp")


if __name__ == "__main__":
    make_glow()
    make_vinyl()
    make_radio_icon()
    make_play_pause()
    print("ALL RADIO ASSETS GENERATED")