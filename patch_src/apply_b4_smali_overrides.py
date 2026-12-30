# -*- coding: utf-8 -*-
"""b4 批纯 smali 层补丁记录（非 Java 编译产出部分）：
1) ReportData.smali：原 compute(Context,int) 改名 computeLegacy，新增同名 compute 分流到
   ListenStatEngine.compute（新 40% 口径采集库与旧记录按 cutoff_ts 无缝合并），失败返回 null 时回退 computeLegacy。
2) smali/i66.smali（设置-搜索闪退修复）：删除 i66.d 中对 SearchLock.hideRow 的调用块（该块把
   invoke 结果写入后续作为 int 使用的寄存器导致 ART 类型校验失败），替换为 const/4 v0, 0x0 + goto :cond_c。
在完整 DEC 反编译树上运行一次即可，幂等保护已内置。
"""
import io, os, sys

def apply(dec_root):
    dec_root = os.path.abspath(dec_root)
    # 1. i66 SearchLock hideRow fix
    i66p = os.path.join(dec_root, "smali", "i66.smali")
    if os.path.exists(i66p):
        t = io.open(i66p, encoding="utf-8").read()
        if "SearchLock;->hideRow" in t:
            print("[WARN] i66.smali still references SearchLock->hideRow; run exact block fix per b4_work/fix_i66.py")
    # 2. ReportData compute wrapper
    rdp = os.path.join(dec_root, "smali_classes2", "aurabuyfix", "ReportData.smali")
    t = io.open(rdp, encoding="utf-8").read()
    if "computeLegacy" in t:
        print("[OK] ReportData.smali already patched (idempotent skip)")
        return
    old = ".method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;"
    new = """.method public static compute(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;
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

.method public static computeLegacy(Landroid/content/Context;I)Laurabuyfix/ReportData$Stats;"""
    assert t.count(old) == 1
    io.open(rdp, "w", encoding="utf-8", newline="\n").write(t.replace(old, new, 1))
    print("[OK] ReportData.smali patched")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("usage: python apply_b4_smali_overrides.py <dec_dir>")
    apply(sys.argv[1])
