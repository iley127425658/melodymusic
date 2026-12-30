# -*- coding: utf-8 -*-
"""MelodyMusic 资源瘦身：只精简 values-* 语言目录与 PNG->无损 WebP（不动 .so、模型、dex、assets、.9.png）。"""
import argparse, io, json, os, re, shutil
from PIL import Image

KEEP_LANGS = re.compile(r"^values-(zh-rCN|zh-rHK|zh-rTW|en|en-r[A-Z]{2}|ja|ja-rJP)$")
ALWAYS_KEEP = {"values", "values-night", "values-sw411dp"}


def run(root, dry=False):
    res = os.path.join(root, "res")
    removed_dirs = []
    before_lang_bytes = 0
    for name in sorted(os.listdir(res)):
        full = os.path.join(res, name)
        if not os.path.isdir(full) or not name.startswith("values"):
            continue
        if name in ALWAYS_KEEP or KEEP_LANGS.match(name):
            continue
        removed_dirs.append(name)
        for dp, _, fs in os.walk(full):
            for f in fs:
                before_lang_bytes += os.path.getsize(os.path.join(dp, f))
        if not dry:
            shutil.rmtree(full)

    before_png = 0
    after_webp = 0
    converted = 0
    skipped_nine = 0
    mismatches = []
    for dp, _, fs in os.walk(res):
        for f in sorted(fs):
            if not f.lower().endswith(".png"):
                continue
            src = os.path.join(dp, f)
            if f.lower().endswith(".9.png"):
                skipped_nine += 1
                continue
            dst = src[:-4] + ".webp"
            s_before = os.path.getsize(src)
            before_png += s_before
            if dry:
                continue
            with Image.open(src) as im:
                im_rgba = im.convert("RGBA")
                w0, h0 = im_rgba.size
                im_rgba.save(dst, "WEBP", lossless=True, method=6)
            # verify: reopen webp, compare size and alpha channel & RGB where alpha>0
            with Image.open(dst) as wm:
                wm_rgba = wm.convert("RGBA")
                assert wm_rgba.size == (w0, h0), "size mismatch on " + dst
                import numpy as np
                a = np.array(im_rgba, dtype=np.uint8).astype(np.int16)
                b = np.array(wm_rgba, dtype=np.uint8).astype(np.int16)
                alpha_ok = np.array_equal(a[:, :, 3], b[:, :, 3])
                mask = a[:, :, 3] > 0
                rgb_ok = np.array_equal(a[:, :, :3][mask], b[:, :, :3][mask]) if mask.any() else True
                if not (alpha_ok and rgb_ok):
                    mismatches.append(dst)
            after_webp += os.path.getsize(dst)
            os.remove(src)
            converted += 1

    result = {
        "dry": dry,
        "removed_values_dirs_count": len(removed_dirs),
        "removed_values_dirs": removed_dirs,
        "lang_bytes_saved": before_lang_bytes,
        "png_converted_count": converted if not dry else "dry-run",
        "png_scanned": converted if not dry else None,
        "nine_patch_skipped": skipped_nine,
        "png_bytes_before": before_png,
        "webp_bytes_after": after_webp if not dry else None,
        "webp_saved_bytes": (before_png - after_webp) if not dry else None,
        "total_saved_bytes_est": before_lang_bytes + ((before_png - after_webp) if not dry else 0),
        "pixel_mismatches": mismatches,
    }
    print(json.dumps({k: (v if k != "removed_values_dirs" else len(v)) for k, v in result.items()}, ensure_ascii=False, indent=2))
    return result


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=r"D:\melody_final_work\singfix_v3\dec_clean")
    ap.add_argument("--dry", action="store_true")
    ap.add_argument("--out", default=None)
    args = ap.parse_args()
    r = run(args.root, args.dry)
    if args.out:
        with io.open(args.out, "w", encoding="utf-8", newline="\n") as f:
            json.dump(r, f, ensure_ascii=False, indent=2)
