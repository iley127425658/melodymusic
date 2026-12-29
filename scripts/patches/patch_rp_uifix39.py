# -*- coding: utf-8 -*-
import os, shutil, sys, re

# Usage: python patch_rp_uifix39.py <dec_clean_dir>
DEC = sys.argv[1]
rp_path = None
for d in os.listdir(DEC):
    if d.startswith("smali"):
        p = os.path.join(DEC, d, "rp.smali")
        if os.path.exists(p):
            rp_path = p
            break
assert rp_path, "rp.smali not found"
txt = open(rp_path, encoding="utf-8").read()
if "SfxSettingsPage;->appendItems" in txt:
    print("rp.smali already patched")
    sys.exit(0)
lines = txt.splitlines()
def next_code(ls, i):
    j = i + 1
    while j < len(ls):
        s = ls[j].strip()
        if s and not s.startswith(".line") and not s.startswith(":"):
            return j, s
        j += 1
    return -1, ""
hits = []
for i, l in enumerate(lines):
    if l.strip() == "sget-object v0, Lv45;->a:Lj21;":
        j1, s1 = next_code(lines, i)
        j2, s2 = next_code(lines, j1)
        if s1 == "invoke-static {v11, v2, v0, v3}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V" and s2 == "return-object v6":
            hits.append(i)
assert len(hits) == 1, hits
idx = hits[0]
indent = re.match(r"([ \t]*)", lines[idx]).group(1)
inject = [
    indent + "move-object/from16 v0, p0",
    indent + "iget-object v0, v0, Lrp;->k:Ljava/lang/Object;",
    indent + "invoke-static {v11, v0}, Laurabuyfix/SfxSettingsPage;->appendItems(Ljava/lang/Object;Ljava/lang/Object;)V",
    "",
]
shutil.copy2(rp_path, rp_path + ".bak_uifix39")
open(rp_path, "w", encoding="utf-8", newline="\n").write("\n".join(lines[:idx] + inject + lines[idx:]) + "\n")
print("patched rp.smali at line", idx + 1)
