# -*- coding: utf-8 -*-
import io, os, re, shutil

DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
BACKUP = r"D:\melody_final_work\b2_work\backup_pre_perf"
os.makedirs(BACKUP, exist_ok=True)

def find_smali(inner):
    for sd in os.listdir(DEC):
        if sd.startswith("smali"):
            p = os.path.join(DEC, sd, inner.replace("/", os.sep) + ".smali")
            if os.path.exists(p): return p
    raise RuntimeError("not found: " + inner)

def replace_method_body(text, header_substr, new_body_lines):
    # Match exact .method line containing header_substr at end
    pat = re.compile(r"\.method [^\n]*" + re.escape(header_substr) + r"\n.*?\.end method", re.S)
    matches = list(pat.finditer(text))
    assert len(matches) == 1, "expected 1 match for %s got %d" % (header_substr, len(matches))
    header_line = matches[0].group(0).splitlines()[0]
    # preserve header and annotations if any? Our forwarders have no Throws requirement (unchecked at runtime)
    new_block = header_line + "\n" + new_body_lines + "\n.end method"
    return text[:matches[0].start()] + new_block + text[matches[0].end():], header_line

report = []

# 1. UniFav.smali
uf_p = find_smali("aurabuyfix/UniFav")
shutil.copy2(uf_p, os.path.join(BACKUP, "UniFav.smali"))
uf = io.open(uf_p, encoding="utf-8").read()

fwd_specs = [
    ("fld(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;",
     "UniFavPerf", "fieldGet(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;", "move-result-object p0\n\n    return-object p0"),
    ("fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;",
     "UniFavPerf", "fieldAny(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;", "move-result-object p0\n\n    return-object p0"),
    ("callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;",
     "UniFavPerf", "callNoArg(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;", "move-result-object p0\n\n    return-object p0"),
    ("callBool(Ljava/lang/Object;Ljava/lang/String;Z)V",
     "UniFavPerf", "callBool(Ljava/lang/Object;Ljava/lang/String;Z)V", "return-void"),
    ("drawBadge(Ljava/lang/Object;Ljava/lang/String;)V",
     "UniFavBadgeOpt", "drawBadge(Ljava/lang/Object;Ljava/lang/String;)V", "return-void"),
    ("badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
     "UniFavBadgeOpt", "badgeModifier(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", "move-result-object p0\n\n    return-object p0"),
]
for hdr, cls, mname, tail in fwd_specs:
    if hdr.endswith("V"):
        body = "    .locals 0\n\n    invoke-static {p0, p1%s}, Laurabuyfix/%s;->%s\n\n    %s" % (
            ", p2" if "Z)V" in hdr else "", cls, mname, tail)
    else:
        body = "    .locals 0\n\n    invoke-static {p0, p1}, Laurabuyfix/%s;->%s\n\n    move-result-object p0\n\n    return-object p0" % (cls, mname)
    uf, hl = replace_method_body(uf, hdr, body)
    report.append("UniFav replaced method: " + hl)

# Remaining Class.getMethod calls -> cached getMethodCached
gm_pat = re.compile(r"invoke-virtual \{([^}]+)\}, Ljava/lang/Class;->getMethod\(Ljava/lang/String;\[Ljava/lang/Class;\)Ljava/lang/reflect/Method;")
gm_list = gm_pat.findall(uf)
for regs in gm_list:
    rs = [x.strip() for x in regs.split(",")]
    assert len(rs) == 3, "unexpected getMethod registers: " + regs
gm_repl = lambda m: "invoke-static {%s}, Laurabuyfix/UniFavPerf;->getMethodCached(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;" % m.group(1)
uf, gm_cnt = gm_pat.subn(gm_repl, uf)
report.append("UniFav Class.getMethod -> cached count: %d" % gm_cnt)

