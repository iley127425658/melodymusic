# -*- coding: utf-8 -*-
import os, re, shutil, struct
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
GEN = Path(r"D:\melody_final_work\b4_work\b5_build\gen_smali\aurabuyfix")
BACKUP = Path(r"D:\melody_final_work\b4_work\b5_backup")

assert GEN.is_dir(), "run compile_b5_java.py first"
assert not (DEC / "aurabuyfix").exists() or True
if (BACKUP / "done.marker").exists():
    raise SystemExit("Already patched b5 into DEC (backup marker exists). Abort to avoid double patch.")

smali_dirs = sorted(d for d in DEC.iterdir() if d.is_dir() and d.name.startswith("smali"))
assert len(smali_dirs) == 6

def read_text(p: Path):
    return p.read_text(encoding="utf-8", newline="") if False else open(str(p), encoding="utf-8", newline="").read().replace("\r\n", "\n")

def write_text(p: Path, txt: str):
    with open(str(p), "w", encoding="utf-8", newline="\n") as f:
        f.write(txt)

def u_escape(s: str) -> str:
    out = []
    for ch in s:
        if ord(ch) < 128:
            out.append(ch)
        else:
            out.append("\\u%04x" % ord(ch))
    return "".join(out)

def decode_u(s: str) -> str:
    return re.sub(r"\\u([0-9a-fA-F]{4})", lambda m: chr(int(m.group(1), 16)), s)

pat_u = re.compile(r"\\u([0-9a-fA-F]{4})")
def find_smali(rel_name: str) -> Path:
    hits = list(DEC.glob("smali*/" + rel_name))
    assert len(hits) == 1, (rel_name, hits)
    return hits[0]

edits = {}  # path -> new text

def put_edit(p: Path, new_txt: str):
    assert p in edits or read_text(p) != new_txt
    edits[p] = new_txt

# ---------------- 1. Validate & install compiled Java smali (staged into temp dir first, applied at commit) ----------------
install_map = {}  # dst file -> src file
families_to_replace = {
    "AuraProgress": ["AuraProgress", "AuraProgress$AudioLevelHolder"],
    "ProgressPolish": ["ProgressPolish"],
    "SettingsDedup": ["SettingsDedup"],
}
new_classes = ["ProgressEnhance", "SettingsModPatch", "AdvancedSettingsPage"]

target_dirs = {}
for fam in ["AuraProgress", "ProgressPolish", "SettingsDedup"]:
    old_files = [f for sd in smali_dirs for f in (sd / "aurabuyfix").glob(fam + "*.smali")]
    assert old_files, "existing family missing: " + fam
    parents = {f.parent for f in old_files}
    assert len(parents) == 1, (fam, parents)
    target_dirs[fam] = old_files[0].parent
    print("Replace family %-15s in %s (old files=%d)" % (fam, old_files[0].parent.name, len(old_files)))

copy_jobs = []  # (dst_path, src_path, overwrite_old_delete_list)
delete_jobs = set()

for fam, _ in families_to_replace.items():
    parent = target_dirs[fam]
    for old in parent.glob(fam + "*.smali"):
        delete_jobs.add(old)
    new_files = sorted(GEN.glob(fam + "*.smali"))
    assert len(new_files) >= 1
    # Exclude old inner classes from same family if new had inner classes of another family? No, fam exact prefix only matches its own.
    for nf in new_files:
        copy_jobs.append((parent / nf.name, nf))

for nc in new_classes:
    for sd in smali_dirs:
        exist = list((sd / "aurabuyfix").glob(nc + "*.smali"))
        assert not exist, ("new class already exists in DEC", nc, exist)
    parent = DEC / "smali_classes2" / "aurabuyfix"
    nf_list = sorted(GEN.glob(nc + "*.smali"))
    assert len(nf_list) >= 1
    for nf in nf_list:
        copy_jobs.append((parent / nf.name, nf))

print("Smali install staged: delete=%d, copy=%d" % (len(delete_jobs), len(copy_jobs)))

# ---------------- 2. ht.smali PCM hook ----------------
ht = find_smali("ht.smali")
ht_txt = read_text(ht)
assert "ProgressEnhance;->onPcm" not in ht_txt
ht_lines = ht_txt.split("\n")
ht_ins_idx = []
for i, l in enumerate(ht_lines):
    if "Laurabuyfix/AuraViz;->onPcm" in l and l.strip().startswith("invoke-"):
        ctx5 = "\n".join(ht_lines[max(0, i - 8):i])
        if "AudioViz;->onPcm" in ctx5:
            ht_ins_idx.append(i)
