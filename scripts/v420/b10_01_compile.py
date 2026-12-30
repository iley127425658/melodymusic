# -*- coding: utf-8 -*-
import io, os, re, shutil, subprocess, sys, zipfile

WORK = r"D:\melody_final_work\b10_work\b10_build"
DEC = r"D:\melody_final_work\singfix_v3\dec_clean"
SRC_DIR = r"D:\melody_final_work\b10_work\src\aurabuyfix"
STUB_SRC = os.path.join(WORK, "b4_stubs_src", "aurabuyfix")
STUB_OUT = os.path.join(WORK, "b4_stubs_classes")
OUT_CLASSES = os.path.join(WORK, "b4_out_classes")
DEX_DIR = os.path.join(WORK, "b4_dex")
GEN_SMALI = os.path.join(WORK, "b4_gen_smali")

JDK_BIN = r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin"
JAVA = os.path.join(JDK_BIN, "java.exe")
JAVAC = os.path.join(JDK_BIN, "javac.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
APKTOOL = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\apktool.jar"

TARGETS = ["AdvancedSettingsPage", "VariantHub", "AdvAboutSwap"]
TARGET_SET = set(TARGETS)
HAND_OUTERS = {"CRef"}

os.makedirs(WORK, exist_ok=True)
# Clean output dirs (fresh every run)
for d in (STUB_SRC, STUB_OUT, OUT_CLASSES, DEX_DIR, GEN_SMALI):
    if os.path.exists(d):
        shutil.rmtree(d)
    os.makedirs(d, exist_ok=True)

# 1. Index aurabuyfix smali classes across 6 smali dirs
class_to_smali = {}
smali_roots = []
for i in range(1, 7):
    r = os.path.join(DEC, "smali" if i == 1 else f"smali_classes{i}")
    if os.path.isdir(r):
        smali_roots.append(r)
        sub = os.path.join(r, "aurabuyfix")
        if os.path.isdir(sub):
            for fn in os.listdir(sub):
                if fn.endswith(".smali"):
                    name = fn[:-6]
                    class_to_smali[name] = os.path.join(sub, fn)
print(f"[INFO] indexed {len(class_to_smali)} aurabuyfix smali classes")

# 2. Find which outer class names are directly referenced in target Java sources
all_src = ""
for t in TARGETS:
    all_src += "\n" + io.open(os.path.join(SRC_DIR, t + ".java"), encoding="utf-8").read()

# Map outer name -> list of inner smali names
outer_inners = {}
for name in class_to_smali:
    parts = name.split("$")
    if parts[0] in TARGET_SET:
        continue
    outer_inners.setdefault(parts[0], []).append(name)

needed_outers = []
for outer in sorted(outer_inners.keys()):
    if re.search(r'\b' + re.escape(outer) + r'\b', all_src):
        needed_outers.append(outer)

# Also include inner classes whose binary name C$Inner appears via Class.forName or Outer.Inner
needed_smali_classes = set()
for outer in needed_outers:
    for full in outer_inners[outer]:
        parts = full.split("$")
        if len(parts) == 1:
            needed_smali_classes.add(full)
        else:
            # include if inner simple name referenced as Outer.Inner or "C$Inner" string
            inner_simple = parts[-1]
            if re.search(r'\b' + re.escape(outer) + r'\s*\.\s*' + re.escape(inner_simple) + r'\b', all_src) or (outer + "$" + inner_simple) in all_src:
                needed_smali_classes.add(full)

print("[INFO] stub outer classes:", ", ".join(needed_outers))

def desc_to_java(desc, varargs_last=False):
    # Returns java type string and position of array if varargs handled outside
    pos = [0]
    def parse():
        c = desc[pos[0]]
        if c == '[':
            pos[0] += 1
            return parse() + '[]'
        pos[0] += 1
        m = {'V': 'void', 'Z': 'boolean', 'B': 'byte', 'S': 'short', 'C': 'char', 'I': 'int', 'J': 'long', 'F': 'float', 'D': 'double'}
        if c in m:
            return m[c]
        if c == 'L':
            end = desc.index(';', pos[0])
            cls = desc[pos[0]:end].replace('/', '.').replace('$', '.')
            pos[0] = end + 1
            return cls
        raise ValueError("bad desc: " + desc)
    return parse()

def default_ret(jtype):
    if jtype == "void": return ""
    if jtype == "boolean": return "return false;"
    if jtype in ("byte", "short", "char", "int", "long", "float", "double"): return "return 0;"
    return "return null;"

method_re = re.compile(r'^\.method\s+(.*)$')
sig_re = re.compile(r'^([^\(]+)\((.*)\)(.+)$')
field_re = re.compile(r'^\.field\s+(.*)$')

# Track emitted outer stubs and nested static classes
outer_nested = {}

for full in sorted(needed_smali_classes):
    if '$' not in full:
        pass

# Generate each stub file: outer top-level + nested static classes for included inners
def parse_smali_members(spath):
    txt = io.open(spath, encoding="utf-8").read().splitlines()
    ctors = []
    methods = []
    fields = []
    in_method = False
    mflags, msig = None, None
    for ln in txt:
        s = ln.strip()
        if s.startswith(".method "):
            in_method = True
            mflags = s[len(".method "):]
            msig = None
            continue
        if in_method:
            if s.startswith(".end method"):
                if msig is not None:
                    m = sig_re.match(msig)
                    if m:
                        mname = m.group(1)
                        pdesc = m.group(2)
                        rdesc = m.group(3)
                        is_varargs = "varargs" in (mflags or "")
                        # parse param descriptors
                        params = []
                        i = 0
                        while i < len(pdesc):
                            st = i
                            while pdesc[i] == '[': i += 1
                            if pdesc[i] == 'L':
                                i = pdesc.index(';', i) + 1
                            else:
                                i += 1
                            params.append(pdesc[st:i])
                        jparams = []
                        for pi, pd in enumerate(params):
                            jt = desc_to_java(pd)
                            if is_varargs and pi == len(params) - 1 and pd.startswith('['):
                                # replace last [] with ...
                                jt = desc_to_java(pd[:-1]) + "..."
                            jparams.append(f"{jt} p{pi}")
                        if mname == "<init>":
                            # drop synthetic outer this param if first param is outer class
                            ctors.append((jparams, full_class_name_txt))
                        elif not mname.startswith("<"):
                            # skip methods that collide by name+param after dropping nothing
                            rt = desc_to_java(rdesc)
                            is_static = "static" in (mflags or "")
                            vis = "public"
                            methods.append((is_static, f"{vis} {'static ' if is_static else ''}{rt} {mname}({', '.join(jparams)})", default_ret(rt), msig))
            in_method = False
            continue
        if in_method:
            if s.startswith("name=") or s.startswith(".param"):
                pass
        # method signature is first non-directive line inside .method block
        if s.endswith(")") or ("(" in s and not s.startswith(".")):
            pass

# Cleaner line-based parser tracking block state explicitly
def parse_smali_class(cname, spath):
    lines = io.open(spath, encoding="utf-8").read().splitlines()
    ctors_raw = []
    methods_raw = []
    fields_raw = []
    state = None
    hdr = None
    params = []
    for ln in lines:
        s = ln.strip()
        if state is None:
            if s.startswith(".method "):
                state = "method"; hdr = s[8:]; params = []; msig = None
            elif s.startswith(".field "):
                fb = s[7:]
                # name:desc = optional init
                idx = fb.find(":")
                if idx > 0:
                    nm = fb[:idx].split()[-1]
                    desc = fb[idx+1:].split()[0].split('=')[0].strip()
                    # strip trailing '=' initializer part safely
                    eq = fb[idx+1:].find('=')
                    desc = fb[idx+1:idx+1+eq].strip() if eq >= 0 else fb[idx+1:].strip()
                    fields_raw.append((fb, nm, desc))
        elif state == "method":
            if s.startswith(".end method"):
                sig = hdr.split()[-1]
                methods_raw.append((hdr, sig, list(params)))
                state = None; hdr = None; params = []
            elif s.startswith(".param "):
                # format .param p0, "name" or .param p0
                pass
            elif not s.startswith(".") and "(" in s and ")" in s:
                # signature line inside method block (smali puts method sig right after .method header)
                hdr = s  # authoritative signature line (may have annotations line? .method line has flags only, next line is name(params)ret)
    # Extract method signature reliably by regex over whole text blocks instead:
    txt = "\n".join(lines)
    methods_parsed = []
    for m in re.finditer(r'(?ms)^\.method\s+([^\n]+)\n.*?\n\.end method', txt):
        flags = m.group(1)
        sig = flags.split()[-1]
        if "(" not in sig:
            continue
        mm = sig_re.match(sig)
        if not mm:
            continue
        mname, pdesc, rdesc = mm.group(1), mm.group(2), mm.group(3)
        params = []
        i = 0
        while i < len(pdesc):
            st = i
            while i < len(pdesc) and pdesc[i] == '[': i += 1
            if i < len(pdesc) and pdesc[i] == 'L':
                i = pdesc.index(';', i) + 1
            else:
                i += 1
            params.append(pdesc[st:i])
        is_varargs = "varargs" in flags
        is_static = "static" in flags
        methods_parsed.append((flags, mname, params, rdesc, is_varargs, is_static))
    return methods_parsed, fields_raw

def raw_desc_refs_ok(params, rdesc):
    all_d = list(params) + ([rdesc] if rdesc else [])
    for d in all_d:
        for m in re.finditer(r'L([^;]+);', d):
            internal = m.group(1).replace('/', '.')  # aurabuyfix.Xxx$Yyy
            if not internal.startswith("aurabuyfix."):
                continue
            cls_part = internal[len("aurabuyfix."):]
            if cls_part.replace("$", ".").count(".") >= 2:
                return False
            top = cls_part.split("$")[0]
            if top in TARGET_SET or top in HAND_OUTERS:
                continue
            # check if the exact binary name is among emitted stub binary names (with $ separator)
            bin_name = cls_part.replace(".", "$")
            full_bin = "aurabuyfix." + bin_name
            if full_bin not in STUB_BINARY_NAMES:
                # inner dots after top convert to $ in binary name; verify conversion:
                fixed = "aurabuyfix." + cls_part[:len(top)] + "$" + cls_part[len(top)+1:] if len(cls_part) > len(top) else internal
                if fixed not in STUB_BINARY_NAMES and internal not in STUB_BINARY_NAMES:
                    return False
    return True

def render_class(cname, methods_parsed, fields_raw, as_nested=False):
    simple = cname.split("$")[-1] if as_nested else cname.split("$")[-1]
    out = []
    mod = "public static " if as_nested else "public "
    out.append(f"{mod}class {simple} {{")
    # constructors
    seen_ctor = set()
    for flags, mname, params, rdesc, is_varargs, is_static in methods_parsed:
        if mname != "<init>":
            continue
        pdescs = list(params)
        # drop outer this synthetic param for inner classes
        if cname.count("$") >= 1 and pdescs:
            outer_internal = "L" + ("aurabuyfix/" + cname.split("$")[0]) + ";"
            if pdescs[0] == outer_internal:
                pdescs = pdescs[1:]
        key = tuple(pdescs)
        if not raw_desc_refs_ok(pdescs, "V"):
            continue
        if key in seen_ctor:
            continue
        seen_ctor.add(key)
        jp = []
        for pi, pd in enumerate(pdescs):
            jt = desc_to_java(pd)
            if is_varargs and pi == len(pdescs) - 1 and pd.startswith('[') and pd != '[':
                jt = desc_to_java(pd[1:]) + "..."
            jp.append(f"{jt} a{pi}")
        out.append(f"    public {simple}({', '.join(jp)}) {{}}")
    if not seen_ctor:
        out.append(f"    public {simple}() {{}}")
    # fields
    seen_f = set()
    for raw, nm, desc in fields_raw:
        if nm in seen_f or not re.match(r'^[A-Za-z_$][A-Za-z0-9_$]*$', nm):
            continue
        if not raw_desc_refs_ok([], desc):
            continue
        seen_f.add(nm)
        try:
            jt = desc_to_java(desc)
        except Exception:
            continue
        st = "static " if "static" in raw else ""
        out.append(f"    public {st}{jt} {nm};")
    # methods
    seen_m = set()
    for flags, mname, params, rdesc, is_varargs, is_static in methods_parsed:
        if mname.startswith("<"):
            continue
        if not re.match(r'^[A-Za-z_$][A-Za-z0-9_$]*$', mname):
            continue
        if not raw_desc_refs_ok(params, rdesc):
            continue
        try:
            rt = desc_to_java(rdesc)
            ptypes = []
            for pi, pd in enumerate(params):
                jt = desc_to_java(pd)
                if is_varargs and pi == len(params) - 1 and pd.startswith('['):
                    jt = desc_to_java(pd[1:]) + "..."
                ptypes.append(jt)
        except Exception:
            continue
        sig_key = (mname, tuple(ptypes), is_static)
        if sig_key in seen_m:
            continue
        seen_m.add(sig_key)
        st = "static " if is_static else ""
        jp = [f"{pt} a{pi}" for pi, pt in enumerate(ptypes)]
        out.append(f"    public {st}{rt} {mname}({', '.join(jp)}) {{ {default_ret(rt)} }}")
    out.append("}")
    return "\n".join(out)

# Precompute stub binary names: all needed outers + all their non-numeric inner classes
STUB_BINARY_NAMES = set()
for outer in needed_outers:
    if outer in HAND_OUTERS:
        continue
    STUB_BINARY_NAMES.add("aurabuyfix." + outer)
    for n in outer_inners[outer]:
        if '$' in n and not n.split("$")[-1].isdigit():
            STUB_BINARY_NAMES.add("aurabuyfix." + n.replace("$", "."))
            STUB_BINARY_NAMES.add("aurabuyfix." + n)  # cover raw $ form if any

for outer in needed_outers:
    if outer in HAND_OUTERS:
        continue
    main_methods, main_fields = parse_smali_class(outer, class_to_smali[outer])
    code = "package aurabuyfix;\n\n" + render_class(outer, main_methods, main_fields, False) + "\n"
    nested_blocks = []
    for n in sorted(outer_inners[outer]):
        if '$' not in n or n.split("$")[-1].isdigit():
            continue
        im, iff = parse_smali_class(n, class_to_smali[n])
        nb = render_class(n, im, iff, True)
        # deeper nesting ($ inside inner) -> emit only direct $ inners to avoid invalid java names; render_class simple name uses last segment
        nested_blocks.append(nb)
    if nested_blocks:
        idx = code.rstrip().rfind("}")
        code = code.rstrip()[:idx] + "\n" + "\n".join(nested_blocks) + "\n}\n"
    io.open(os.path.join(STUB_SRC, outer + ".java"), "w", encoding="utf-8").write(code)

# Also need non-aurabuyfix classes referenced directly in target Java? Check for other packages in source:
other_pkg_refs = set(re.findall(r'\b(?:btm\.m\.[A-Za-z0-9_.]+|com\.tencent\.[A-Za-z0-9_.]+)\b', all_src))
if other_pkg_refs:
    print("[WARN] external pkg refs in Java source:", sorted(other_pkg_refs)[:20])

# Copy hand-written repo stubs (exact bridges like CRef)
REPO_STUBS = r"C:\Users\iyaee\OneDrive\桌面\MelodyMusic\melodymusic-repo\patch_src\stubs"
shutil.copy2(os.path.join(REPO_STUBS, "aurabuyfix", "CRef.java"), os.path.join(STUB_SRC, "CRef.java"))
_cref_p = os.path.join(STUB_SRC, "CRef.java")
_cref_t = io.open(_cref_p, encoding="utf-8").read()
if "interface Cb0" not in _cref_t:
    _idx = _cref_t.rstrip().rfind("}")
    _cref_t = _cref_t[:_idx] + "\n    public interface Cb0 { public Object run() throws Throwable; }\n    public static Object f0(Cb0 cb) { return null; }\n}\n"
    _cref_t = re.sub(r'\)\s*throws\s+[A-Za-z0-9_.]+\s*\{', ') {', _cref_t)
    io.open(_cref_p, "w", encoding="utf-8").write(_cref_t)
os.makedirs(os.path.join(STUB_SRC, "rootpkg"), exist_ok=True)
shutil.copy2(os.path.join(REPO_STUBS, "cd2.java"), os.path.join(STUB_SRC, "rootpkg", "cd2.java"))

# Provide minimal placeholder for target outer classes referenced by other stubs during stub-only compile
for _t in TARGETS:
    _ph = os.path.join(STUB_SRC, _t + ".java")
    if not os.path.exists(_ph):
        io.open(_ph, "w", encoding="utf-8").write("package aurabuyfix;\npublic class " + _t + " {}\n")

# Fix SettingsModPatch.ItemBody stub: must be an interface, not a class
_smp = os.path.join(STUB_SRC, "SettingsModPatch.java")
_smp_txt = io.open(_smp, encoding="utf-8").read()
_marker = "public static class ItemBody {"
_mi = _smp_txt.index(_marker)
_d = 0
_j = _mi
while _j < len(_smp_txt):
    if _smp_txt[_j] == "{": _d += 1
    elif _smp_txt[_j] == "}":
        _d -= 1
        if _d == 0:
            _j += 1
            break
    _j += 1
_smp_txt = _smp_txt[:_mi] + "public interface ItemBody {\n    public void run(Object a0);\n}" + _smp_txt[_j:]
io.open(_smp, "w", encoding="utf-8").write(_smp_txt)
print("[OK] ItemBody stub fixed to interface")

# Compile stubs first (stub references between classes resolved from stubs_src)
stub_java_files = []
for r0, _, fns in os.walk(os.path.dirname(STUB_SRC)):
    for fn in fns:
        if fn.endswith(".java"):
            stub_java_files.append(os.path.join(r0, fn))
print(f"[INFO] compiling {len(stub_java_files)} stub java files...")
cmd_stub = [JAVAC, "-J-Duser.language=en", "-J-Dfile.encoding=UTF-8", "-source", "8", "-target", "8",
            "-nowarn", "-proc:none", "-encoding", "UTF-8", "-bootclasspath", ANDROID_JAR,
            "-d", STUB_OUT] + stub_java_files
p = subprocess.run(cmd_stub, capture_output=True, text=True, encoding="utf-8", errors="replace")
if p.returncode != 0:
    print(p.stdout)
    print(p.stderr)
    sys.exit(1)
print("[OK] stubs compiled")

# Compile target Java files against stubs
target_java_files = [os.path.join(SRC_DIR, t + ".java") for t in TARGETS]
cmd_t = [JAVAC, "-J-Duser.language=en", "-J-Dfile.encoding=UTF-8", "-source", "8", "-target", "8",
         "-Xmaxerrs", "500", "-implicit:none", "-XDstringConcat=inline", "-nowarn", "-proc:none", "-encoding", "UTF-8",
         "-bootclasspath", ANDROID_JAR, "-classpath", STUB_OUT, "-d", OUT_CLASSES] + target_java_files
p = subprocess.run(cmd_t, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("=== javac targets stdout ===")
print(p.stdout)
print("=== javac targets stderr ===")
print(p.stderr)
if p.returncode != 0:
    sys.exit(2)
print("[OK] target Java compiled")

# Collect all .class files (excluding none - all are target family classes)
class_files = []
for root, dirs, files in os.walk(OUT_CLASSES):
    for f in sorted(files):
        if f.endswith(".class"):
            class_files.append(os.path.join(root, f))
print(f"[INFO] D8 input {len(class_files)} .class files")
class_list_file = os.path.join(WORK, "b4_d8_inputs.txt")
io.open(class_list_file, "w", encoding="utf-8").write("\n".join(class_files) + "\n")

cmd_d8 = [JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
          "--lib", ANDROID_JAR, "--output", DEX_DIR] + class_files
p = subprocess.run(cmd_d8, capture_output=True, text=True, encoding="utf-8", errors="replace")
print("=== D8 stdout ===")
print(p.stdout)
print("=== D8 stderr ===")
print(p.stderr)
if p.returncode != 0:
    sys.exit(3)
print("[OK] D8 dex created")

cmd_bak = [JAVA, "-cp", r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\jadx\lib\*", "org.jf.baksmali.Main", "disassemble",
           os.path.join(DEX_DIR, "classes.dex"), "-o", GEN_SMALI, "-a", "21"]
p = subprocess.run(cmd_bak, capture_output=True, text=True, encoding="utf-8", errors="replace")
print(p.stdout)
print(p.stderr)
if p.returncode != 0:
    sys.exit(4)
smali_count = sum(len([f for f in fs if f.endswith(".smali")]) for _, _, fs in os.walk(GEN_SMALI))
print(f"[OK] baksmali produced {smali_count} smali files under {GEN_SMALI}")
