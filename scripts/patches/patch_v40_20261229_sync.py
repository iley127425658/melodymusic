# -*- coding: utf-8 -*-
"""MelodyMusic V4.0.0 (2026-12-29) one-shot source bundle bootstrap.

Reads base64 chunks from scripts/patches/v40_sync_parts/, verifies SHA-256,
extracts self-developed Java sources, compiled smali overrides, the full
method-level patch implementation, coexist build helper and README into repo root.

Usage:
  python scripts/patches/patch_v40_20261229_sync.py --unpack-only
      # Only restore repo files (README, patch_src, scripts, impl script)
  python scripts/patches/patch_v40_20261229_sync.py <path-to-apk_decoded>
      # Restore repo files AND apply method patches + smali overrides to decoded tree
"""
import base64, hashlib, io, os, runpy, sys, zipfile

BUNDLE_SHA256 = "1ff77477cd65d332866caf052bc0a249c9929d89977616391d85cf829618b0ca"
PART_SHAS = {
    "part_00.txt": "7135d941810bd4b46a4ba3954e7a59455b709a1895e662d4de97a9bfcf967083",
    "part_01.txt": "b934d30a319383a4e0e14598e53ce0426827f50ff05d01a6d46ea0127c169187",
    "part_02.txt": "8477fabf2f15f0f61dc2ab3ec75d1f917fbe55c5c4d3df48a9e2ba1c8df36cf5",
    "part_03.txt": "3ba74e5c226118210df06010a6b3a6cbe13a809552ef5503ab2975cc5c127238",
    "part_04.txt": "3d4babdb4e400232527ca1ab9e29b5bdcf3e2943d7772baf0531fc943951d240",
}


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    parts_dir = os.path.join(here, "v40_sync_parts")
    repo_root = os.path.abspath(os.path.join(here, "..", ".."))
    missing = [f for f in PART_SHAS if not os.path.isfile(os.path.join(parts_dir, f))]
    if missing:
        raise RuntimeError("Missing bundle part files: %s" % missing)
    chunks = []
    for n in sorted(PART_SHAS):
        data = open(os.path.join(parts_dir, n), "rb").read().strip()
        if hashlib.sha256(data).hexdigest() != PART_SHAS[n]:
            raise RuntimeError("SHA256 mismatch on part " + n)
        chunks.append(data)
    zbytes = base64.b64decode(b"".join(chunks))
    if hashlib.sha256(zbytes).hexdigest() != BUNDLE_SHA256:
        raise RuntimeError("Bundle SHA256 mismatch")
    with zipfile.ZipFile(io.BytesIO(zbytes)) as z:
        for info in z.infolist():
            rel = info.filename
            if rel.startswith("inner/"):
                out = os.path.join(here, rel[len("inner/"):].replace("/", os.sep))
            else:
                out = os.path.join(repo_root, rel.replace("/", os.sep))
            os.makedirs(os.path.dirname(out), exist_ok=True)
            with open(out, "wb") as f:
                f.write(z.read(info.filename))
            print("Restored:", os.path.relpath(out, repo_root))

    args = [a for a in sys.argv[1:] if a != "--unpack-only"]
    if args:
        impl = os.path.join(here, "patch_v40_20261229_sync_impl.py")
        sys.argv = [impl, os.path.abspath(args[0])]
        runpy.run_path(impl, run_name="__main__")


if __name__ == "__main__":
    main()