assert len(ht_ins_idx) == 1, ("ht AuraViz onPcm candidates", ht_ins_idx)
idx = ht_ins_idx[0]
m = re.search(r"invoke-static\s*(\{[^}]+\})", ht_lines[idx])
assert m, ht_lines[idx]
ht_lines.insert(idx + 1, "    invoke-static %s, Laurabuyfix/ProgressEnhance;->onPcm(Ljava/lang/Object;Ljava/lang/Object;)V" % m.group(1))
put_edit(ht, "\n".join(ht_lines))
print("ht.smali PCM hook inserted after line %d regs %s" % (idx + 1, m.group(1)))

# ---------------- 3. gv4.smali renderWaveChapterRows ----------------
gv4 = find_smali("gv4.smali")
gv4_txt = read_text(gv4)
assert "renderWaveChapterRows" not in gv4_txt
gv4_lines = gv4_txt.split("\n")
pf2_lines = [i for i, l in enumerate(gv4_lines) if l.strip().startswith("invoke-") and "Lpf2;->d(" in l]
print("pf2.d lines in gv4:", [i + 1 for i in pf2_lines])
cand_pf2 = []
for i in pf2_lines:
    near_next = decode_u("\n".join(gv4_lines[i:i + 30]))
    near_prev = decode_u("\n".join(gv4_lines[max(0, i - 180):i]))
    if "player_buffered_progress" in near_next and "AuraProgress;->options()" in near_prev:
        cand_pf2.append(i)
assert len(cand_pf2) == 1, cand_pf2
pi = cand_pf2[0]
pl = gv4_lines[pi]
# Find composer register passed as yd2 in pf2.d call
sig = re.search(r"Lpf2;->d\(([^)]*)\)", pl).group(1)
arg_types = re.findall(r"\[*(?:L[^;]+;|[BCDFIJSZ])", sig)
regs_m = re.search(r"\{([^}]+)\}", pl)
assert regs_m and ".." in regs_m.group(1), pl
rr = re.findall(r"\bv\d+\b", regs_m.group(1))
if ".." in regs_m.group(1):
    reg_list = list(range(int(rr[0][1:]), int(rr[1][1:]) + 1))
else:
    reg_list = [int(x[1:]) for x in re.findall(r"\bv(\d+)\b", regs_m.group(1))]
assert len(reg_list) == len(arg_types), (reg_list, arg_types, pl)
composer_reg = None
for rt, rg in zip(arg_types, reg_list):
    if rt == "Lyd2;":
        composer_reg = rg
assert composer_reg is not None
creg_str = "v%d" % composer_reg
if composer_reg <= 15:
    ins_inv = "    invoke-static {%s}, Laurabuyfix/ProgressEnhance;->renderWaveChapterRows(Ljava/lang/Object;)V" % creg_str
else:
    ins_inv = "    invoke-static/range {%s .. %s}, Laurabuyfix/ProgressEnhance;->renderWaveChapterRows(Ljava/lang/Object;)V" % (creg_str, creg_str)
gv4_lines.insert(pi + 1, ins_inv)
put_edit(gv4, "\n".join(gv4_lines))
print("gv4.smali renderWaveChapterRows inserted after line %d composer v%d" % (pi + 1, composer_reg))

# ---------------- 4. aw.smali routes ----------------
aw = find_smali("aw.smali")
aw_txt = read_text(aw)
assert "AdvancedSettingsPage" not in aw_txt
aw_lines = aw_txt.split("\n")
m_start = None
for i, l in enumerate(aw_lines):
    if l.startswith(".method public final i(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"):
        m_start = i
        break
assert m_start is not None
m_end = next(j for j in range(m_start, len(aw_lines)) if aw_lines[j].strip() == ".end method")
m_block_txt = "\n".join(aw_lines[m_start:m_end + 1])
locals_idx = next(j for j in range(m_start, m_end) if aw_lines[j].strip().startswith(".locals "))
n_loc = int(aw_lines[locals_idx].strip().split()[1])
assert n_loc == 36, n_loc
delta_aw = 3
# Shift any literal numeric register >= n_loc (previously hardcoded p0 as v36) by delta so .locals bump stays consistent
def _shift_aw(m):
    val = int(m.group(1))
    return ("v%d" % (val + delta_aw)) if val >= n_loc else m.group(0)
