import glob, io, json, os, re

DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
raw = json.load(io.open(r"D:\melody_final_work\b3_work\host_index.json", encoding="utf-8"))
methods = {k: set(v) for k, v in raw["m"].items()}
fields = {k: set(v) for k, v in raw["f"].items()}
supers = dict(raw["s"])
edges = {k: list(v) for k, v in {cls: [s] + [] for cls, s in supers.items() if s}.items()}

new_files = []
for p in glob.glob(os.path.join(DEC, "smali_classes3", "aurabuyfix", "*.smali")):
    n = os.path.basename(p)
    if n.startswith(("PrivateRadio", "LoginVault", "KugouSessionKeeper")):
        new_files.append(p)
new_files.append(os.path.join(DEC, "smali_classes3", "PrRadioLambda.smali"))

own_classes = set()
own_methods = {}
own_fields = {}
parents = {}

for p in new_files:
    txt = io.open(p, encoding="utf-8").read()
    m = re.search(r"(?m)^\.class\s+(?:[^\s]+\s+)*?(L[^\s;]+;)\s*$", txt)
    assert m, "no cls " + p
    cls = m.group(1)
    own_classes.add(cls)
    own_methods[cls] = set()
    own_fields[cls] = set()
    parents[cls] = []
    sup = re.search(r"(?m)^\.super\s+(L[^\s;]+;)", txt)
    if sup: parents[cls].append(sup.group(1))
    for im in re.finditer(r"(?m)^\.implements\s+(L[^\s;]+;)", txt):
        parents[cls].append(im.group(1))
    for mm in re.finditer(r"(?m)^\.method\s+([^\n]*)$", txt):
        sm = re.search(r"([\w$<>]+)\(([^)]*)\)([\S]+)", mm.group(1))
        if sm: own_methods[cls].add(sm.group(1) + "(" + sm.group(2) + ")" + sm.group(3))
    for fm in re.finditer(r"(?m)^\.field\s+([^\n]*)$", txt):
        fm2 = re.search(r"([\w$]+):(\S+)\s*$", fm.group(1).strip())
        if fm2: own_fields[cls].add(fm2.group(1) + ":" + fm2.group(2))

def resolve_member(cls, kind, sig, visited=None):
    if cls in own_classes:
        db = own_methods if kind == "m" else own_fields
        if sig in db[cls]: return True
    else:
        db = methods if kind == "m" else fields
        if sig in db.get(cls, ()): return True
    if visited is None: visited = set()
    if cls in visited: return False
    visited.add(cls)
    for par in parents.get(cls, [supers.get(cls)] if supers.get(cls) else []):
        if par and resolve_member(par, kind, sig, visited): return True
    return False

missing = []
host_checks = []
for p in new_files:
    for ln, line in enumerate(io.open(p, encoding="utf-8").read().splitlines(), 1):
        s = line.strip()
        m = re.match(r"^invoke-\S+\s*\{[^}]*\},\s*(L[^\s;]+;)->([\w$<>]+\([^)]*\)\S+)$", s)
        if m:
            cls, sig = m.group(1), m.group(2)
            if not (cls.startswith("Landroid/") or cls.startswith("Ljava/") or cls.startswith("Lorg/json/") or cls.startswith("Ldalvik/")):
                if not resolve_member(cls, "m", sig):
                    missing.append((os.path.basename(p), ln, cls + "->" + sig))
        f = re.match(r"^(?:i|s)(?:get|put)\S*\s+[^,]+,\s*[^,]+,\s*(L[^\s;]+;)->([\w$]+\S+:\S+)$", s)
        if f:
            cls, sig = f.group(1), f.group(2)
            if not (cls.startswith("Landroid/") or cls.startswith("Ljava/") or cls.startswith("Lorg/json/")):
                if not resolve_member(cls, "f", sig):
                    missing.append((os.path.basename(p), ln, "FIELD " + cls + "->" + sig))

print("Unresolved non-Android references:", len(missing))
for x in missing:
    print("  MISS:", x)

# Also verify CRef and cd2 and host hooked classes methods exist as expected
for sig in ["d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"]:
    print("cd2.d present:", resolve_member("Lcd2;", "m", sig))
for sig in ["m0(Lrg3;Ljava/lang/Object;Lcd2;I)V", "l0(Ljava/lang/Object;Ljava/lang/String;Lcd2;)V"]:
    print("rg3 method present", sig, resolve_member("Lrg3;", "m", sig))
for sig in ["auraOrig_x3(IJLjava/util/List;Z)V", "x3(IJLjava/util/List;Z)V", "p4(Ljava/lang/Iterable;)V", "Z2(Lnk6;)Lt94;", "b4(Z)V"]:
    print("v50 method present", sig, resolve_member("Lv50;", "m", sig))
