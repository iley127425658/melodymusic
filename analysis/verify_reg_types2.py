import re, glob, os, difflib
from collections import deque

def is_int(t): return t in ('I', 'C', 'Z0')
def is_float(t): return t in ('F', 'C', 'Z0')
def is_obj(t): return t is not None and (t == 'O' or t == 'Z0' or t.startswith('O:'))
def is_wide(t): return t == 'J'

def merge_type(a, b):
    if a == b: return a
    if a is None or b is None: return None
    if isinstance(a, str) and a.startswith('CONFLICT'): return a
    if isinstance(b, str) and b.startswith('CONFLICT'): return b
    if a.startswith('O:') and b.startswith('O:'):
        return a if a == b else 'O'
    if a.startswith('O:') and b == 'O': return 'O'
    if b.startswith('O:') and a == 'O': return 'O'
    if a in ('C', 'Z0') and b in ('I', 'C', 'Z0'): return 'I' if b == 'I' else ('Z0' if a == b else 'C')
    if b in ('C', 'Z0') and a == 'I': return 'I'
    if a in ('C', 'Z0') and b == 'F': return 'F'
    if b in ('C', 'Z0') and a == 'F': return 'F'
    # int non-zero + float or object + int => CONFLICT
    return 'CONFLICT'

def parse_args_desc(argstr):
    return re.findall(r'\[*L[^;]+;|\[*[BCDFIJSZ]', argstr)

def parse_invoke_types(desc):
    p = desc.index('('); e = desc.index(')', p)
    args = parse_args_desc(desc[p+1:e])
    ret = desc[e+1:]
    types = []
    for a in args:
        if a.startswith('L') or a.startswith('['): types.append('O')
        elif a[-1] in ('J', 'D'): types.append('J')
        elif a[-1] == 'F': types.append('F')
        else: types.append('I')
    if ret.startswith('V'): rtype = None
    elif ret.startswith('L') or ret.startswith('['): rtype = 'O'
    elif ret[-1] in ('J', 'D'): rtype = 'J'
    elif ret[-1] == 'F': rtype = 'F'
    else: rtype = 'I'
    return types, rtype