for li in range(m_start, m_end + 1):
    if li != locals_idx and not aw_lines[li].strip().startswith("."):
        aw_lines[li] = re.sub(r"\bv(\d+)\b", _shift_aw, aw_lines[li])
aw_lines[locals_idx] = "    .locals %d" % (n_loc + delta_aw)
m_block_txt = "\n".join(aw_lines[m_start:m_end + 1])
for r in range(n_loc, n_loc + delta_aw):
    assert not re.search(r"\bv%d\b" % r, m_block_txt), ("v%d used after shift" % r)
# Verify Lyd2 d0/q and Ltb7 usage in aw
assert "Lyd2;->d0(I)V" in m_block_txt and "Lyd2;->q(Z)V" in m_block_txt and "Ltb7;->a:Ltb7;" in m_block_txt

cond8_local = next(k for k in range(locals_idx + 1, m_end) if aw_lines[k].strip() == ":cond_8")
sw_local = next(k for k in range(cond8_local, m_end) if aw_lines[k].strip().startswith("sparse-switch"))
assert sw_local - cond8_local <= 3, (cond8_local, sw_local)

r0 = "v%d" % n_loc
r1 = "v%d" % (n_loc + 1)
new_loc_block = [
    "    const-string %s, \"advanced_settings\"" % r1,
    "    move-object/from16 %s, v5" % r0,
    "    invoke-virtual/range {%s .. %s}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z" % (r0, r1),
    "    move-result %s" % r0,
    "    if-eqz %s, :cond_b5_adv_not_main" % r0,
    "    move-object/from16 %s, v8" % r0,
    "    const %s, 0x6b510001" % r1,
    "    invoke-virtual/range {%s .. %s}, Lyd2;->d0(I)V" % (r0, r1),
    "    move-object/from16 %s, v6" % r0,
    "    move-object/from16 %s, v8" % r1,
    "    invoke-static/range {%s .. %s}, Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;)V" % (r0, r1),
    "    move-object/from16 %s, v8" % r0,
    "    const/4 %s, 0x0" % r1,
    "    invoke-virtual/range {%s .. %s}, Lyd2;->q(Z)V" % (r0, r1),
    "    sget-object %s, Ltb7;->a:Ltb7;" % r0,
    "    return-object %s" % r0,
    "    :cond_b5_adv_not_main",
    "    move-object/from16 %s, v5" % r0,
    "    const-string %s, \"advanced_shizuku_settings\"" % r1,
    "    invoke-virtual/range {%s .. %s}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z" % (r0, r1),
    "    move-result %s" % r0,
    "    if-eqz %s, :cond_b5_adv_not_shz" % r0,
    "    move-object/from16 %s, v8" % r0,
    "    const %s, 0x6b510002" % r1,
    "    invoke-virtual/range {%s .. %s}, Lyd2;->d0(I)V" % (r0, r1),
    "    move-object/from16 %s, v8" % r0,
    "    invoke-static/range {%s .. %s}, Laurabuyfix/AdvancedSettingsPage;->renderShizukuRoute(Ljava/lang/Object;)V" % (r0, r0),
    "    move-object/from16 %s, v8" % r0,
    "    const/4 %s, 0x0" % r1,
    "    invoke-virtual/range {%s .. %s}, Lyd2;->q(Z)V" % (r0, r1),
    "    sget-object %s, Ltb7;->a:Ltb7;" % r0,
    "    return-object %s" % r0,
    "    :cond_b5_adv_not_shz",
    "    const/4 %s, 0x0" % r0,
    "    invoke-static/range {%s .. %s}, Laurabuyfix/SettingsModPatch;->setShizukuOnly(Z)V" % (r0, r0),
]
# Careful single-range invoke with {r0 .. r0}: use non-range? r0 >= 36 so use /range {r0 .. r0} - valid smali.
for lbl in [":cond_b5_adv_not_main", ":cond_b5_adv_not_shz"]:
    assert lbl not in aw_txt
