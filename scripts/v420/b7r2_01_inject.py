# -*- coding: utf-8 -*-
import io, re, shutil
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
A = DEC / "smali_classes3" / "aurabuyfix"
GEN = Path(r"D:\melody_final_work\b7r2_work\build\b4_gen_smali\aurabuyfix")
BK = Path(r"D:\melody_final_work\b7r2_work\backup\smali_classes3\aurabuyfix")

# 1) delete old BootMask family in DEC
for p in sorted(A.glob("BootMask*.smali")):
    p.unlink()
    print("[DEL]", p.name)
# 2) copy new BootMask family + overwrite MotionFx family
for p in sorted(GEN.glob("BootMask*.smali")) + sorted(GEN.glob("MotionFx*.smali")):
    shutil.copy2(str(p), str(A / p.name))
    print("[PUT]", p.name)

# 3) parity check MotionFx (non-private fields + methods) old(backup) vs new
def members(path):
    t = path.read_text(encoding="utf-8")
    ms = set()
    for m in re.finditer(r"(?m)^\.method\s+([^\n]+)$", t):
        hdr = m.group(1).strip()
        if " private " in (" " + hdr + " "):
            continue
        ms.add(hdr.split()[-1])
    fs = set()
    for m in re.finditer(r"(?m)^\.field\s+([^\n]+)$", t):
        hdr = m.group(1).strip()
        if hdr.startswith("private "):
            continue
        fs.add(hdr.split(":")[0].split()[-1] + ":" + hdr.split(":")[1].split()[0].split("=")[0])
    return ms, fs

old_files = sorted(BK.glob("MotionFx*.smali"))
new_files = sorted(A.glob("MotionFx*.smali"))
oo = {p.name: p for p in old_files}; nn = {p.name: p for p in new_files}
assert set(oo) == set(nn), (set(oo) ^ set(nn))
missing_m = []
missing_f = []
for name in sorted(oo):
    om, of = members(oo[name]); nm, nf = members(nn[name])
    for x in om - nm: missing_m.append(name + " " + x)
    for x in of - nf: missing_f.append(name + " " + x)
print("[PARITY] MotionFx missing methods:", missing_m)
print("[PARITY] MotionFx missing fields:", missing_f)
assert not missing_m and not missing_f

# 4) MainActivity.onCreate insertion (after setContent Lv11;->a(Lu11;Lj21;)V, before return-void)
ma = DEC / "smali" / "btm" / "m" / "auraplayer" / "MainActivity.smali"
t = ma.read_text(encoding="utf-8")
assert "BootMask" not in t, "MainActivity already patched?"
anchor = "    invoke-static {p0, v0}, Lv11;->a(Lu11;Lj21;)V"
ia = t.find(".method public final onCreate(Landroid/os/Bundle;)V")
assert ia != -1
ie = t.find(".end method", ia)
body = t[ia:ie]
assert body.count(anchor) == 1, body.count(anchor)
pos = ia + body.find(anchor) + len(anchor)
ins = "\n\n    invoke-static {p0}, Laurabuyfix/BootMask;->onMainCreate(Landroid/app/Activity;)V"
t2 = t[:pos] + ins + t[pos:]
io.open(str(ma), "w", encoding="utf-8", newline="\n").write(t2)
print("[OK] MainActivity patched")
i2 = t2.find(".method public final onCreate(Landroid/os/Bundle;)V")
j2 = t2.find(".end method", i2)
seg = t2[i2:j2]
k = seg.rfind("invoke-static")
print(seg[-700:])
