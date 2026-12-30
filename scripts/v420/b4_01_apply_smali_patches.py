# -*- coding: utf-8 -*-
import hashlib, io, json, os, re, shutil, sys, collections

DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
WORK = r"D:\melody_final_work\b4_work"
GEN = os.path.join(WORK, "b4_gen_smali")
BAK = os.path.join(WORK, "backup_pre_b4")
os.makedirs(BAK, exist_ok=True)

SMALI_DIRS = []
for i in range(1, 7):
    d = os.path.join(DEC, "smali" if i == 1 else f"smali_classes{i}")
    if os.path.isdir(d):
        SMALI_DIRS.append(d)
assert len(SMALI_DIRS) == 6

TARGETS = [
    "PrivateRadioCardView", "HeartbeatSkeletonView", "SwipeNext",
    "StatDedupe", "ListenStatStore", "ListenStatTracker", "ListenStatEngine",
    "NumberFlip", "ReportChartTap", "ReportRowNav", "ShareCardBuilder",
    "ReportPatch", "ChartRoll", "AuraPoster", "UpstreamHub",
]

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for ch in iter(lambda: f.read(65536), b""):
            h.update(ch)
    return h.hexdigest()

def rel_dec(p):
    return os.path.relpath(p, DEC).replace("\\", "/")

def all_smali_files():
    out = []
    for d in SMALI_DIRS:
        for r, _, fns in os.walk(d):
            for fn in fns:
                if fn.endswith(".smali"):
                    out.append(os.path.join(r, fn))
    return out

# 0. Pre-change snapshot of protected + ReportUi/chart views + UpstreamHubClean families
protected_rels = [
    "smali/qqbuy.smali", "smali/ut2.smali", "smali/wm3.smali", "smali/zy.smali",
]
for base in ["AuraUiKit$ShimmerView", "AuraUiKit", "BackArrowView", "BuyGlassNativeHeader$HeaderCtl",
             "BuyOverlay", "FavLibView$Adapter", "FavLibView$SquircleDrawable", "FavLibView",
             "LikePlView$Adapter", "LikePlView$SquircleDrawable", "LikePlView", "LiquidGlassTabs",
             "NativeGlassView", "ReportUi$Controller", "ReportUi", "TopBlur"]:
    protected_rels.append("smali_classes2/aurabuyfix/" + base + ".smali")
assert len(protected_rels) == 20

pre_hashes = {}
extra_families = []
for root, _, fns in os.walk(DEC):
    for fn in fns:
        if not fn.endswith(".smali"):
            continue
        stem = fn[:-6]
        prefix = stem.split("$")[0]
        full_p = os.path.join(root, fn)
        rel = rel_dec(full_p)
        if rel in protected_rels or prefix in ("ReportUi", "GenrePieView", "RhythmChartView", "WordCloudView", "UpstreamHubClean"):
            pre_hashes[rel] = sha256(full_p)
            if prefix != "UpstreamHubClean":
                extra_families.append(rel)
            else:
                extra_families.append(rel)
for rel in protected_rels:
    assert os.path.exists(os.path.join(DEC, rel)), "missing protected " + rel
    pre_hashes[rel] = sha256(os.path.join(DEC, rel))
io.open(os.path.join(WORK, "pre_b4_protected_hashes.json"), "w", encoding="utf-8").write(json.dumps(pre_hashes, indent=1))
print(f"[OK] snapshotted {len(pre_hashes)} protected/untouched files for byte-identity check")

# Backup helper (never overwrite an existing backup entry)
def backup_one(src_path):
    rel = rel_dec(src_path)
    dst = os.path.join(BAK, rel.replace("/", os.sep))
    if not os.path.exists(dst):
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(src_path, dst)
    return dst

# 1. Replace 15 target families
gen_by_outer = collections.defaultdict(list)
for fn in os.listdir(os.path.join(GEN, "aurabuyfix")):
    if fn.endswith(".smali"):
        outer = fn[:-6].split("$")[0]
        gen_by_outer[outer].append(fn)

assert set(gen_by_outer.keys()) == set(TARGETS), f"missing outer families: {set(TARGETS) - set(gen_by_outer.keys())}"

