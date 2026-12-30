# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
SRC_DIR = Path(r"D:\melody_final_work\b6_work\b6r2_src\aurabuyfix")
WORK = Path(r"D:\melody_final_work\b6_work\b6r2_build")
BACKUP = Path(r"D:\melody_final_work\b6_work\b6r2_backup\smali_classes3\aurabuyfix")

script = Path(r"D:\melody_final_work\b4_work\compile_b4r6_java.py").read_text(encoding="utf-8")
script = script.replace(r'WORK = r"D:\melody_final_work\b4_work\b4r6_build"', 'WORK = r"%s"' % str(WORK))
script = script.replace(r'SRC_DIR = r"D:\melody_final_work\b4_work\b4r6_src\aurabuyfix"', 'SRC_DIR = r"%s"' % str(SRC_DIR))
script = script.replace('TARGETS = ["PrivateRadioCardView", "AuraViz"]', 'TARGETS = ["PrivateRadio", "PrivateRadioCardView", "PrivateRadioController"]')
compile_py = Path(r"D:\melody_final_work\b6_work\b6r2_compile.py")
io.open(str(compile_py), "w", encoding="utf-8", newline="\n").write(script)

env = os.environ.copy()
env["PYTHONIOENCODING"] = "utf-8"
r = subprocess.run([r"C:\Users\iyaee\AppData\Local\Programs\Python\Python39\python.exe", str(compile_py)],
                   env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
print(r.stdout[-6000:])
if r.returncode != 0:
    print(r.stderr[-8000:])
    raise SystemExit(r.returncode)

GEN_AB = WORK / "b4_gen_smali" / "aurabuyfix"
ab3 = DEC / "smali_classes3/aurabuyfix"

def nonpriv_sigs(path):
    out = set()
    for m in re.finditer(r"(?ms)^\.method\s+([^\n]+)\n.*?^\.end method", path.read_text(encoding="utf-8")):
        hdr = m.group(1)
        if " private " in " " + hdr + " ": continue
        toks = hdr.split()
        sig = toks[-1]
        mname = sig.split("(")[0]
        if mname.startswith("access$"): continue
        out.add((mname, sig[sig.index("("):], "static" in toks))
    return out

for fam in ["PrivateRadio", "PrivateRadioCardView", "PrivateRadioController"]:
    miss = nonpriv_sigs(ab3 / f"{fam}.smali") - nonpriv_sigs(GEN_AB / f"{fam}.smali")
    assert not miss, (fam, miss)
    extra = nonpriv_sigs(GEN_AB / f"{fam}.smali") - nonpriv_sigs(ab3 / f"{fam}.smali")
    print(f"{fam}: non-private parity OK, extra={extra}")

def abs_methods(p):
    return sorted(re.findall(r"(?m)^\.method[^\n]+", p.read_text(encoding="utf-8")))
assert abs_methods(ab3 / "PrivateRadioCardView$Listener.smali") == abs_methods(GEN_AB / "PrivateRadioCardView$Listener.smali")

BACKUP.mkdir(parents=True, exist_ok=True)
gen_pr = [p for p in GEN_AB.glob("PrivateRadio*.smali") if p.name == "PrivateRadio.smali" or p.name.startswith("PrivateRadio$")]
gen_cv = list(GEN_AB.glob("PrivateRadioCardView*.smali"))
gen_ct = list(GEN_AB.glob("PrivateRadioController*.smali"))
print("generated counts PR/CV/CT:", len(gen_pr), len(gen_cv), len(gen_ct))
assert len(gen_pr) > 10 and len(gen_cv) >= 4 and len(gen_ct) >= 1

groups = [
    ([p for p in ab3.glob("PrivateRadio*.smali")
      if p.name == "PrivateRadio.smali" or p.name.startswith("PrivateRadio$")], gen_pr),
    (list(ab3.glob("PrivateRadioCardView*.smali")), gen_cv),
    (list(ab3.glob("PrivateRadioController*.smali")), gen_ct),
]
for olds, news in groups:
    assert len(olds) > 0
    for o in olds:
        dst = BACKUP / o.name
        if not dst.exists():
            shutil.copy2(str(o), str(dst))
        o.unlink()
    for nf in news:
        shutil.copy2(str(nf), str(ab3 / nf.name))
    print(f"installed family: removed {len(olds)}, copied {len(news)}")

print("JAVA INSTALL INTO DEC OK")
