# -*- coding: utf-8 -*-
"""V4.0.2 host smali + custom module smali replay script (idempotent).

Usage:
    python scripts/patches/apply_v402_smali.py --dec D:\\path\\to\\dec_clean

Applies the V4.0.2 method-level host smali replacements, installs the exact compiled
aurabuyfix smali overrides bundled in patch_src/smali_overrides/aurabuyfix/, removes
obsolete QueueTools classes, and bumps main version strings to V4.0.2-qq.
"""
import argparse
import glob
import io
import json
import os


def read_norm(p):
    with io.open(p, encoding="utf-8") as f:
        return f.read().replace("\r\n", "\n")


def write_norm(p, txt):
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with io.open(p, "w", encoding="utf-8", newline="\n") as f:
        f.write(txt)


def replace_method(txt, header, new_body):
    lines = txt.replace("\r\n", "\n").split("\n")
    matches = [i for i, l in enumerate(lines) if l.strip() == header and l.startswith(".method ")]
    if len(matches) != 1:
        raise RuntimeError("expected 1 method match for %r, got %d" % (header, len(matches)))
    i = matches[0]
    j = i
    while j < len(lines) and not lines[j].startswith(".end method"):
        j += 1
    if j >= len(lines):
        raise RuntimeError(".end method missing for " + header)
    new_lines = new_body.split("\n")
    if lines[i:j + 1] == new_lines:
        return txt, False
    return "\n".join(lines[:i] + new_lines + lines[j + 1:]), True


def find_host(dec, rel, fn):
    p = os.path.join(dec, rel.replace("/", os.sep))
    if os.path.exists(p):
        return p
    hits = []
    for sd in sorted(glob.glob(os.path.join(dec, "smali*"))):
        cand = os.path.join(sd, fn)
        if os.path.isfile(cand):
            hits.append(cand)
    if len(hits) != 1:
        raise RuntimeError("cannot uniquely locate %s: %r" % (fn, hits))
    return hits[0]


def main():
    ap = argparse.ArgumentParser()
    default_dec = os.environ.get("MELODY_DEC", r"D:\melody_final_work\singfix_v3\dec_clean")
    ap.add_argument("--dec", default=default_dec, help="apktool decompiled main tree directory")
    args = ap.parse_args()
    dec = os.path.abspath(args.dec)
    here = os.path.dirname(os.path.abspath(__file__))
    repo_root = os.path.abspath(os.path.join(here, "..", ".."))
    data = json.loads(read_norm(os.path.join(here, "v402_host_methods.json")))

    changed = 0
    for fn, rel in sorted(data["host_rel_paths"].items()):
        hp = find_host(dec, rel, fn)
        txt = read_norm(hp)
        orig = txt
        for hdr, body in sorted(data["methods"][fn].items()):
            txt, did = replace_method(txt, hdr, body)
            if did:
                changed += 1
        if txt != orig:
            write_norm(hp, txt)
            print("patched host", fn)
        else:
            print("host unchanged (idempotent)", fn)

    # Install compiled aurabuyfix smali overrides
    ov_dir = os.path.join(repo_root, "patch_src", "smali_overrides", "aurabuyfix")
    override_map = {}  # outer -> (target_dir_name, [(filename, text)])
    for fn in sorted(os.listdir(ov_dir)):
        if not fn.endswith(".smali"):
            continue
        outer = fn[:-len(".smali")].split("$")[0]
        override_map.setdefault(outer, {})[fn] = read_norm(os.path.join(ov_dir, fn))

    smali_dirs = [os.path.join(dec, d) for d in sorted(os.listdir(dec))
                  if d.startswith("smali") and os.path.isdir(os.path.join(dec, d))]
    for outer, files in sorted(override_map.items()):
        # locate existing directory of this outer class in dec (from outer .smali first)
        existing_outer = []
        existing_all = []
        for sd in smali_dirs:
            ad = os.path.join(sd, "aurabuyfix")
            if not os.path.isdir(ad):
                continue
            for old in glob.glob(os.path.join(ad, outer + ".smali")):
                existing_outer.append(os.path.dirname(old))
            for old in glob.glob(os.path.join(ad, outer + "*.smali")):
                # verify stem belongs to outer (avoid prefix collisions e.g. CutSpeedExtra)
                stem = os.path.basename(old)[:-len(".smali")]
                if stem == outer or stem.startswith(outer + "$"):
                    existing_all.append(old)
        if existing_outer:
            dest_dir = existing_outer[0]
        else:
            dest_rel = data["outer_dirs"][outer]
            dest_dir = os.path.join(dec, dest_rel.replace("/", os.sep))
        for old in set(existing_all):
            if os.path.dirname(old) != dest_dir or os.path.basename(old) not in files:
                os.remove(old)
        for fname, content in sorted(files.items()):
            write_norm(os.path.join(dest_dir, fname), content)
        print("installed overrides for", outer, "->", os.path.relpath(dest_dir, dec))

    # Remove deleted QueueTools smali if present
    for sd in smali_dirs:
        ad = os.path.join(sd, "aurabuyfix")
        if os.path.isdir(ad):
            for f in glob.glob(os.path.join(ad, "QueueTools*.smali")):
                os.remove(f)
                print("removed obsolete", f)

    # Version bump to V4.0.2-qq in main tree
    ver_files = ["qm2.smali", "jx2.smali", "gk6.smali", "pb6.smali", "qo.smali", "f53.smali"]
    for fn in ver_files:
        hits = []
        for sd in smali_dirs:
            c = os.path.join(sd, fn)
            if os.path.isfile(c):
                hits.append(c)
        if len(hits) == 1:
            t = read_norm(hits[0])
            if "V4.0.1-qq" in t:
                write_norm(hits[0], t.replace("V4.0.1-qq", "V4.0.2-qq"))
                print("bumped version string in", fn)
    yp = os.path.join(dec, "apktool.yml")
    if os.path.isfile(yp):
        y = read_norm(yp)
        if "versionName: V4.0.1-qq" in y:
            write_norm(yp, y.replace("versionName: V4.0.1-qq", "versionName: V4.0.2-qq", 1))
            print("bumped apktool.yml versionName to V4.0.2-qq")

    print("V4.0.2 smali replay complete (methods changed: %d)" % changed)


if __name__ == "__main__":
    main()