placed_dirs = {}
for outer in TARGETS:
    existing_paths = []
    for d in SMALI_DIRS:
        ad = os.path.join(d, "aurabuyfix")
        for fn in os.listdir(ad):
            if fn == outer + ".smali" or fn.startswith(outer + "$"):
                existing_paths.append(os.path.join(ad, fn))
    for p in existing_paths:
        backup_one(p)
    if existing_paths:
        dest_dir = os.path.dirname(existing_paths[0])
        # ensure no other dir holds this family
        for p in existing_paths:
            os.remove(p)
    else:
        # pick target root dir without cross-dir collision: smali_classes3
        dest_dir = os.path.join(DEC, "smali_classes3", "aurabuyfix")
        for d in SMALI_DIRS:
            for fn in gen_by_outer[outer]:
                if os.path.exists(os.path.join(d, "aurabuyfix", fn)):
                    raise RuntimeError(f"unexpected collision at {d} for {fn}")
    for fn in gen_by_outer[outer]:
        shutil.copy2(os.path.join(GEN, "aurabuyfix", fn), os.path.join(dest_dir, fn))
    placed_dirs[outer] = dest_dir
    print(f"[OK] family {outer}: removed {len(existing_paths)} old files, placed {len(gen_by_outer[outer])} new files in {os.path.basename(os.path.dirname(dest_dir))}")

# 2. Patch ReportData.smali compute -> computeLegacy + wrapper
rd_path = os.path.join(DEC, "smali_classes2", "aurabuyfix", "ReportData.smali")
backup_one(rd_path)
rd = io.open(rd_path, encoding="utf-8").read()
old_hdr = ".method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;"
assert rd.count(old_hdr) == 1, "ReportData compute header count != 1"
assert ".method public static computeLegacy(" not in rd

wrapper = '''.method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;
    .locals 2

    invoke-static {p0, p1}, Laurabuyfix/ListenStatEngine;->compute(Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Laurabuyfix/ReportData$Stats;

    return-object v0

    :cond_0
    invoke-static {p0, p1}, Laurabuyfix/ReportData;->computeLegacy(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;

    move-result-object v0

    return-object v0
.end method

.method public static computeLegacy(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;'''
rd_new = rd.replace(old_hdr, wrapper, 1)
io.open(rd_path, "w", encoding="utf-8", newline="\n").write(rd_new)
print("[OK] ReportData.smali compute wrapper installed (computeLegacy fallback preserved)")

# Verify i66 fix still present
i66 = io.open(os.path.join(DEC, "smali", "i66.smali"), encoding="utf-8").read()
i66_orig = io.open(os.path.join(BAK, "smali", "i66.smali"), encoding="utf-8").read()
print(f"[INFO] i66.smali differs from original backup: {i66 != i66_orig}")

# 3. Full static audits
# 3a. Duplicated classes across 6 smali dirs (parse .class directive)
class_re = re.compile(r'^\.class\s+.*(L[^;]+;)', re.M)
owner_of = {}
dups = []
all_files = all_smali_files()
for p in all_files:
    with io.open(p, encoding="utf-8", errors="replace") as f:
        head = f.read(1200)
    m = class_re.search(head)
    cname = m.group(1) if m else ("L" + rel_dec(p).split("/", 1)[1][:-6] + ";")
    if cname in owner_of:
        dups.append((cname, owner_of[cname], rel_dec(p)))
    else:
        owner_of[cname] = rel_dec(p)
print(f"[AUDIT] total smali classes={len(all_files)}, duplicates={len(dups)}")
if dups:
    for d in dups[:20]: print("  DUP:", d)
    sys.exit(10)

# Build method/field index for all classes (parse lazily per needed class for speed)
method_cache = {}
field_cache = {}
m_re = re.compile(r'^\.method\s+.*?(\S+\([^\n]*\))\s*$', re.M)
# simpler robust: find name(desc)ret at end of .method line
m_hdr_re = re.compile(r'^\.method\s+.*?\s(\S+\([^)]*\).+)\s*$', re.M)
f_hdr_re = re.compile(r'^\.field\s+.*?(\w+:[^\s=]+)', re.M)

path_for_cname = {c: os.path.join(DEC, rp.replace("/", os.sep)) for c, rp in owner_of.items()}

def get_methods(cname):
    if cname in method_cache:
        return method_cache[cname]
    p = path_for_cname.get(cname)
    s = set()
    if p and os.path.exists(p):
        txt = io.open(p, encoding="utf-8", errors="replace").read()
        for mm in re.finditer(r'(?m)^\.method\s+[^\r\n]+', txt):
            line = mm.group(0)[8:].strip()
            tok = line.split()[-1]
            if '(' in tok:
                s.add(tok)
    method_cache[cname] = s
    return s

