# -*- coding: utf-8 -*-
import io, os, re, struct, subprocess, zipfile, hashlib
from collections import Counter

BT = r"D:\melody_final_work\tools\bt_extract\android-15"
DIST = r"D:\melody_final_work\b2_work\dist_b2"
APKS = {
    "main": (os.path.join(DIST, "MelodyMusicV4.1.0-b2-qq.apk"), "com.tencent.qqmusic", "QQ音乐", "V4.1.0-qq", "com.tencent.qqmusic.aurafiles"),
    "coexist": (os.path.join(DIST, "MelodyMusicV4.1.0-b2-coexist.apk"), "com.melodymusic", "Melody Music", "V4.1.0", "com.melodymusic.aurafiles"),
}


def read_uleb(b, off):
    res, sh = 0, 0
    while True:
        v = b[off]; off += 1
        res |= (v & 0x7f) << sh
        if not (v & 0x80): break
        sh += 7
    return res, off


def parse_dex(data):
    str_cnt, str_off = struct.unpack_from("<II", data, 0x38)
    type_cnt, type_off = struct.unpack_from("<II", data, 0x40)
    proto_cnt, proto_off = struct.unpack_from("<II", data, 0x48)
    meth_cnt, meth_off = struct.unpack_from("<II", data, 0x58)
    cls_cnt, cls_off = struct.unpack_from("<II", data, 0x60)

    strings = []
    for i in range(str_cnt):
        s_off = struct.unpack_from("<I", data, str_off + 4 * i)[0]
        _, p = read_uleb(data, s_off)
        end = data.index(b"\x00", p)
        strings.append(data[p:end].decode("utf-8", "replace"))

    types = []
    for i in range(type_cnt):
        idx = struct.unpack_from("<I", data, type_off + 4 * i)[0]
        types.append(strings[idx])

    def proto_desc(pidx):
        shorty_idx, ret_idx, params_off = struct.unpack_from("<III", data, proto_off + 12 * pidx)
        params = ""
        if params_off:
            sz = struct.unpack_from("<I", data, params_off)[0]
            for j in range(sz):
                tidx = struct.unpack_from("<H", data, params_off + 4 + 2 * j)[0]
                params += types[tidx]
        return "(" + params + ")" + types[ret_idx]

    method_ids = []
    for i in range(meth_cnt):
        cidx, pidx, nidx = struct.unpack_from("<HHI", data, meth_off + 8 * i)
        method_ids.append((types[cidx], strings[nidx], proto_desc(pidx)))

    # class -> defined method name+desc set, plus superclass name
    cls_defined = {}
    cls_super = {}
    for i in range(cls_cnt):
        off = cls_off + 32 * i
        cls_idx, access, sup_idx, itf_off, src_idx, ann_off, cdata_off, sv_off = struct.unpack_from("<8I", data, off)
        cname = types[cls_idx]
        cls_super[cname] = types[sup_idx] if sup_idx != 0 else None
        ms = set()
        if cdata_off:
            p = cdata_off
            def rd(p):
                return read_uleb(data, p)
            a = b = 0
            sf, p = rd(p); inf, p = rd(p); dm, p = rd(p); vm, p = rd(p)
            for _ in range(sf):
                d1, p = rd(p); d2, p = rd(p)
            for _ in range(inf):
                d1, p = rd(p); d2, p = rd(p)
            midx = 0
            for _ in range(dm):
                d, p = rd(p); midx += d
                flags, p = rd(p); code, p = rd(p)
                cls_method_sig = method_ids[midx]
                ms.add((cls_method_sig[1], cls_method_sig[2]))
            midx = 0
            for _ in range(vm):
                d, p = rd(p); midx += d
                flags, p = rd(p); code, p = rd(p)
                ms.add((method_ids[midx][1], method_ids[midx][2]))
        cls_defined[cname] = ms
    return cls_defined, cls_super, method_ids, strings


# Check CoverOverlay.loadBitmap callers from smali tree (thread context)
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
lb_callers = []
for sd in os.listdir(DEC):
    if not sd.startswith("smali"): continue
    for r, _, fs in os.walk(os.path.join(DEC, sd)):
        for f in fs:
            if f.endswith(".smali"):
                t = io.open(os.path.join(r, f), encoding="utf-8", errors="ignore").read()
                if "CoverOverlay;->loadBitmap(" in t:
                    cur = ""
                    for l in t.splitlines():
                        if l.startswith(".method "): cur = l
                        elif "CoverOverlay;->loadBitmap(" in l: lb_callers.append((f, cur[:90]))
print("CoverOverlay.loadBitmap callers in aurabuyfix:", lb_callers)
# Also external callers of CoverOverlay public entry points
co_ext = []
for sd in os.listdir(DEC):
    if not sd.startswith("smali"): continue
    for r, _, fs in os.walk(os.path.join(DEC, sd)):
        for f in fs:
            if f.endswith(".smali") and "aurabuyfix" not in os.path.join(r, f):
                t = io.open(os.path.join(r, f), encoding="utf-8", errors="ignore").read()
                for m in re.finditer(r"CoverOverlay;->(\w+)\(", t):
                    co_ext.append((f, m.group(1)))
