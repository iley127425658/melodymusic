import re, glob, os, difflib, sys
from collections import deque

# Type lattice strings:
# 'I' int (incl boolean/char/byte/short), 'F' float, 'C' const (unknown bits, ok for I or F, value may be 0),
# 'Z0' known zero const (ok for I, F, Object), 'O:<desc>' object/array of type desc, 'O' object unknown, 'J' wide low (J/D), 'J2' wide high half,
# None = uninitialized

def type_is_int(t): return t in ('I', 'C', 'Z0')
def type_is_float(t): return t in ('F', 'C', 'Z0')
def type_is_obj(t): return t is not None and (t.startswith('O') or t == 'Z0')
def type_is_wide(t): return t == 'J'

def merge_type(a, b):
    if a == b: return a
    if a is None or b is None: return None
    # conflicts -> mark '?' if irreconcilable? Keep concrete precision; conflict means invalid merge
    if a in ('C', 'Z0') and b in ('I',): return 'I' if b == 'I' else b
    if b in ('C', 'Z0') and a == 'I': return 'I'
    if a in ('C', 'Z0') and b == 'F': return 'F'
    if b in ('C', 'Z0') and a == 'F': return 'F'
    if a in ('C', 'Z0') and b in ('C', 'Z0'): return 'C' if ('C' in (a, b)) else 'Z0'
    if a.startswith('O') and b.startswith('O'): return 'O'
    return 'CONFLICT:' + str(a) + '|' + str(b)

def parse_args_desc(argstr):
    return re.findall(r'\[*L[^;]+;|\[*[BCDFIJSZ]', argstr)

def parse_invoke_types(desc):
    p = desc.index('('); e = desc.index(')', p)
    argstr = desc[p+1:e]
    ret = desc[e+1:]
    args = parse_args_desc(argstr)
    types = []
    for a in args:
        if a[-1] in ('J', 'D'): types.append('J')
        elif a[-1] == 'F': types.append('F')
        elif a.startswith('L') or a.startswith('['): types.append('O:' + a)
        else: types.append('I')
    if ret.startswith('V'): rtype = None
    elif ret[-1] in ('J', 'D'): rtype = 'J'
    elif ret[-1] == 'F': rtype = 'F'
    elif ret.startswith('L') or ret.startswith('['): rtype = 'O:' + ret
    else: rtype = 'I'
    return types, rtype