def get_fields(cname):
    if cname in field_cache:
        return field_cache[cname]
    p = path_for_cname.get(cname)
    s = set()
    if p and os.path.exists(p):
        txt = io.open(p, encoding="utf-8", errors="replace").read()
        for mm in re.finditer(r'(?m)^\.field\s+[^\r\n]+', txt):
            for fmm in re.finditer(r'(\w+:[A-Za-z\[\]/;$]+)', mm.group(0)):
                s.add(fmm.group(1))
    field_cache[cname] = s
    return s

def method_resolves(cname, sig, depth=0):
    if depth > 20:
        return False
    if sig in get_methods(cname):
        return True
    # walk super class if non-android
    if cname.startswith("Laurabuyfix/"):
        p = path_for_cname.get(cname)
        if p and os.path.exists(p):
            t = io.open(p, encoding="utf-8", errors="replace").read(1500)
            sm = re.search(r'^\.super\s+(L[^;]+;)', t, re.M)
            if sm:
                sup = sm.group(1)
                if sup not in ("Ljava/lang/Object;",):
                    return method_resolves(sup, sig, depth + 1)
    return False

# Audit NEW 105 smali files + ReportData compute methods:
new_files = []
for outer in TARGETS:
    for fn in gen_by_outer[outer]:
        new_files.append(os.path.join(placed_dirs[outer], fn))

invoke_custom_cnt = 0
bad_regs = []
bad_refs = []
inv_re = re.compile(r'\binvoke-\S+\s+\{([^}]*)\},\s+(L[^;]+;)->(\S+\([^)]*\)\S+)')
field_op_re = re.compile(r'\b(i|s)(get|put)(?:-wide|-object|-boolean|-byte|-char|-short)?\s+\{?([^,}\n]+),?\s*\}?\s*,\s*(L[^;]+;)->(\S+:[A-Za-z\[\]/;$]+)')

reg_re = re.compile(r'^\s*([a-z/]+)\s+\{([^}]*)\}')
for p in new_files:
    txt = io.open(p, encoding="utf-8").read()
    for m in re.finditer(r'\binvoke-custom\b', txt):
        invoke_custom_cnt += 1
    for ln in txt.splitlines():
        s = ln.strip()
        if s.startswith("const/4 "):
            rm = re.match(r'const/4\s+(v\d+|p\d+)\s*,', s)
            if rm and rm.group(1).startswith('v') and int(rm.group(1)[1:]) > 15:
                bad_regs.append((os.path.basename(p), s))
        # non-range invoke with v-regs <=15
        im = inv_re.search(ln)
        if im:
            if im.group(1).strip():
                regs = re.findall(r'v(\d+)', im.group(1))
                if '/range' not in s:
                    for rv in regs:
                        if int(rv) > 15:
                            bad_regs.append((os.path.basename(p), s[:140]))
            tc, tsig = im.group(2), im.group(3)
            if tc.startswith("Laurabuyfix/") or tc in ("L" + "aurabuyfix",):
                if not method_resolves(tc, tsig):
                    bad_refs.append((os.path.basename(p), tc + "->" + tsig))
        # fields on internal aurabuyfix classes (limit to sget/sput/iget/iput where class starts Laurabuyfix)
        if "Laurabuyfix/" in ln and re.match(r'^(i|s)(get|put)', s):
            fm = re.search(r'(Laurabuyfix/[^;]+;)->(\w+:[A-Za-z\[\]/;$]+)', ln)
            if fm and fm.group(5) not in get_fields(fm.group(1)):
                bad_refs.append((os.path.basename(p), fm.group(1) + "->" + fm.group(2)))

print(f"[AUDIT] invoke-custom in new smali: {invoke_custom_cnt}")
print(f"[AUDIT] register width violations: {len(bad_regs)}")
print(f"[AUDIT] internal aurabuyfix method/field ref mismatches: {len(bad_refs)}")
for b in bad_refs[:30]:
    print("  BADREF:", b)
for b in bad_regs[:15]:
    print("  BADREG:", b)