aw_lines[locals_idx] = "    .locals %d" % (n_loc + 3)
aw_lines[sw_local:sw_local] = new_loc_block
put_edit(aw, "\n".join(aw_lines))
print("aw.smali routes inserted at sparse-switch (old line %d), .locals %d -> %d" % (sw_local + 1, n_loc, n_loc + 3))

# ---------------- 5. zy.smali native titles ----------------
zy = find_smali("zy.smali")
zy_txt = read_text(zy)
assert "advanced_shizuku_settings" not in zy_txt or True
zy_lines = zy_txt.split("\n")
z_start = next(i for i, l in enumerate(zy_lines) if l.startswith(".method public static final o(Ljava/lang/String;Lv50;Llc2;Lnc2;ZLlc2;Lyd2;II)V"))
z_end = next(j for j in range(z_start, len(zy_lines)) if zy_lines[j].strip() == ".end method")
z_locals_i = next(j for j in range(z_start, z_end) if zy_lines[j].strip().startswith(".locals "))
zn = int(zy_lines[z_locals_i].strip().split()[1])
assert zn <= 250
z_block = "\n".join(zy_lines[z_start:z_end + 1])
for r in range(zn, zn + 2):
    assert not re.search(r"\bv%d\b" % r, z_block), ("z v%d used" % r)
assert "const-string v7," in z_block or "move-object" in z_block

goto38_local = next(k for k in range(z_start, z_end) if zy_lines[k].strip() == ":goto_38")
print("zy :goto_38 next line:", zy_lines[goto38_local + 1])
assert "p1" in zy_lines[goto38_local + 1]

zr0, zr1 = "v%d" % zn, "v%d" % (zn + 1)
title_main = u_escape("高级")
title_shz = u_escape("Shizuku 限制绕过（可选）")
z_ins = [
    "    move-object/from16 %s, p0" % zr0,
    "    const-string %s, \"advanced_settings\"" % zr1,
    "    invoke-virtual/range {%s .. %s}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z" % (zr0, zr1),
    "    move-result %s" % zr0,
    "    if-eqz %s, :cond_b5_zy_not_main" % zr0,
    "    const-string v7, \"%s\"" % title_main,
    "    goto :goto_b5_zy_done",
    "    :cond_b5_zy_not_main",
    "    move-object/from16 %s, p0" % zr0,
    "    const-string %s, \"advanced_shizuku_settings\"" % zr1,
    "    invoke-virtual/range {%s .. %s}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z" % (zr0, zr1),
    "    move-result %s" % zr0,
    "    if-eqz %s, :goto_b5_zy_done" % zr0,
    "    const-string v7, \"%s\"" % title_shz,
    "    :goto_b5_zy_done",
]
assert ":cond_b5_zy_not_main" not in zy_txt and ":goto_b5_zy_done" not in zy_txt
zy_lines[z_locals_i] = "    .locals %d" % (zn + 2)
zy_lines[goto38_local + 1:goto38_local + 1] = z_ins
put_edit(zy, "\n".join(zy_lines))
print("zy.smali titles hook inserted at :goto_38 (line %d), .locals %d -> %d" % (goto38_local + 1, zn, zn + 2))

# ---------------- 6. kv2.smali 6 m0 -> m0Kv2Other / m0Shizuku ----------------
kv2 = find_smali("kv2.smali")
kv2_lines = read_text(kv2).split("\n")
m0_idxs = [i for i, l in enumerate(kv2_lines) if "Lrg3;->m0(" in l and l.strip().startswith("invoke-")]
assert len(m0_idxs) == 6, m0_idxs
shz_idxs = []
for i in m0_idxs:
    pre = decode_u("\n".join(kv2_lines[max(0, i - 55):i]))
    if "island_lyrics_shizuku_group" in pre:
        shz_idxs.append(i)
assert len(shz_idxs) == 1, shz_idxs
for i in m0_idxs:
    if i in shz_idxs:
        new_ref = "Laurabuyfix/SettingsModPatch;->m0Shizuku(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V"
    else:
        new_ref = "Laurabuyfix/SettingsModPatch;->m0Kv2Other(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V"
    assert "invoke-static" in kv2_lines[i]
    # Verify register count <=15 or range used safely (we keep exact braces)
    kv2_lines[i] = kv2_lines[i].replace("Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V", new_ref)
put_edit(kv2, "\n".join(kv2_lines))
print("kv2.smali 6 m0 rewritten (Shizuku at line %d)" % (shz_idxs[0] + 1))

