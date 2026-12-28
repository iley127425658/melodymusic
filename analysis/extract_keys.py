import os, re, json, collections
BASE = r'D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41/jadx_out/sources'
# rm2.e0("key", "中文")  -> also other classes call e0
pat = re.compile(r'e0\("([a-zA-Z0-9_]+)",\s*"((?:[^"\\]|\\.)*)"\)')
kv = {}
file_keys = collections.defaultdict(list)
for pkg in ['defpackage', 'btm', 'aurabuyfix', 'aurasmfix', 'com']:
    for r, _, fs in os.walk(os.path.join(BASE, pkg)):
        for f in fs:
            if not f.endswith('.java'): continue
            p = os.path.join(r, f)
            txt = open(p, encoding='utf-8', errors='ignore').read()
            for m in pat.finditer(txt):
                k, v = m.group(1), m.group(2)
                kv.setdefault(k, v)
                if k not in file_keys[f] and not (f in [x[0] for x in []]):
                    file_keys[f].append(k)
json.dump(kv, open(r'D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41/analysis/key_zh.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('total keys:', len(kv))
prefixes = collections.Counter(k.split('_')[0] for k in kv)
print(prefixes.most_common(60))