print("CoverOverlay external entries:", sorted(set(co_ext)))

T_TOUCHED = {
    "Laurabuyfix/HomePad;", "Laurabuyfix/UniFav;", "Laurabuyfix/UniFavPerf;", "Laurabuyfix/UniFavPerf$Entry;",
    "Laurabuyfix/UniFavBadgeOpt;", "Laurabuyfix/PlaybackProbe;", "Laurabuyfix/PlaybackQueueOpt;",
    "Laurabuyfix/IntroDots;", "Laurabuyfix/IntroDotsOpt;", "Laurabuyfix/LoginVault;",
    "Laurabuyfix/IconSwitch;", "Laurabuyfix/IconSwitch$RowClick;",
}
# add all IconSwitch inner classes
for apkl in APKS.values():
    with zipfile.ZipFile(apkl[0]) as z:
        for n in z.namelist():
            if re.match(r"^classes\d*\.dex$", n):
                pass

for label, (apk, pkg, app_label, vn, auth) in APKS.items():
    print("================ VERIFY", label, os.path.basename(apk), "================")
    all_defs = []
    all_cdef = {}
    all_super = {}
    all_mids = []
    all_strings = set()
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        dex_names = sorted(n for n in names if re.match(r"^classes\d*\.dex$", n))
        for dn in dex_names:
            data = z.read(dn)
            cd, cs, mids, strs = parse_dex(data)
            for c, ms in cd.items():
                all_defs.append((dn, c))
                assert c not in all_cdef, "duplicate class %s" % c
                all_cdef[c] = ms
            all_super.update(cs)
            all_mids.extend(mids)
            all_strings.update(strs)
        arsc = z.read("resources.arsc")
        res_entries = names
    print("dex count:", len(dex_names), "total defined classes:", len(all_defs), "duplicates: 0")

    # Build full transitive method lookup (including parent class chain present in DEX)
    memo = {}
    def has_method(cls, name_desc, depth=0):
        if cls in all_cdef and name_desc in all_cdef[cls]:
            return True
        sup = all_super.get(cls)
        if sup and sup in all_cdef and depth < 40:
            return has_method(sup, name_desc, depth + 1)
        # check known superclass outside touched scope handled via smali search fallback
        return None

    # Also load tree-defined methods map for super fallback (covers non-class-def-in-dex? all classes are in dex)
    # For inherited methods from host classes outside touched (parent chain in all_cdef already covers all app classes)
    missing_refs = []
    checked_refs = 0
    for owner, mname, mdesc in all_mids:
        if owner not in T_TOUCHED and not any(owner.startswith(t[:-1] + "$") for t in T_TOUCHED if t.endswith(";")):
            continue
        # check owner itself (including its inner classes for IconSwitch$1 etc.)
        checked_refs += 1
        # Skip <init> on inner anonymous via super? check owner and super chain
        nd = (mname, mdesc)
        cur = owner
        found = False
        depth = 0
        while cur is not None and depth < 50:
            if cur in all_cdef and nd in all_cdef[cur]:
                found = True; break
            # handle array/Object or android framework super: stop if leaves app smali class set
            if cur not in all_super:
                break
            cur = all_super[cur]
            depth += 1
        if not found:
            # might be inherited from Android SDK superclass (e.g. View methods); filter to those whose defining class is outside app
            # find where chain stopped
            missing_refs.append((owner, mname + mdesc, cur))
    # Filter out inherited from android.* framework superclasses
    real_missing = []
    for owner, sig, stop_cls in missing_refs:
        if stop_cls is None or not stop_cls.startswith("L"):
            continue
        # if stop_cls is app class in all_cdef, method genuinely missing!
        if stop_cls in all_cdef:
            real_missing.append((owner, sig, "stopped at app class " + stop_cls))
        elif stop_cls in ("Ljava/lang/Object;",) and owner in T_TOUCHED:
            # check method is Object method (toString, etc.)
            if not sig.startswith(("toString(", "hashCode(", "equals(", "<init>()")):
                real_missing.append((owner, sig, "stopped at Object"))
    print("Checked method_ids on touched classes:", checked_refs, "real missing on app super chain:", len(real_missing))
    for m in real_missing[:20]: print("  REAL MISSING?", m)
    assert not real_missing, "missing method refs on touched classes!"

    # Manifest xmltree assertions
    r = subprocess.run([os.path.join(BT, "aapt.exe"), "dump", "xmltree", apk, "AndroidManifest.xml"],
                       capture_output=True, text=True, encoding="utf-8", errors="replace")
    assert r.returncode == 0
    tree = r.stdout
    assert 'package="' + pkg + '"' in tree
    assert 'android:versionName' in tree and vn in tree
    assert 'android:label' in tree
    def xml_blocks(txt, tag):
        lines = txt.splitlines()
        res = []
        i = 0
        while i < len(lines):
            m = re.match(r"^(\s*)E: " + re.escape(tag) + r"(?:\s|\(|$)", lines[i])
            if m:
                ind = len(m.group(1))
                j = i + 1
                while j < len(lines):
                    lm = re.match(r"^(\s*)E: ", lines[j])
                    if lm and len(lm.group(1)) <= ind:
                        break
                    j += 1
                res.append("\n".join(lines[i:j]))
                i = j
            else:
                i += 1
        return res

    alias_blocks = xml_blocks(tree, "activity-alias")
    assert len(alias_blocks) == 2, "expected exactly 2 activity-alias blocks, got %d" % len(alias_blocks)
    by_name = {}
    for b in alias_blocks:
        nm = re.search(r'android:name\(0x[0-9a-f]+\)="([^"]+)"', b).group(1)
        by_name[nm] = b
        assert "btm.m.auraplayer.MainActivity" in b, "targetActivity missing in alias " + nm
        assert "android.intent.category.LAUNCHER" in b, "LAUNCHER category missing in alias " + nm
        assert "android.intent.action.MAIN" in b, "MAIN action missing in alias " + nm
        lb = re.search(r'android:label\(0x[0-9a-f]+\)="([^"]+)"', b).group(1)
        assert lb == app_label, (nm, lb, app_label)
    assert set(by_name.keys()) == {"btm.m.auraplayer.LauncherDefault", "btm.m.auraplayer.LauncherDark"}
    d_blk = by_name["btm.m.auraplayer.LauncherDefault"]
    k_blk = by_name["btm.m.auraplayer.LauncherDark"]
    assert re.search(r'android:enabled\(0x[0-9a-f]+\)=\([^)]*\)0xffffffff', d_blk), "LauncherDefault must be enabled=true"
    assert re.search(r'android:enabled\(0x[0-9a-f]+\)=\([^)]*\)0x0\b', k_blk), "LauncherDark must be enabled=false"
    ic_d = re.search(r'android:icon\(0x[0-9a-f]+\)=@0x[0-9a-f]+', d_blk) or re.search(r'android:icon\(0x[0-9a-f]+\)=[^\n]+', d_blk)
    ic_k = re.search(r'android:icon\(0x[0-9a-f]+\)=@0x[0-9a-f]+', k_blk) or re.search(r'android:icon\(0x[0-9a-f]+\)=[^\n]+', k_blk)
    assert ic_d and ic_k and ic_d.group(0) != ic_k.group(0), "alias icons must be present and distinct: %s vs %s" % (ic_d, ic_k)

    main_blocks = [b for b in xml_blocks(tree, "activity")
                   if re.search(r'android:name\(0x[0-9a-f]+\)="btm\.m\.auraplayer\.MainActivity"', b)]
    assert len(main_blocks) == 1, "MainActivity block not uniquely found: %d" % len(main_blocks)
    assert "android.intent.category.LAUNCHER" not in main_blocks[0], "MainActivity still has LAUNCHER category!"
    assert "android.intent.action.MAIN" not in main_blocks[0], "MainActivity still has MAIN action!"
    print("Manifest MainActivity + 2 activity-alias xmltree assertions PASSED")
    # provider authority
    assert auth in tree and "aurabuyfix.UpdateFileProvider" in tree

    # Launcher intent resolution verified at xmltree level (aapt badging launchable-activity only lists <activity>, not <activity-alias> per AOSP aapt limitation)
    b = subprocess.run([os.path.join(BT, "aapt.exe"), "dump", "badging", apk], capture_output=True, text=True, encoding="utf-8", errors="replace").stdout
    assert "package:" in b and "application:" in b

    # Check resources: WebP & locale configs
    webp_files = [n for n in res_entries if n.startswith("res/") and n.endswith(".webp")]
    png_files = [n for n in res_entries if n.startswith("res/") and n.endswith(".png")]
    print("APK res .webp files:", len(webp_files), "res .png files:", len(png_files))
    assert len(webp_files) >= 40, "webp count too low!"
    # Check dark icon drawable resource names in arsc
    for rn in ["ic_launcher_background_dark", "ic_launcher_dark"]:
        assert rn.encode("utf-8") in arsc or rn.encode("utf-16-le") in arsc, rn + " missing in arsc"
    # Check locale configurations via aapt dump configurations
    ll_line = [l for l in b.splitlines() if l.startswith("locales:")][0]
    locales = set(re.findall(r"'([^']+)'", ll_line)) - {"--_--"}
    langs = set(x.split("-")[0] for x in locales)
    print("APK locales:", sorted(locales))
    assert not ({"fr", "de", "ar", "ko", "es", "ru"} & langs), "deleted locales still in APK!"
    assert "zh" in langs and "en" in langs and "ja" in langs

    # Version strings exact in DEX strings
    if label == "main":
        assert vn in all_strings
    else:
        assert "V4.1.0" in all_strings and "V4.1.0-qq" not in all_strings

print("ALL APK STATIC AUDITS PASSED")