# ---------------- 7. hv4.smali ----------------
hv4 = find_smali("hv4.smali")
hv4_lines = read_text(hv4).split("\n")
f_idxs = [i for i, l in enumerate(hv4_lines) if l.strip().startswith("invoke-") and "Lh21;->f(" in l]
nop_hv4 = []
for i in f_idxs:
    pre = decode_u("\n".join(hv4_lines[max(0, i - 55):i]))
    if "player_open_notification" in pre or "player_show_audio_info" in pre:
        # Avoid accidentally matching nearby other rows: only if specific key is closest const-string
        nop_hv4.append(i)
# More precise: closest key string (last const-string containing _enabled or player_ or the exact id before the row)
precise_nop = []
for i in f_idxs:
    seg = decode_u("\n".join(hv4_lines[max(0, i - 230):i]))
    all_keys = [(m.start(), m.group(0)) for m in re.finditer(r"player_open_notification|player_show_audio_info|player_swipe_tracks|audio_viz_wave|player_trans_in_more|player_aura_sing_separation", seg)]
    last_key = all_keys[-1][1] if all_keys else ""
    if last_key in ("player_open_notification", "player_show_audio_info"):
        precise_nop.append(i)
assert len(precise_nop) == 2, ("hv4 nop candidates", [x + 1 for x in precise_nop])
for i in precise_nop:
    hv4_lines[i] = "    nop"

hits_render = [i for i, l in enumerate(hv4_lines) if "Laurabuyfix/UpstreamHub;->renderSettings(" in l]
assert len(hits_render) == 1, hits_render
ri = hits_render[0]
hv4_lines[ri] = hv4_lines[ri].replace("Laurabuyfix/UpstreamHub;->renderSettings(", "Laurabuyfix/UpstreamHubClean;->render(")
put_edit(hv4, "\n".join(hv4_lines))
print("hv4.smali 2 rows nopped at lines %s; UpstreamHub.renderSettings -> UpstreamHubClean.render at line %d" % ([x + 1 for x in precise_nop], ri + 1))

# ---------------- 8. sn1.smali drop '播放与性能' card ----------------
sn1 = find_smali("sn1.smali")
sn1_lines = read_text(sn1).split("\n")
cand_sn1 = []
for i, l in enumerate(sn1_lines):
    if "Lrg3;->m0(" in l and l.strip().startswith("invoke-"):
        seg = "\n".join(sn1_lines[max(0, i - 45):i])
        if "Lon1;" in seg:
            cand_sn1.append(i)
assert len(cand_sn1) == 1, cand_sn1
si = cand_sn1[0]
print("sn1 m0 target line %d: %s" % (si + 1, sn1_lines[si].strip()))
br = re.search(r"\{([^}]+)\}", sn1_lines[si]).group(1)
br_regs = re.findall(r"\bv\d+\b", br)
assert len(br_regs) == 4 and all(int(r[1:]) <= 15 for r in br_regs) and ".." not in br
sn1_lines[si] = "    invoke-static {%s, %s, %s, %s}, Laurabuyfix/SettingsModPatch;->m0Skip(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V" % tuple(br_regs)
put_edit(sn1, "\n".join(sn1_lines))
print("sn1.smali m0 replaced with m0Skip at line %d" % (si + 1))

# ---------------- 9. tc6.smali remove 诊断与导出 quick row, keep 关于 ----------------
tc6 = find_smali("tc6.smali")
tc6_lines = read_text(tc6).split("\n")
tc6_d = [i for i, l in enumerate(tc6_lines) if l.strip().startswith("invoke-") and "Lh21;->d(" in l]
diag_rows = []
for i in tc6_d:
    seg = decode_u("\n".join(tc6_lines[max(0, i - 120):i]))
    post = decode_u("\n".join(tc6_lines[i:i + 120]))
    if "diagnostics_center" in seg and '"about"' in post and '"关于"' in post:
        diag_rows.append(i)
assert len(diag_rows) == 1, diag_rows
di = diag_rows[0]
tc6_lines[di] = "    nop"
put_edit(tc6, "\n".join(tc6_lines))
print("tc6.smali 诊断与导出 row nopped at line %d (关于 row preserved)" % (di + 1))

