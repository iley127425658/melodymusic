import io, re, shutil
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")
BAK = Path(r"D:\melody_final_work\b3_work\backup_pre_b3")
assert (BAK / "qr0.smali").exists()


def load(rel):
    p = DEC / rel
    return p, io.open(str(p), encoding="utf-8").read()


def save(p, txt):
    io.open(str(p), "w", encoding="utf-8", newline="\n").write(txt)


def find_method_span(txt, method_header_substr):
    lines = txt.splitlines()
    start = None
    for i, l in enumerate(lines):
        if l.startswith(".method ") and method_header_substr in l:
            start = i
            break
    assert start is not None, "method header not found: " + method_header_substr
    end = None
    for j in range(start + 1, len(lines)):
        if lines[j].startswith(".end method"):
            end = j
            break
    assert end is not None
    return start, end, lines


# 1 & 2. Heartbeat lists: qr0.b and rp.b
for fname, key_lit in [("smali/qr0.smali", '"guess_header"'), ("smali/rp.smali", '"heartbeat_header_"')]:
    p, txt = load(fname)
    assert 'LPrRadioLambda;' not in txt, fname + " already patched"
    start, end, lines = find_method_span(txt, "b(Ljava/lang/Object;)Ljava/lang/Object;")
    body = lines[start:end]
    # Find .locals
    loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
    loc_val = int(body[loc_idx].strip().split()[1])
    # Find key literal and subsequent m0
    key_idx = next(i for i in range(loc_idx, len(body)) if key_lit in body[i] and body[i].strip().startswith("const-string"))
    m0_idx = next(i for i in range(key_idx, len(body)) if "Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V" in body[i])
    m0_line = body[m0_idx]
    regs_part = re.search(r"\{([^}]+)\}", m0_line).group(1)
    scope_reg = regs_part.split(",")[0].strip()
    # Ensure parameter references use pN notation (check body for p1 usage)
    assert any(re.search(r"\bp1\b", l) for l in body), fname + " does not use pN param naming?"

    n0 = loc_val      # old locals count = first free register index
    # We need 4 registers: n0 (lambda obj), n0+1 (bool / flag), n0+2 (scope alias), n0+3 (key string)
    # Flags reg reuse n0+1 after ctor
    b_lam = n0
    b_tmp = n0 + 1
    b_scope = n0 + 2
    b_key = n0 + 3
    new_locals = n0 + 4
    assert new_locals < 256

    inject = [
        "    new-instance v%d, LPrRadioLambda;" % b_lam,
        "    const/4 v%d, 0x0" % b_tmp,
        "    invoke-direct {v%d, v%d}, LPrRadioLambda;-><init>(Z)V" % (b_lam, b_tmp),
        "    move-object v%d, %s" % (b_scope, scope_reg),
        '    const-string v%d, "private_radio_card"' % b_key,
        "    const/4 v%d, 0x2" % b_tmp,
        "    invoke-static {v%d, v%d, v%d, v%d}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V" % (b_scope, b_key, b_lam, b_tmp),
    ]
    # Non-range invoke registers must be <=15!
    # scope_reg is e.g. v4 or v10 (<=15 OK); our b_lam/b_tmp/b_scope/b_key are >=23 -> MUST use /range!
    inject = [
        "    new-instance v%d, LPrRadioLambda;" % b_lam,
        "    const/4 v%d, 0x0" % b_tmp,
        "    invoke-direct/range {v%d .. v%d}, LPrRadioLambda;-><init>(Z)V" % (b_lam, b_tmp),
        "    move-object v%d, %s" % (b_scope, scope_reg),
        '    const-string v%d, "private_radio_card"' % b_key,
        "    const/4 v%d, 0x2" % b_tmp,
        "    invoke-static/range {v%d .. v%d}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V" % (b_scope, b_tmp),
    ]
    # move-object non-range register limit: source scope_reg could be >15 (e.g. v10 ok, v16 not). Use move-object/from16 for safety.
    inject[3] = "    move-object/from16 v%d, %s" % (b_scope, scope_reg)

    body[loc_idx] = ".locals %d" % new_locals
    new_body = body[:m0_idx] + inject + body[m0_idx:]
    new_lines = lines[:start] + new_body + lines[end:]
    save(p, "\n".join(new_lines) + "\n")
    print("patched %s: locals %d->%d, scope=%s, inserted before m0 at body idx %d" % (fname, loc_val, new_locals, scope_reg, m0_idx))