# 3b. Tree-wide external callers into our replaced classes -> method/field must resolve
replaced_prefixes = tuple("Laurabuyfix/" + t for t in TARGETS)
ext_bad = []
ext_checked = 0
ext_call_re = re.compile(r'->(\w+\([^)]*\)[^\s,}]+)')
owner_call_re = re.compile(r'(Laurabuyfix/[A-Za-z0-9_$]+;)->(\w+\([^)]*\)[^\s,}]+)')
fld_call_re = re.compile(r'(Laurabuyfix/[A-Za-z0-9_$]+;)->(\w+:[A-Za-z\[\]/;$]+)')
for p in all_files:
    # skip our own new files (already audited above)
    rp = rel_dec(p)
    if p in new_files or p == rd_path:
        continue
    txt = io.open(p, encoding="utf-8", errors="replace").read()
    for m in owner_call_re.finditer(txt):
        tc, tsig = m.group(1)[:-1], m.group(2)
        full_owner = m.group(1)
        if full_owner[:-1] in [rp_[:-1] for rp_ in replaced_prefixes]:
            ext_checked += 1
            if not method_resolves(full_owner, tsig):
                ext_bad.append((rp, full_owner + "->" + tsig))
    for m in fld_call_re.finditer(txt):
        tc, fsig = m.group(1), m.group(2)
        if tc[:-1] in [rp_[:-1] for rp_ in replaced_prefixes]:
            ext_checked += 1
            if fsig not in get_fields(tc):
                ext_bad.append((rp, tc + "->" + fsig))

print(f"[AUDIT] external tree refs into replaced families checked={ext_checked}, unresolved={len(ext_bad)}")
for b in ext_bad[:25]:
    print("  EXT-BAD:", b)

# 3c. Public entry signatures preserved checks
def has_method_smali(rel_path_in_dec, substr):
    t = io.open(os.path.join(DEC, rel_path_in_dec.replace("/", os.sep)), encoding="utf-8").read()
    return substr in t

req_api = [
    ("smali_classes3/aurabuyfix/ReportPatch.smali", ".method public static registerController(Ljava/lang/Object;)V"),
    ("smali_classes3/aurabuyfix/ReportPatch.smali", ".method public static schedule()V"),
    ("smali_classes3/aurabuyfix/ReportPatch.smali", ".method public static accentColor()I"),
    ("smali_classes3/aurabuyfix/ReportPatch.smali", ".method public static barSoftColor()I"),
    ("smali_classes3/aurabuyfix/ReportPatch.smali", ".method public static cleanStats(Ljava/lang/Object;)V"),
    ("smali_classes3/aurabuyfix/ChartRoll.smali", ".method public static scaleAngle(FLjava/lang/Object;)F"),
    ("smali_classes3/aurabuyfix/ChartRoll.smali", ".method public static fractionAngle(FLjava/lang/Object;)F"),
    ("smali_classes3/aurabuyfix/ChartRoll.smali", ".method public static scaledBarText(JLjava/lang/Object;)Ljava/lang/String;"),
    ("smali_classes3/aurabuyfix/ChartRoll.smali", ".method public static scaledIntObj(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Integer;"),
    ("smali_classes3/aurabuyfix/ChartRoll.smali", ".method public static rollAll(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V"),
    ("smali_classes3/aurabuyfix/SwipeNext.smali", ".method public static wrap(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"),
    ("smali_classes4/aurabuyfix/UpstreamHub.smali", ".method public static init(Landroid/content/Context;)V"),
    ("smali_classes4/aurabuyfix/UpstreamHub.smali", ".method public static renderSettings(Ljava/lang/Object;)V"),
    ("smali_classes4/aurabuyfix/AuraPoster.smali", ".method public static export(Ljava/lang/Object;Landroid/view/View;)V"),
]
missing_api = []
for rel, hdr in req_api:
    if not has_method_smali(rel, hdr):
        missing_api.append((rel, hdr))
print(f"[AUDIT] missing required public API signatures: {len(missing_api)}")
for m in missing_api:
    print("  MISSING:", m)

# 3d. Protected & UpstreamHubClean byte-identical check
changed_protected = []
for rel, h in pre_hashes.items():
    if sha256(os.path.join(DEC, rel.replace("/", os.sep))) != h:
        changed_protected.append(rel)
print(f"[AUDIT] protected/untouched byte changes: {len(changed_protected)} -> {changed_protected[:10]}")

ok = (not dups and invoke_custom_cnt == 0 and not bad_regs and not bad_refs
      and not ext_bad and not missing_api and not changed_protected and i66 != i66_orig)
print("[AUDIT] OVERALL:", "PASS" if ok else "FAIL")
io.open(os.path.join(WORK, "audit_b4_result.json"), "w", encoding="utf-8").write(json.dumps({
    "dups": len(dups), "invoke_custom": invoke_custom_cnt, "bad_regs": len(bad_regs),
    "bad_refs": bad_refs, "ext_bad": ext_bad, "missing_api": missing_api,
    "changed_protected": changed_protected, "pass": ok
}, ensure_ascii=False, indent=1))
if not ok:
    sys.exit(20)