def check_method(s, header, clsname):
    errs = []
    lm = re.search(r'^\s*\.locals (\d+)\s*$', s, re.M)
    if not lm: return []
    locals_n = int(lm.group(1))
    toks = header.split()
    is_static = 'static' in toks[1:]
    args_desc = header[header.index('(')+1:header.index(')')]
    ret_desc = header[header.index(')')+1:].strip()
    if is_static: seq = parse_args_desc(args_desc)
    else: seq = ['L' + clsname[1:-1] + ';'] + parse_args_desc(args_desc)

    param_types = {}
    pos = locals_n
    for k, t in enumerate(seq):
        if t[-1] in ('J', 'D'):
            param_types[pos] = 'J'; param_types[pos+1] = 'J2'
        elif t[-1] == 'F': param_types[pos] = 'F'
        elif t.startswith('L') or t.startswith('['): param_types[pos] = 'O:' + t
        else: param_types[pos] = 'I'
        if t[-1] in ('J', 'D'): pos += 2
        else: pos += 1
    pmax = pos
    # pK alias -> locals_n + K
    # Map p indices: p0 = locals_n
    def resolve_reg(tok):
        tok = tok.strip()
        if tok.startswith('v') and tok[1:].isdigit(): return int(tok[1:])
        if tok.startswith('p') and tok[1:].isdigit():
            return locals_n + int(tok[1:])
        return None

    max_reg = max(locals_n + 40, pmax + 10)

    # Build instruction list (skip directives, labels recorded as addresses)
    lines = s.split('\n')[1:]
    instrs = []  # (orig_line_idx, text)
    labels = {}
    for i, raw in enumerate(lines):
        l = raw.strip()
        if not l or l.startswith('#') or l.startswith('.'):
            continue
        if l.startswith(':'):
            labels[l.split()[0]] = len(instrs)
            continue
        instrs.append((i, l))

    # Exception handlers: map try start label -> catch labels
    handlers_at = {}  # instr index -> list of handler label targets
    # parse .catch directives from raw lines
    raw_txt = '\n'.join(lines)
    label_list = sorted(labels.items(), key=lambda kv: kv[1])
    def find_lbl_idx(lbl):
        return labels.get(lbl)
    for m in re.finditer(r'\.catch(?:all)?\s+\{:(\w+)\s+\.\.\s+:(\w+)\}\s+:(\w+)', raw_txt):
        l1, l2, hl = ':' + m.group(1), ':' + m.group(2), ':' + m.group(3)
        if l1 in labels and l2 in labels and hl in labels:
            for idx in range(labels[l1], min(labels[l2], len(instrs))):
                handlers_at.setdefault(idx, set()).add(labels[hl])
    for m in re.finditer(r'\.catch\s+\S+\s+\{:(\w+)\s+\.\.\s+:(\w+)\}\s+:(\w+)', raw_txt):
        pass

    start_state = [None] * max_reg
    for k, v in param_types.items():
        start_state[k] = v

    # state at each instruction index
    states = {0: start_state}
    q = deque([0])
    visited_count = 0

    def set_reg(st, r, t):
        if r is None: return
        # writing 32-bit into low half of wide kills wide at r-1
        if st[r] == 'J2' and r - 1 >= 0:
            st[r-1] = None
        if r + 1 < max_reg and st[r+1] == 'J2' or (r > 0 and st[r-1] == 'J'):
            # overwriting low of a wide or high of wide breaks wide pair
            if r > 0 and st[r-1] == 'J': st[r-1] = None
        st[r] = t
        if t == 'J' and r + 1 < max_reg:
            st[r+1] = 'J2'

    def arg_ok(expected, actual):
        if expected == 'I': return type_is_int(actual)
        if expected == 'F': return type_is_float(actual)
        if expected == 'J': return type_is_wide(actual)
        if expected and expected.startswith('O'): return type_is_obj(actual)
        return True

    while q and visited_count < 200000:
        visited_count += 1
        pc = q.popleft()
        if pc >= len(instrs): continue
        st = list(states[pc])
        orig_i, l = instrs[pc]
        nxt = [pc + 1]
        exc_edges = [h for h in handlers_at.get(pc, ())]

        # opcode parse
        parts = l.split(None, 1)
        op = parts[0]
        rest = parts[1].strip() if len(parts) > 1 else ''
        # split operands respecting {..}
        ops = []
        if '{' in rest:
            b0 = rest.index('{'); b1 = rest.index('}')
            before = rest[:b0].strip().rstrip(',')
            inside = rest[b0+1:b1]
            after = rest[b1+1:].strip().lstrip(',').strip()
            if before: ops.append(before)
            ops.append('{' + inside + '}')
            if after: ops.append(after)
        else:
            ops = [x.strip() for x in rest.split(',') if x.strip()]

        def get_r(i):
            return resolve_reg(ops[i]) if i < len(ops) else None

        def bad(msg):
            errs.append('L%d %s [%s] %s | state regs: %s' % (orig_i + 2, header[:45], l, msg, {k: st[k] for k in sorted({get_r(j) for j in range(len(ops)) if not ops[j].startswith('{')} - {None}) if k is not None and k < max_reg}))

        if op.startswith('move-result'):
            # requires prev was invoke or field get - track loosely: just check prev instruction
            if pc > 0:
                pop = instrs[pc-1][1].split()[0]
                if pop.startswith('invoke-'):
                    desc = instrs[pc-1][1].split(',')[-1].strip()
                    _, rt = parse_invoke_types(desc)
                    r = get_r(0)
                    # float-return vs object vs int vs wide
                    if rt == 'J':
                        if st[r] != 'J': bad('move-result-wide mismatch prev rt=%s' % rt)
                    elif rt == 'F':
                        # move-result for float has same opcode move-result; type set to F
                        set_reg(st, r, 'F')
                    elif rt and rt.startswith('O'):
                        set_reg(st, r, 'O')
                    else:
                        set_reg(st, r, 'I')
            r = get_r(0)

        elif op in ('move', 'move/from16', 'move/16'):
            r, s2 = get_r(0), get_r(1)
            t = st[s2] if s2 is not None and s2 < max_reg else None
            if t in (None, 'J', 'J2', 'CONFLICT') or (isinstance(t, str) and t.startswith('CONFLICT')):
                bad('move from non-int/invalid reg %s type=%s' % (ops[1], t))
            set_reg(st, r, t if t not in ('C', 'Z0') else t)
        elif op in ('move-object', 'move-object/from16', 'move-object/16'):
            r, s2 = get_r(0), get_r(1)
            t = st[s2] if s2 is not None and s2 < max_reg else None
            if not type_is_obj(t):
                bad('move-object from non-object %s type=%s' % (ops[1], t))
            set_reg(st, r, t)
        elif op in ('move-wide', 'move-wide/from16', 'move-wide/16'):
            r, s2 = get_r(0), get_r(1)
            if st[s2] != 'J': bad('move-wide from non-wide %s' % ops[1])
            set_reg(st, r, 'J')

        elif op.startswith('const'):
            r = get_r(0)
            val = ops[1] if len(ops) > 1 else ''
            is_zero = val in ('0x0', '0', '-0x0')
            if op == 'const-wide' or op == 'const-wide/16' or op == 'const-wide/32' or op == 'const-wide/high16':
                set_reg(st, r, 'J')
            elif op == 'const/high16':
                set_reg(st, r, 'F' if not is_zero else 'Z0')
            else:
                set_reg(st, r, 'Z0' if is_zero else 'C')

        elif op.startswith('iget') or op.startswith('sget'):
            is_static_f = op.startswith('sget')
            fref = ops[-1]
            ft = fref.split(':')[-1]
            r = get_r(0)
            if not is_static_f:
                orr = get_r(1)
                if orr is None or not type_is_obj(st[orr]):
                    bad('iget on non-object reg %s type=%s' % (ops[1], st[orr] if orr is not None else None))
            if ft.startswith('L') or ft.startswith('['):
                set_reg(st, r, 'O')
            elif ft == 'J':
                set_reg(st, r, 'J')
            elif ft == 'F':
                set_reg(st, r, 'F')
            else:
                set_reg(st, r, 'I')

        elif op.startswith('iput') or op.startswith('sput'):
            is_static_f = op.startswith('sput')
            fref = ops[-1]
            ft = fref.split(':')[-1]
            r = get_r(0)
            rt = st[r] if r is not None else None
            if not is_static_f:
                orr = get_r(1)
                if orr is None or not type_is_obj(st[orr]):
                    bad('iput on non-object reg %s type=%s' % (ops[1], st[orr] if orr is not None else None))
            if ft.startswith('L') or ft.startswith('['):
                if not type_is_obj(rt): bad('iput-object with non-object %s type=%s' % (ops[0], rt))
            elif ft == 'J':
                if rt != 'J': bad('iput-wide with non-wide %s type=%s' % (ops[0], rt))
            elif ft == 'F':
                if not type_is_float(rt): bad('iput-float with non-float %s type=%s' % (ops[0], rt))
            else:
                if not type_is_int(rt): bad('iput-int with non-int %s type=%s' % (ops[0], rt))

        elif op.startswith('invoke-'):
            desc = ops[-1]
            at, _ = parse_invoke_types(desc)
            inside = ops[0][1:-1].strip() if ops and ops[0].startswith('{') else ''
            regs = []
            if inside:
                if '..' in inside and op.endswith('/range'):
                    a, b = inside.split('..')
                    r0, r1 = resolve_reg(a), resolve_reg(b)
                    regs = list(range(r0, r1 + 1))
                else:
                    for item in inside.split(','):
                        item = item.strip()
                        if item: regs.append(resolve_reg(item))
            # expand wide regs to expected list
            exp_idx = 0
            ri = 0
            is_obj_recv = op in ('invoke-virtual', 'invoke-direct', 'invoke-super', 'invoke-interface') or op.startswith('invoke-virtual/') or op.startswith('invoke-direct/') or op.startswith('invoke-super/') or op.startswith('invoke-interface/')
            # count total word width
            expected_words = []
            if is_obj_recv: expected_words.append(('recv', 'O'))
            for et in at:
                if et == 'J':
                    expected_words.append(('wide', 'J')); expected_words.append(('wide2', 'J2'))
                else:
                    expected_words.append(('val', et))
            # for non-range invoke with wide args, reg list in smali lists BOTH registers (r0, r1+1) -> yes smali {v0, v1, v2} for (J, I) lists v0,v1 (wide low+high) and v2? Actually smali lists v0 (for J, assembler adds v1 implicitly? NO: smali for wide args in non-range lists BOTH registers or just low?)
            # In smali syntax: for wide arguments, you write only the FIRST register in non-/range? Actually baksmali writes {v0, v1, v2} where v0..v1 is wide and v2 is next int -> YES smali brace list lists every physical register!
            if len(regs) != len(expected_words):
                bad('invoke arg count %d != expected words %d desc=%s' % (len(regs), len(expected_words), desc))
            else:
                for (kind, et), rr in zip(expected_words, regs):
                    if kind == 'recv':
                        if not type_is_obj(st[rr]): bad('invoke recv non-object reg %s type=%s desc=%s' % (rr, st[rr], desc))
                    elif kind == 'wide2':
                        if st[rr] != 'J2': bad('invoke wide high half invalid at reg %s type=%s' % (rr, st[rr]))
                    else:
                        if not arg_ok(et, st[rr]):
                            bad('invoke arg type mismatch: expected %s got %s (reg %s) desc=%s' % (et, st[rr], rr, desc))

        elif op in ('return', 'return-void', 'return-object', 'return-wide'):
            if op == 'return-object':
                r = get_r(0)
                if not type_is_obj(st[r]): bad('return-object non-object %s type=%s' % (ops[0], st[r]))
            elif op == 'return':
                r = get_r(0)
                if not type_is_int(st[r]) and not type_is_float(st[r]): bad('return non-value type=%s' % st[r])
            elif op == 'return-wide':
                r = get_r(0)
                if st[r] != 'J': bad('return-wide non-wide')

        elif op.startswith('new-instance'):
            r = get_r(0)
            cls = ops[-1]
            set_reg(st, r, 'O:' + cls)
        elif op in ('new-array', 'filled-new-array'):
            r = get_r(0)
            if op == 'new-array':
                orr = get_r(1)
                if not type_is_int(st[orr]): bad('new-array size non-int')
            set_reg(st, r, 'O')
        elif op in ('aget', 'aget-object', 'aget-byte', 'aget-char', 'aget-short', 'aget-boolean', 'aget-float', 'aget-wide'):
            r = get_r(0); ar = get_r(1); ir = get_r(2)
            if st[ar] is not None and not st[ar].startswith('O'): bad('aget on non-array %s' % st[ar])
            if not type_is_int(st[ir]): bad('aget index non-int')
            if op == 'aget-wide': set_reg(st, r, 'J')
            elif op == 'aget-float': set_reg(st, r, 'F')
            elif op == 'aget-object': set_reg(st, r, 'O')
            else: set_reg(st, r, 'I')
        elif op.startswith('aput'):
            ar = get_r(1); ir = get_r(2)
            if not type_is_int(st[ir]): bad('aput index non-int')
            r = get_r(0)
            if op == 'aput-object':
                if not type_is_obj(st[r]): bad('aput-object non-object')
        elif op == 'check-cast':
            r = get_r(0)
            if not type_is_obj(st[r]): bad('check-cast on non-object %s' % st[r])
            set_reg(st, r, 'O:' + ops[-1])
        elif op in ('int-to-float', 'uint-to-float') and get_r(1) is not None:
            r, s2 = get_r(0), get_r(1)
            if not type_is_int(st[s2]): bad('int-to-float on non-int %s' % st[s2])
            set_reg(st, r, 'F')
        elif op in ('float-to-int',) and get_r(1) is not None:
            r, s2 = get_r(0), get_r(1)
            if not type_is_float(st[s2]): bad('float-to-int on non-float %s' % st[s2])
            set_reg(st, r, 'I')
        elif op in ('long-to-float', 'double-to-float', 'long-to-int', 'double-to-int'):
            r, s2 = get_r(0), get_r(1)
            set_reg(st, r, 'F' if 'float' in op else 'I')
        elif op in ('int-to-long', 'int-to-double'):
            set_reg(st, get_r(0), 'J')
        elif op in ('long-to-int', 'double-to-int'):
            set_reg(st, get_r(0), 'I')
        elif op in ('float-to-long', 'float-to-double'):
            set_reg(st, get_r(0), 'J')
        elif '-float' in op and op.endswith('/2addr') or op in ('add-float/2addr', 'sub-float/2addr', 'mul-float/2addr', 'div-float/2addr'):
            pass
        elif op.endswith('/2addr') and 'lit' not in op:
            r, s2 = get_r(0), get_r(1)
            if op.startswith(('add-float', 'sub-float', 'mul-float', 'div-float')):
                if not type_is_float(st[r]) or not type_is_float(st[s2]): bad('float /2addr on non-float')
                set_reg(st, r, 'F')
            elif op.startswith(('add-long', 'sub-long', 'mul-long', 'div-long', 'and-long', 'or-long', 'xor-long')):
                set_reg(st, r, 'J')
            else:
                if not type_is_int(st[r]): bad('/2addr int on non-int %s type=%s' % (ops[0], st[r]))
                set_reg(st, r, 'I')
        elif op.split('/')[0] in ('add-int', 'sub-int', 'mul-int', 'div-int', 'rem-int', 'and-int', 'or-int', 'xor-int', 'shl-int', 'shr-int', 'ushr-int'):
            r, a1 = get_r(0), get_r(1)
            a2 = get_r(2)
            if not type_is_int(st[a1]): bad('%s on non-int types %s' % (op, st[a1]))
            if a2 is not None and not type_is_int(st[a2]): bad('%s lit2 non-int %s' % (op, st[a2]))
            set_reg(st, r, 'I')
        elif op.split('/')[0] in ('add-float', 'sub-float', 'mul-float', 'div-float', 'rem-float'):
            r, a1, a2 = get_r(0), get_r(1), get_r(2)
            if not type_is_float(st[a1]) or (a2 is not None and not type_is_float(st[a2])): bad('%s on non-float types %s,%s' % (op, st[a1], st[a2] if a2 is not None else None))
            set_reg(st, r, 'F')
        elif op in ('cmp-long', 'cmpl-double', 'cmpg-double', 'cmpl-float', 'cmpg-float'):
            set_reg(st, get_r(0), 'I')
        elif op in ('neg-int', 'not-int'):
            set_reg(st, get_r(0), 'I')
        elif op in ('neg-float',):
            set_reg(st, get_r(0), 'F')
        elif op.startswith('array-length'):
            r, ar = get_r(0), get_r(1)
            if not type_is_obj(st[ar]): bad('array-length on non-object')
            set_reg(st, r, 'I')
        elif op.startswith('cmp') and op in ('cmp-long',):
            set_reg(st, get_r(0), 'I')

        # successors
        succ = []
        if op.startswith('goto'):
            lbl = ops[0]
            if lbl in labels: succ = [labels[lbl]]
        elif op.startswith('if-') or op.startswith('if-'):
            lbl = ops[-1]
            succ = [pc + 1, labels[lbl]] if lbl in labels else [pc + 1]
        elif op in ('packed-switch', 'sparse-switch'):
            succ = [pc + 1]
            lbl = ops[1] if len(ops) > 1 else (ops[0] if ops else '')
            # find .packed-switch or .sparse-switch block in raw lines after label
            raw_join = '\n'.join(lines)
            idx = raw_join.find(lbl + '\n')
            if idx == -1: idx = raw_join.find(lbl + '\r\n')
            if idx != -1:
                seg = raw_join[idx:idx+6000]
                endp = seg.find('.end packed-switch') if op == 'packed-switch' else seg.find('.end sparse-switch')
                if endp != -1: seg = seg[:endp]
                for t_lbl in re.findall(r':\w+', seg):
                    if t_lbl in labels and labels[t_lbl] not in succ:
                        succ.append(labels[t_lbl])
        elif op in ('return', 'return-void', 'return-object', 'return-wide') or op == 'throw':
            succ = []
        else:
            succ = [pc + 1]

        # exception edges (approximate: state after partial side effects — use st snapshot)
        for h in exc_edges:
            est = list(states[pc])  # use pre-instruction state for exception edge safety
            # catch param: first reg unknown object? skip strict object for catch reg
            if h not in states:
                states[h] = est
                q.append(h)
            else:
                changed = False
                for i in range(max_reg):
                    m2 = merge_type(states[h][i], est[i])
                    if m2 != states[h][i]:
                        states[h][i] = m2
                        changed = True
                if changed and h not in q: q.append(h)

        for s2 in succ:
            if s2 < 0 or s2 > len(instrs): continue
            if s2 == len(instrs): continue
            if s2 not in states:
                states[s2] = list(st)
                q.append(s2)
            else:
                changed = False
                for i in range(max_reg):
                    # Skip catch-all parameter registers merging
                    old = states[s2][i]
                    if old == st[i]: continue
                    m2 = merge_type(old, st[i])
                    # avoid widening oscillation: once merged to generic O keep O, once I/F keep I/F unless CONFLICT
                    if m2 != old:
                        states[s2][i] = m2
                        changed = True
                if changed and s2 not in q:
                    q.append(s2)

    # dedupe errors, cap per method
    out = []
    seen = set()
    for e in errs:
        # strip state dict for dedupe key
        k = e.split(' | state')[0]
        if k not in seen:
            seen.add(k)
            out.append(e)
        if len(out) >= 25: break
    return out