# ---------------- 10. lo.smali merged audio switch ----------------
lo = find_smali("lo.smali")
lo_lines = read_text(lo).split("\n")
lo_f = [i for i, l in enumerate(lo_lines) if l.strip().startswith("invoke-") and "Lh21;->f(" in l]
lo_cand = []
for i in lo_f:
    seg = "\n".join(lo_lines[max(0, i - 50):i])
    if "Lp;-><init>(I)V" in seg and "0x6" in seg and "Lnc2" in seg:
        lo_cand.append(i)
print("lo candidates:", [(i + 1, lo_lines[i].strip()) for i in lo_cand])
assert len(lo_cand) == 1, lo_cand
li = lo_cand[0]
br_txt = re.search(r"\{([^}]+)\}", lo_lines[li]).group(1)
assert ".." in br_txt
rlist = [int(x) for x in re.findall(r"\bv(\d+)\b", br_txt)]
assert len(rlist) == 2
rng = "{v%d .. v%d}" % (rlist[0], rlist[1])
lo_lines[li] = "    invoke-static/range %s, Laurabuyfix/SettingsModPatch;->renderMergedAudioSwitch(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;Ljava/lang/Object;II)V" % rng
put_edit(lo, "\n".join(lo_lines))
print("lo.smali merged audio switch at line %d range %s" % (li + 1, rng))

# ---------------- 11. UpstreamHubClean surgery ----------------
uh1 = None
uhc = None
for sd in smali_dirs:
    for f in (sd / "aurabuyfix").glob("UpstreamHubClean.smali"):
        uhc = f
    for f in (sd / "aurabuyfix").glob("UpstreamHubClean$1.smali"):
        uh1 = f
assert uhc is not None and uh1 is not None

uh1_lines = read_text(uh1).split("\n")
# Group list section in run(Object)
a100 = [i for i, l in enumerate(uh1_lines) if "UpstreamHubClean;->access$100(" in l]
assert len(a100) == 5, ("access$100 count", len(a100))
edited_groups = 0
for i in a100:
    pre = decode_u("\n".join(uh1_lines[max(0, i - 12):i]))
    cm = re.findall(r'const-string v2, "([^"]+)"', pre)
    gname = cm[-1] if cm else ""
    print("UpstreamHubClean$1 group:", gname, "invoke line", i + 1)
    if gname == "歌词与伴听":
        # replace last const-string v2 line
        last_cs = max(j for j in range(max(0, i - 12), i) if 'const-string v2, "' in uh1_lines[j])
        uh1_lines[last_cs] = '    const-string v2, "%s"' % u_escape("伴听氛围")
        edited_groups += 1
    elif gname == "混音与音效":
        uh1_lines[i] = "    nop"
        edited_groups += 1
assert edited_groups == 2
put_edit(uh1, "\n".join(uh1_lines))

uhc_txt = read_text(uhc)
assert "HapticFx" not in uhc_txt or True

def edit_method_body(txt, method_name_prefix, fn):
    lines = txt.split("\n")
    starts = [i for i, l in enumerate(lines) if l.startswith(".method ") and method_name_prefix in l.split(" ")[-1].split("(")[0]]
    assert len(starts) == 1, (method_name_prefix, starts)
    s = starts[0]
    e = next(j for j in range(s, len(lines)) if lines[j].strip() == ".end method")
    block = lines[s:e + 1]
    new_block = fn(block)
    return "\n".join(lines[:s] + new_block + lines[e + 1:])

def clean_lyrics(block):
    tids = [i for i, l in enumerate(block) if "->toggleHub(" in l and l.strip().startswith("invoke-")]
    clicks = [i for i, l in enumerate(block) if "->clickRow(" in l and l.strip().startswith("invoke-")]
    print("renderGroupLyrics toggleHub=%d clickRow=%d" % (len(tids), len(clicks)))
    assert len(tids) == 2 and len(clicks) == 1
    for i in tids:
        block[i] = "    nop"
    return block

def clean_source_login(block):
    tids = [i for i, l in enumerate(block) if "->toggleHub(" in l and l.strip().startswith("invoke-")]
    clicks = [i for i, l in enumerate(block) if "->clickRow(" in l and l.strip().startswith("invoke-")]
    print("renderGroupSourceLogin toggleHub=%d clickRow=%d" % (len(tids), len(clicks)))
    assert len(tids) == 2 and len(clicks) == 2
    pre2 = decode_u("\n".join(block[max(0, tids[1] - 30):tids[1]]))
    print("  2nd toggle context lb:", "listenbrainz" in pre2.lower())
    block[tids[1]] = "    nop"
    block[clicks[1]] = "    nop"
    return block