def check_method(s, header, clsname):
    lm = re.search(r'^\s*\.locals (\d+)\s*$', s, re.M)
    if not lm: return []
    locals_n = int(lm.group(1))
    toks = header.split()
    is_static = 'static' in toks[1:]
    args_desc = header[header.index('(')+1:header.index(')')]
    seq = ([] if is_static else ['Lthis;']) + parse_args_desc(args_desc)

    param_types = {}
    pos = locals_n
    for t in seq:
        if t.startswith('L') or t.startswith('['):
            param_types[pos] = 'O'; pos += 1
        elif t[-1] in ('J', 'D'):
            param_types[pos] = 'J'; param_types[pos+1] = 'J2'; pos += 2
        elif t[-1] == 'F': param_types[pos] = 'F'; pos += 1
        else: param_types[pos] = 'I'; pos += 1
    max_reg = max(locals_n + 60, pos + 20)

    def resolve_reg(tok):
        tok = tok.strip()
        if tok.startswith('v') and tok[1:].isdigit(): return int(tok[1:])
        if tok.startswith('p') and tok[1:].isdigit(): return locals_n + int(tok[1:])
        return None

    raw_lines = s.split('\n')[1:]
    instrs = []   # (raw_idx_in_method, opcode_text)
    labels = {}
    in_payload = False
    for i, raw in enumerate(raw_lines):
        l = raw.strip()
        if not l or l.startswith('#'): continue
        if l.startswith('.'):
            if l.startswith(('.packed-switch', '.sparse-switch', '.array-data')): in_payload = True
            if l.startswith(('.end packed-switch', '.end sparse-switch', '.end array-data')): in_payload = False
            continue
        if l.startswith(':'):
            labels[l.split()[0]] = len(instrs)
            continue
        if in_payload: continue
        if re.match(r'^-?0x[0-9a-fA-F]+\s*->\s*:', l): continue
        instrs.append((i, l))

    # precompute invoke result types for move-result
    result_for_pc = {}
    for idx, (ri, l) in enumerate(instrs):
        op = l.split(None, 1)[0]
        if op.startswith('invoke-'):
            # next instruction if move-result
            if idx + 1 < len(instrs):
                nl = instrs[idx+1][1]
                if nl.startswith('move-result'):
                    desc = l.split('},')[-1].strip() if '},' in l else l.split()[-1]
                    if '(' in desc and ')' in desc:
                        _, rt = parse_invoke_types(desc)
                        result_for_pc[idx+1] = (nl.split()[0], rt)

    handlers_at = {}
    raw_txt = '\n'.join(raw_lines)
    for m in re.finditer(r'\.catch(?:all)?\s+\{:(\w+)\s+\.\.\s+:(\w+)\}\s+:(\w+)', raw_txt):
        l1, l2, hl = ':' + m.group(1), ':' + m.group(2), ':' + m.group(3)
        if l1 in labels and l2 in labels and hl in labels:
            for idx in range(labels[l1], min(labels[l2], len(instrs))):
                handlers_at.setdefault(idx, set()).add(labels[hl])

    start_state = [None] * max_reg
    for k, v in param_types.items(): start_state[k] = v

    states = {0: start_state}
    q = deque([0])
    iter_cnt = 0
    issues = []  # (raw_idx_in_method, msg)

    def set_reg(st, r, t):
        if r is None or r < 0 or r >= max_reg: return
        # invalidate wide neighbors
        if r > 0 and st[r-1] == 'J':
            st[r-1] = None
        if r + 1 < max_reg and st[r+1] == 'J2':
            st[r+1] = None
        st[r] = t
        if t == 'J' and r + 1 < max_reg:
            # check r+1 doesn't clobber low of another wide
            st[r+1] = 'J2'

    def arg_ok(expected, actual):
        if expected == 'I': return is_int(actual)
        if expected == 'F': return is_float(actual)
        if expected == 'J': return is_wide(actual)
        if expected == 'O': return is_obj(actual)
        return True

    while q and iter_cnt < 30000:
        iter_cnt += 1
        pc = q.popleft()
        if pc >= len(instrs): continue
        st = list(states[pc])
        raw_i, l = instrs[pc]
        op = l.split(None, 1)[0]
        rest = l[len(op):].strip()

        ops = []
        if op in ('const-string', 'const-string/jumbo', 'const-class'):
            ops = [rest.split(',', 1)[0].strip(), '0x1']
        elif '{' in rest:
            b0 = rest.index('{'); b1 = rest.index('}')
            before = rest[:b0].strip().rstrip(',').strip()
            inside = rest[b0+1:b1]
            after = rest[b1+1:].strip().lstrip(',').strip()
            if before: ops.append(before)
            ops.append('{' + inside + '}')
            if after: ops.append(after)
        else:
            ops = [x.strip() for x in rest.split(',') if x.strip()]

        def get_r(i):
            return resolve_reg(ops[i]) if i < len(ops) else None

        def err(msg):
            issues.append((raw_i, msg))

        if op.startswith('move-result'):
            r = get_r(0)
            kind, rt = result_for_pc.get(pc, (op, None))
            if rt is not None:
                if kind == 'move-result-wide' or rt == 'J':
                    if kind != 'move-result-wide': pass # keep simple
                    set_reg(st, r, 'J')
                elif kind == 'move-result-object':
                    set_reg(st, r, 'O')
                elif rt == 'F':
                    set_reg(st, r, 'F')
                else:
                    # for int return, keep existing F/C? set 'I' unless reg already F from move-result semantics
                    set_reg(st, r, 'I')
        elif op in ('move', 'move/from16', 'move/16'):
            r, s2 = get_r(0), get_r(1)
            t = st[s2] if s2 is not None and 0 <= s2 < max_reg else None
            if t in (None, 'J', 'J2') or (isinstance(t, str) and t.startswith('CONFLICT')):
                err('move from invalid/non-int %s type=%s' % (ops[1], t))
            else:
                set_reg(st, r, t)
        elif op in ('move-object', 'move-object/from16', 'move-object/16'):
            r, s2 = get_r(0), get_r(1)
            t = st[s2] if s2 is not None and 0 <= s2 < max_reg else None
            if not is_obj(t):
                err('move-object from non-object %s type=%s' % (ops[1], t))
            else:
                set_reg(st, r, 'O' if t == 'O' or t.startswith('O:') else t)
        elif op in ('move-wide', 'move-wide/from16', 'move-wide/16'):
            r, s2 = get_r(0), get_r(1)
            if st[s2] != 'J': err('move-wide from non-wide %s type=%s' % (ops[1], st[s2]))
            set_reg(st, r, 'J')
        elif op == 'move-exception':
            set_reg(st, get_r(0), 'O')
        elif op.startswith('const'):
            r = get_r(0)
            val = ops[1] if len(ops) > 1 else ''
            is_zero = val in ('0x0', '0', '-0x0', '0x0L')
            if op in ('const-string', 'const-string/jumbo', 'const-class'): set_reg(st, r, 'O')
            elif op.startswith('const-wide'): set_reg(st, r, 'J')
            elif op == 'const/high16': set_reg(st, r, 'Z0' if is_zero else 'C')
            else: set_reg(st, r, 'Z0' if is_zero else 'C')
        elif op.startswith('iget') or op.startswith('sget'):
            is_static_f = op.startswith('sget')
            ft = ops[-1].split(':')[-1]
            r = get_r(0)
            if not is_static_f:
                orr = get_r(1)
                if orr is None or not is_obj(st[orr]):
                    err('iget on non-object reg %s type=%s' % (ops[1], st[orr] if orr is not None else None))
            if ft.startswith('L') or ft.startswith('['): set_reg(st, r, 'O')
            elif ft == 'J': set_reg(st, r, 'J')
            elif ft == 'F': set_reg(st, r, 'F')
            else: set_reg(st, r, 'I')
        elif op.startswith('iput') or op.startswith('sput'):
            is_static_f = op.startswith('sput')
            ft = ops[-1].split(':')[-1]
            r = get_r(0)
            rt = st[r] if r is not None and 0 <= r < max_reg else None
            if not is_static_f:
                orr = get_r(1)
                if orr is None or not is_obj(st[orr]):
                    err('iput on non-object reg %s type=%s' % (ops[1], st[orr] if orr is not None else None))
            if ft.startswith('L') or ft.startswith('['):
                if not is_obj(rt): err('iput-object with non-object %s type=%s field=%s' % (ops[0], rt, ops[-1]))
            elif ft == 'J':
                if rt != 'J': err('iput-wide with non-wide type=%s' % rt)
            elif ft == 'F':
                if not is_float(rt): err('iput-float with non-float %s type=%s field=%s' % (ops[0], rt, ops[-1]))
            else:
                if not is_int(rt): err('iput-int with non-int %s type=%s field=%s' % (ops[0], rt, ops[-1]))
        elif op.startswith('invoke-'):
            desc = ops[-1]
            at, _ = parse_invoke_types(desc)
            inside = ops[0][1:-1].strip() if ops and ops[0].startswith('{') else ''
            regs = []
            if inside:
                if '..' in inside and '/range' in op:
                    a, b = inside.split('..')
                    r0, r1 = resolve_reg(a), resolve_reg(b)
                    regs = list(range(r0, r1 + 1))
                else:
                    for item in inside.split(','):
                        item = item.strip()
                        if item: regs.append(resolve_reg(item))
            is_recv = op.split('/')[-1] != 'static' and not op.startswith('invoke-static')
            expected_words = []
            if is_recv: expected_words.append('O')
            for et in at:
                if et == 'J':
                    expected_words.extend(['J', 'J2'])
                else:
                    expected_words.append(et)
            if len(regs) != len(expected_words):
                err('invoke physical reg count %d != expected %d desc=%s' % (len(regs), len(expected_words), desc))
            else:
                for idx_w, (et, rr) in enumerate(zip(expected_words, regs)):
                    if rr is None or not (0 <= rr < max_reg):
                        err('invoke bad reg ref %s' % rr)
                        continue
                    if et == 'J2':
                        if st[rr] != 'J2': err('invoke wide high-half bad at %s type=%s desc=%s' % (rr, st[rr], desc))
                    elif not arg_ok(et, st[rr]):
                        err('invoke arg#%d expected %s got %s (reg v%d) desc=%s' % (idx_w, et, st[rr], rr, desc))
        elif op in ('return-object',):
            r = get_r(0)
            if not is_obj(st[r]): err('return-object non-object type=%s' % st[r])
        elif op == 'return':
            r = get_r(0)
            if st[r] is None or isinstance(st[r], str) and st[r].startswith('CONFLICT'):
                err('return invalid type=%s' % st[r])
        elif op == 'return-wide':
            if st[get_r(0)] != 'J': err('return-wide non-wide')
        elif op == 'new-instance':
            set_reg(st, get_r(0), 'O:' + ops[-1])
        elif op == 'new-array':
            if not is_int(st[get_r(1)]): err('new-array size non-int')
            set_reg(st, get_r(0), 'O')
        elif op in ('filled-new-array',):
            pass
        elif op == 'filled-new-array/range':
            pass
        elif op.startswith('aget'):
            r, ar, ir = get_r(0), get_r(1), get_r(2)
            if st[ar] is not None and not st[ar].startswith('O') and st[ar] != 'Z0': err('aget on non-array type=%s' % st[ar])
            if not is_int(st[ir]): err('aget index non-int type=%s' % st[ir])
            if op == 'aget-wide': set_reg(st, r, 'J')
            elif op == 'aget-float': set_reg(st, r, 'F')
            elif op == 'aget-object': set_reg(st, r, 'O')
            else: set_reg(st, r, 'I')
        elif op.startswith('aput'):
            r, ir = get_r(0), get_r(2)
            if not is_int(st[ir]): err('aput index non-int')
            if op == 'aput-object' and not is_obj(st[r]): err('aput-object non-object type=%s' % st[r])
        elif op == 'check-cast':
            r = get_r(0)
            if not is_obj(st[r]): err('check-cast on non-object %s' % st[r])
            set_reg(st, r, 'O')
        elif op in ('instance-of',):
            set_reg(st, get_r(0), 'I')
        elif op in ('int-to-float', 'uint-to-float') and get_r(1) is not None:
            if not is_int(st[get_r(1)]): err('int-to-float on non-int')
            set_reg(st, get_r(0), 'F')
        elif op == 'float-to-int' and get_r(1) is not None:
            if not is_float(st[get_r(1)]): err('float-to-int on non-float %s' % st[get_r(1)])
            set_reg(st, get_r(0), 'I')
        elif op in ('int-to-long', 'int-to-double', 'float-to-long', 'float-to-double'):
            set_reg(st, get_r(0), 'J')
        elif op in ('long-to-int', 'double-to-int'):
            set_reg(st, get_r(0), 'I')
        elif op in ('long-to-float', 'double-to-float', 'float-to-double', 'double-to-long', 'long-to-double'):
            set_reg(st, get_r(0), 'F' if 'float' in op else ('J' if op.endswith('long') or op.endswith('double') else 'I'))
        elif op in ('cmp-long', 'cmpl-double', 'cmpg-double', 'cmpl-float', 'cmpg-float'):
            set_reg(st, get_r(0), 'I')
        elif op in ('neg-int', 'not-int'):
            set_reg(st, get_r(0), 'I')
        elif op == 'neg-float':
            set_reg(st, get_r(0), 'F')
        elif op in ('neg-long',):
            set_reg(st, get_r(0), 'J')
        elif op.endswith('/2addr') and 'lit' not in op:
            r, s2 = get_r(0), get_r(1)
            if op.startswith(('add-float', 'sub-float', 'mul-float', 'div-float')):
                set_reg(st, r, 'F')
            elif op.startswith(('add-long', 'sub-long', 'mul-long', 'div-long', 'and-long', 'or-long', 'xor-long')):
                set_reg(st, r, 'J')
            else:
                set_reg(st, r, 'I')
        elif op.split('/')[0] in ('add-int', 'sub-int', 'mul-int', 'div-int', 'rem-int', 'and-int', 'or-int', 'xor-int', 'shl-int', 'shr-int', 'ushr-int'):
            set_reg(st, get_r(0), 'I')
        elif op.split('/')[0] in ('add-float', 'sub-float', 'mul-float', 'div-float', 'rem-float'):
            set_reg(st, get_r(0), 'F')
        elif op == 'array-length':
            set_reg(st, get_r(0), 'I')

        succ = []
        if op.startswith('goto'):
            if ops and ops[0] in labels: succ = [labels[ops[0]]]
        elif op.startswith('if-'):
            lbl = ops[-1] if ops else ''
            succ = [pc + 1, labels[lbl]] if lbl in labels else [pc + 1]
        elif op in ('packed-switch', 'sparse-switch'):
            succ = [pc + 1]
            lbl = ops[-1] if ops else ''
            raw_join = '\n'.join(raw_lines)
            # find label line exactly
            m2 = re.search(r'^\s*' + re.escape(lbl) + r'\s*\r?\n(.*?)\.end (?:packed-switch|sparse-switch)', raw_join, re.S | re.M)
            if m2:
                for t_lbl in re.findall(r':\w+', m2.group(1)):
                    if t_lbl in labels and labels[t_lbl] not in succ:
                        succ.append(labels[t_lbl])
        elif op in ('return', 'return-void', 'return-object', 'return-wide', 'throw'):
            succ = []
        else:
            succ = [pc + 1]

        # exception edges use clean base state (like ART for non-merged locals)
        for h in handlers_at.get(pc, ()):
            est = list(start_state)
            for hr in range(max_reg):
                est[hr] = None if hr not in param_types else est[hr]
            # ART actually keeps types of regs at throw point; use intersection-ish merge by merging st with est? Use st copy without float on catch target's move-exception overwrite
            est = list(st)
            if h not in states:
                states[h] = list(est); q.append(h)
            else:
                changed = False
                for i in range(max_reg):
                    m2 = merge_type(states[h][i], est[i])
                    if m2 != states[h][i] and states[h][i] != m2:
                        if m2 == 'CONFLICT' or m2 is not None:
                            states[h][i] = m2; changed = True
                if changed and h not in q: q.append(h)

        for s2 in succ:
            if s2 < 0 or s2 >= len(instrs): continue
            if s2 not in states:
                states[s2] = list(st)
                q.append(s2)
            else:
                changed = False
                for i in range(max_reg):
                    old = states[s2][i]
                    cur = st[i]
                    if old == cur: continue
                    m2 = merge_type(old, cur)
                    if m2 != old:
                        # if old was already CONFLICT keep
                        if isinstance(old, str) and old.startswith('CONFLICT'): continue
                        states[s2][i] = m2
                        changed = True
                if changed and s2 not in q: q.append(s2)

    return issues

