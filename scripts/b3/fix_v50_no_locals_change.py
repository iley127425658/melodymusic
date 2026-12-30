import io, shutil
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
BAK = Path(r"D:\melody_final_work\b3_work\backup_pre_b3")

# Restore original v50.smali and apply clean zero-locals-change hooks
shutil.copy2(str(BAK / "v50.smali"), str(DEC / "smali" / "v50.smali"))
p = DEC / "smali" / "v50.smali"
txt = io.open(str(p), encoding="utf-8").read()


def find_method_span(txt, substr):
    lines = txt.splitlines()
    start = next(i for i, l in enumerate(lines) if l.startswith(".method ") and substr in l)
    end = next(i for i in range(start+1, len(lines)) if lines[i].startswith(".end method"))
    return start, end, lines


# 1. auraOrig_x3 entry using existing locals v0, v1 (uninitialized at method entry, never shift params)
start, end, lines = find_method_span(txt, "auraOrig_x3(IJLjava/util/List;Z)V")
body = lines[start:end]
loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
assert body[loc_idx].strip() == ".locals 15"
inj1 = [
    "    move-object/from16 v0, p0",
    "    move-object/from16 v1, p4",
    "    invoke-static {v0, v1}, Laurabuyfix/PrivateRadio;->onExternalPlayStart(Ljava/lang/Object;Ljava/lang/Object;)V",
]
body = body[:loc_idx+1] + inj1 + body[loc_idx+1:]
lines = lines[:start] + body + lines[end:]
print("auraOrig_x3 patched without changing .locals 15")

# 2. <init>(Application) right before the single return-void (locals dead after return)
txt2 = "\n".join(lines) + "\n"
start, end, lines = find_method_span(txt2, "<init>(Landroid/app/Application;)V")
body = lines[start:end]
loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
orig_loc = body[loc_idx].strip()
ret_indices = [i for i in range(loc_idx+1, len(body)) if body[i].strip() == "return-void"]
assert len(ret_indices) == 1
ri = ret_indices[0]
inj2 = [
    "    move-object/from16 v0, p0",
    "    invoke-static {v0}, Laurabuyfix/PrivateRadio;->onModelCreated(Ljava/lang/Object;)V",
]
body = body[:ri] + inj2 + body[ri:]
lines = lines[:start] + body + lines[end:]
io.open(str(p), "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")
print("v50.<init> patched before sole return-void, .locals unchanged:", orig_loc)