# Remaining 1-arg Class.forName calls -> cached classFor
cf_pat = re.compile(r"invoke-static \{([^}]+)\}, Ljava/lang/Class;->forName\(Ljava/lang/String;\)Ljava/lang/Class;")
for regs in cf_pat.findall(uf):
    assert len(regs.split(",")) == 1, "unexpected forName registers: " + regs
cf_repl = lambda m: "invoke-static {%s}, Laurabuyfix/UniFavPerf;->classFor(Ljava/lang/String;)Ljava/lang/Class;" % m.group(1)
uf, cf_cnt = cf_pat.subn(cf_repl, uf)
report.append("UniFav Class.forName -> cached count: %d" % cf_cnt)
io.open(uf_p, "w", encoding="utf-8", newline="\n").write(uf)

# 2. PlaybackProbe.smali -> parseQueueAndCurrent forwarder
pp_p = find_smali("aurabuyfix/PlaybackProbe")
shutil.copy2(pp_p, os.path.join(BACKUP, "PlaybackProbe.smali"))
pp = io.open(pp_p, encoding="utf-8").read()
pp_body = "    .locals 1\n\n    invoke-static {p0}, Laurabuyfix/PlaybackQueueOpt;->parseQueue(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;\n\n    move-result-object v0\n\n    return-object v0"
pp, hl = replace_method_body(pp, "parseQueueAndCurrent(Landroid/content/SharedPreferences;)Laurabuyfix/PlaybackProbe$Track;", pp_body)
io.open(pp_p, "w", encoding="utf-8", newline="\n").write(pp)
report.append("PlaybackProbe replaced method: " + hl)

# 3. IntroDots.smali -> call site redirection
id_p = find_smali("aurabuyfix/IntroDots")
shutil.copy2(id_p, os.path.join(BACKUP, "IntroDots.smali"))
idt = io.open(id_p, encoding="utf-8").read()
old1 = "Laurabuyfix/IntroDots;->firstSungStartMs(Ljava/util/List;)I"
c1 = idt.count(old1)
assert c1 == 2, "expected 2 firstSungStartMs calls got %d" % c1
idt = idt.replace(old1, "Laurabuyfix/IntroDotsOpt;->firstSungCached(Ljava/util/List;)I")
old2 = "Laurabuyfix/IntroDots;->resolveInkColor(Ljava/lang/Object;)I"
c2 = idt.count(old2)
assert c2 == 1, "expected 1 resolveInkColor call got %d" % c2
idt = idt.replace(old2, "Laurabuyfix/IntroDotsOpt;->inkColorCached(Ljava/lang/Object;)I")
io.open(id_p, "w", encoding="utf-8", newline="\n").write(idt)
report.append("IntroDots firstSung redirected=%d, resolveInk redirected=%d" % (c1, c2))

# 4. LoginVault.smali commit() -> apply() (assert result unused)
lv_p = find_smali("aurabuyfix/LoginVault")
shutil.copy2(lv_p, os.path.join(BACKUP, "LoginVault.smali"))
lv = io.open(lv_p, encoding="utf-8").read()
lv_lines = lv.splitlines()
commit_idx = [i for i, l in enumerate(lv_lines) if "Landroid/content/SharedPreferences$Editor;->commit()Z" in l]
for i in commit_idx:
    after = [x.strip() for x in lv_lines[i+1:i+8] if x.strip() and not x.strip().startswith((".line", ".local"))]
    assert not any(x.startswith("move-result") for x in after[:2]), "commit result used at line %d: %s" % (i, after[:3])
commit_pat = re.compile(r"Landroid/content/SharedPreferences\$Editor;->commit\(\)Z")
lv, cc = commit_pat.subn("Landroid/content/SharedPreferences$Editor;->apply()V", lv)
report.append("LoginVault commit->apply count: %d (expected 8)" % cc)
assert cc == 8
io.open(lv_p, "w", encoding="utf-8", newline="\n").write(lv)

print("\n".join(report))
print("APPLY OK")
