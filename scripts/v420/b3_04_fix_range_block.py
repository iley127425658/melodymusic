import io
from pathlib import Path

DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")

for rel in ["smali/qr0.smali", "smali/rp.smali"]:
    p = DEC / rel
    lines = io.open(str(p), encoding="utf-8").read().splitlines()
    start_idx = next(i for i, l in enumerate(lines) if l.strip().startswith("new-instance") and "LPrRadioLambda;" in l)
    # block is 7 lines
    block = lines[start_idx:start_idx+7]
    # find scope move line index (3) to extract source reg
    m_line = block[3]  # move-object/from16 v19, v10
    src_scope = m_line.split(",")[1].strip()
    # n0 is the base register used in m_line (e.g. v19)
    base = int(m_line.split()[1].split(",")[0][1:]) - 2  # previous layout used base+2 as scope
    r_scope = base
    r_key = base + 1
    r_lam = base + 2
    r_flag = base + 3
    # Also verify original method locals: find nearest .locals above
    loc_idx = max(i for i in range(start_idx) if lines[i].strip().startswith(".locals"))
    old_locals = base  # original .locals was base
    lines[loc_idx] = ".locals %d" % (base + 4)
    new_block = [
        "    move-object/from16 v%d, %s" % (r_scope, src_scope),
        '    const-string v%d, "private_radio_card"' % r_key,
        "    new-instance v%d, LPrRadioLambda;" % r_lam,
        "    const/16 v%d, 0x0" % r_flag,
        "    invoke-direct/range {v%d .. v%d}, LPrRadioLambda;-><init>(Z)V" % (r_lam, r_flag),
        "    const/16 v%d, 0x2" % r_flag,
        "    invoke-static/range {v%d .. v%d}, Lrg3;->m0(Lrg3;Ljava/lang/Object;Lcd2;I)V" % (r_scope, r_flag),
    ]
    lines[start_idx:start_idx+7] = new_block
    io.open(str(p), "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")
    print(rel, "locals", old_locals, "->", base+4)
    for l in new_block: print("   ", l)