if __name__ == '__main__':
    # Map live file -> original backup
    bak_map = {}
    for b in sorted(glob.glob('patch_backup/design_mod14/*.smali')):
        txt = open(b, encoding='utf-8').read()
        cm = re.search(r'^\.class[^\n]*\s(L[^;]+;)', txt, re.M)
        if not cm: continue
        rel = cm.group(1)[1:-1] + '.smali'
        for root in ('apk_decoded/smali', 'apk_decoded/smali_classes2'):
            p = os.path.join(root, rel)
            if os.path.exists(p) and p not in bak_map:
                bak_map[p] = b
    for extra in ('apk_decoded/smali/zy.smali', 'apk_decoded/smali/ut2.smali', 'apk_decoded/smali/xz0.smali',
                  'apk_decoded/smali/wm3.smali', 'apk_decoded/smali/v50.smali'):
        cls = 'L' + extra.split('smali/')[1][:-6] + ';'
        for x in sorted(glob.glob('patch_backup/design_mod14/*.smali')):
            if cls in open(x, encoding='utf-8').read()[:300]:
                bak_map.setdefault(extra, x)

    def split_methods(lines):
        out = []
        cur = None; buf = []
        for l in lines:
            if l.startswith('.method'):
                cur = l.strip(); buf = [l]
            elif l.startswith('.end method'):
                buf.append(l); out.append((cur, buf)); cur = None
            elif cur is not None:
                buf.append(l)
        return out

    for live, bak in sorted(bak_map.items()):
        a_lines = open(bak, encoding='utf-8').read().split('\n')
        b_lines = open(live, encoding='utf-8').read().split('\n')
        ma = {}
        for hdr, mlines in split_methods(a_lines):
            ma.setdefault(hdr, mlines)
        for hdr, mlines in split_methods(b_lines):
            orig = ma.get(hdr)
            if orig == mlines: continue
            s = '\n'.join(mlines)
            # compute added raw indices in method lines (1-based relative to method start? check_method uses raw_lines = s.split('\n')[1:], returns index i in raw_lines)
            mtext = '\n'.join(mlines)
            if orig is not None:
                otext = '\n'.join(orig)
                sm = difflib.SequenceMatcher(None, otext.split('\n'), mtext.split('\n'), autojunk=False)
                added_full_idx = set()
                for tag, i1, i2, j1, j2 in sm.get_opcodes():
                    if tag in ('insert', 'replace'):
                        for k in range(j1, j2): added_full_idx.add(k)
                # raw_i in check_method corresponds to mlines index (raw_i + 1)
                added_raw_idx = {k - 1 for k in added_full_idx}
            else:
                added_raw_idx = None  # whole new method -> report all

            cls_m = re.search(r'^\.class[^\n]*\s(L[^;]+;)', '\n'.join(b_lines[:20]), re.M)
            clsname = cls_m.group(1) if cls_m else 'LObject;'
            issues = check_method(mtext, hdr, clsname)
            mine = [(ri, msg) for ri, msg in issues if added_raw_idx is None or ri in added_raw_idx or (ri - 1) in added_raw_idx]
            if mine:
                print('=== %s :: %s (method changed) ===' % (live.split('/')[-1], hdr[:100]))
                seen = set()
                for ri, msg in mine:
                    key = (ri, msg[:60])
                    if key in seen: continue
                    seen.add(key)
                    line_txt = mlines[ri + 1].strip() if 0 <= ri + 1 < len(mlines) else ''
                    print('  [line %d] %s   -->   %s' % (ri + 2, line_txt, msg))