if __name__ == '__main__':
    files = set()
    for b in glob.glob('patch_backup/design_mod14/*.smali'):
        t = open(b, encoding='utf-8').read()
        cm = re.search(r'^\.class[^\n]*\s(L[^;]+;)', t, re.M)
        if not cm: continue
        rel = cm.group(1)[1:-1] + '.smali'
        for root in ('apk_decoded/smali', 'apk_decoded/smali_classes2'):
            p = os.path.join(root, rel)
            if os.path.exists(p): files.add(p)
    files.update(['apk_decoded/smali/zy.smali', 'apk_decoded/smali/ut2.smali', 'apk_decoded/smali/xz0.smali',
                  'apk_decoded/smali/wm3.smali', 'apk_decoded/smali/v50.smali'])
    # also check classes3 Java-compiled methods indirectly via javac (already type-safe) - skip
    total = 0
    for f in sorted(files):
        txt = open(f, encoding='utf-8').read()
        cls_m = re.search(r'^\.class[^\n]*\s(L[^;]+;)', txt, re.M)
        clsname = cls_m.group(1) if cls_m else 'LObject;'
        for m in re.finditer(r'^\.method[^\n]*\n.*?^\.end method', txt, re.S | re.M):
            s = m.group(0)
            # only methods containing DesignTokens or modified - check ALL methods in patched files except huge untouched ones? Check methods that contain DesignTokens or we touched
            hdr = s.split('\n')[0]
            e = check_method(s, hdr, clsname)
            # filter errors inside methods NOT touched by us: quick check if method differs from original? Just report if 'DesignTokens' in s or method fully replaced list
            if e and ('DesignTokens' in s or any(k in hdr for k in ('onDraw', 'draw(', 'O4(', 'animatePress', 'drawIcon', 'effectiveTint', 'isDark', 'darkOf', 'dp(', 'dpf(', 'setColors', 'applyTabColors', 'startSpin', 'onTopBarCompose', 'drawOut'))):
                print('=== %s :: %s ===' % (f.split('smali')[-1], hdr[:90]))
                for x in e:
                    print('  ', x)
                    total += 1
    print('TOTAL potential type errors in candidate methods:', total)