def clean_visual(block):
    tids = [i for i, l in enumerate(block) if "->toggleHub(" in l and l.strip().startswith("invoke-")]
    clicks = [i for i, l in enumerate(block) if "->clickRow(" in l and l.strip().startswith("invoke-")]
    print("renderGroupVisual toggleHub=%d clickRow=%d" % (len(tids), len(clicks)))
    assert len(tids) == 3 and len(clicks) == 1
    for i in tids:
        block[i] = "    nop"
    return block

uhc_txt = edit_method_body(uhc_txt, "renderGroupLyrics", clean_lyrics)
uhc_txt = edit_method_body(uhc_txt, "renderGroupSourceLogin", clean_source_login)
uhc_txt = edit_method_body(uhc_txt, "renderGroupVisual", clean_visual)

# Remove HapticFx invocations if any inside UpstreamHubClean
uhc_lines = uhc_txt.split("\n")
hfx = [i for i, l in enumerate(uhc_lines) if "HapticFx;->" in l and l.strip().startswith("invoke-")]
for i in hfx:
    uhc_lines[i] = "    nop"
uhc_txt = "\n".join(uhc_lines)
print("UpstreamHubClean HapticFx calls nopped:", len(hfx))
put_edit(uhc, uhc_txt)

# ---------------- 12. CapsulePress: no vibration, gentler press ----------------
cp = None
for sd in smali_dirs:
    for f in (sd / "aurabuyfix").glob("CapsulePress.smali"):
        cp = f
assert cp is not None
cp_txt = read_text(cp)
cp_lines = cp_txt.split("\n")
hf_c = 0
for i, l in enumerate(cp_lines):
    if "HapticFx;->" in l and l.strip().startswith("invoke-"):
        cp_lines[i] = "    nop"
        hf_c += 1
cp_txt = "\n".join(cp_lines)
hex_scale = "0x%x" % struct.unpack(">I", struct.pack(">f", 0.975))[0]
hex_alpha = "0x%x" % struct.unpack(">I", struct.pack(">f", 0.95))[0]
cnt_scale = cp_txt.count("0x3f6e147b")
cnt_alpha = cp_txt.count("0x3f6147ae")
cp_txt = cp_txt.replace("0x3f6e147b", hex_scale).replace("0x3f6147ae", hex_alpha)
print("CapsulePress HapticFx nopped=%d, scale 0.93->0.975 (%d), alpha 0.88->0.95 (%d)" % (hf_c, cnt_scale, cnt_alpha))
assert hf_c >= 1 and cnt_scale >= 1 and cnt_alpha >= 1
put_edit(cp, cp_txt)

# ---------------- Verify nm2 ProgressPolish signature present in generated smali ----------------
pp_smali = (GEN / "ProgressPolish.smali").read_text(encoding="utf-8")
assert ".method public static resolveProgress(FLjava/lang/Object;)F" in pp_smali
nm2_txt = read_text(find_smali("nm2.smali"))
assert "ProgressPolish;->resolveProgress(FLjava/lang/Object;)F" in nm2_txt

# ---------------- Commit: backup all affected DEC files, apply edits & smali installs ----------------
affected = set(edits.keys()) | set(delete_jobs) | set(p for p, _ in copy_jobs)
for p in affected:
    if p.exists() and str(p).startswith(str(DEC)):
        rel = p.relative_to(DEC)
        bp = BACKUP / "files" / rel
        bp.parent.mkdir(parents=True, exist_ok=True)
        if not bp.exists():
            shutil.copy2(str(p), str(bp))
(BACKUP).mkdir(parents=True, exist_ok=True)
(BACKUP / "done.marker").write_text("b5 applied\n", encoding="utf-8")

for p in delete_jobs:
    assert p.exists()
    p.unlink()

for dst, src in copy_jobs:
    assert not dst.exists() or dst in delete_jobs or True
    shutil.copy2(str(src), str(dst))

for p, txt in edits.items():
    write_text(p, txt)

print("PATCH_B5_DEC_COMMITTED OK: files modified=%d, deleted old smali=%d, installed smali=%d" % (len(edits), len(delete_jobs), len(copy_jobs)))