# 3. v50: auraOrig_x3 + <init>(Application)
p, txt = load("smali/v50.smali")
assert "onExternalPlayStart" not in txt, "v50 already patched"

# auraOrig_x3
start, end, lines = find_method_span(txt, "auraOrig_x3(IJLjava/util/List;Z)V")
body = lines[start:end]
loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
loc_val = int(body[loc_idx].strip().split()[1])
assert any(re.search(r"\bp0\b", l) for l in body) and any(re.search(r"\bp4\b", l) for l in body)
r0 = loc_val
inject1 = [
    "    move-object/from16 v%d, p0" % r0,
    "    move-object/from16 v%d, p4" % (r0 + 1),
    "    invoke-static/range {v%d .. v%d}, Laurabuyfix/PrivateRadio;->onExternalPlayStart(Ljava/lang/Object;Ljava/lang/Object;)V" % (r0, r0 + 1),
]
body[loc_idx] = ".locals %d" % (loc_val + 2)
new_body = body[:loc_idx+1] + inject1 + body[loc_idx+1:]
lines = lines[:start] + new_body + lines[end:]
print("patched v50.auraOrig_x3: locals %d->%d" % (loc_val, loc_val + 2))

# <init>(Landroid/app/Application;)V
start, end, lines = find_method_span(lines and "\n".join(lines), "<init>(Landroid/app/Application;)V")
body = lines[start:end]
loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
loc_val = int(body[loc_idx].strip().split()[1])
# Find return-void in main flow (not catch handler ideally, take last return-void or check)
ret_indices = [i for i in range(loc_idx+1, len(body)) if body[i].strip() == "return-void"]
assert ret_indices, "no return-void in v50 init"
ri = ret_indices[0]
r0 = loc_val
inject2 = [
    "    move-object/from16 v%d, p0" % r0,
    "    invoke-static/range {v%d .. v%d}, Laurabuyfix/PrivateRadio;->onModelCreated(Ljava/lang/Object;)V" % (r0, r0),
]
body[loc_idx] = ".locals %d" % (loc_val + 1)
new_body = body[:ri] + inject2 + body[ri:]
lines = lines[:start] + new_body + lines[end:]
save(p, "\n".join(lines) + "\n")
print("patched v50.<init>: locals %d->%d at return idx %d" % (loc_val, loc_val + 1, ri))


# 4. vb3.l()Ljava/lang/String;
p, txt = load("smali/vb3.smali")
assert "onServerStartCheck" not in txt
start, end, lines = find_method_span(txt, "l()Ljava/lang/String;")
body = lines[start:end]
loc_idx = next(i for i in range(len(body)) if body[i].strip().startswith(".locals "))
loc_val = int(body[loc_idx].strip().split()[1])
assert any(re.search(r"\bp0\b", l) for l in body)
r0 = loc_val
inject4 = [
    "    move-object/from16 v%d, p0" % r0,
    "    invoke-static/range {v%d .. v%d}, Laurabuyfix/KugouSessionKeeper;->onServerStartCheck(Ljava/lang/Object;)V" % (r0, r0),
]
body[loc_idx] = ".locals %d" % (loc_val + 1)
new_body = body[:loc_idx+1] + inject4 + body[loc_idx+1:]
lines = lines[:start] + new_body + lines[end:]
save(p, "\n".join(lines) + "\n")
print("patched vb3.l: locals %d->%d" % (loc_val, loc_val + 1))
