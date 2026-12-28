# AliveSmusic / MelodyMusic（QQ 音乐魔改版）mod23_20 开发者 / AI 交接文档

> **编写时间**：2026-12-28 17:45（对应真机已安装版本 **`mod23_20`**，`lastUpdateTime=2026-12-28 17:38:51`）
> **适用对象**：接手修改本应用的其他开发人员或大模型 AI。目标：**读懂全局、避开已知死坑、独立编译签名并覆盖安装**。
> **配套源码包**：同目录 **`handover_mod23_20_sources.zip`**（含全部 Java 源码与桩、全部补丁脚本、`verify_build.py`、`DexMethodCheck` 源码与 Java8 字节码、签名 keystore 与签名源码、68 个改动 smali 的统一 diff、20 个保护文件便携基线副本、开发流水日志）。

---

## 0. 一页速览（动手前务必先读完这 35 行）

- **包名 / 版本**：`com.tencent.qqmusic`，`versionName=V3.9.6-qq`，`versionCode=3000206`，`minSdk=33`，`targetSdk=37`（上游 AliveSmusic V3.9.6，基于 QQ 音乐二次开发，含 TFLite / MSS 人声消除跟唱等模块）。
- **可见品牌名规则（用户明确要求，勿搞混）**：
  - 原来显示 **`AliveSmusic`** 的用户可见品牌文案 → 改为 **`MelodyMusic`**（首页大标题、关于页标题、适配版本、海报标题、部分提示语等）。
  - 原来显示 **`QQ音乐`** 的地方（桌面图标名 `<application android:label="QQ音乐">` 等）**保持 `QQ音乐` 不动**。
  - **内部标识/键名**（设置备份 JSON 的 `app` 字段、备份文件名前缀、Lyricon provider 名、map 查询 key、缓存 key、音乐文件夹路径等）**绝不能改**，否则备份恢复或内部查询会坏（详见第 5 节精确清单）。
- **工作根目录**：`D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41`（下文所有相对路径均以此为根）。
- **修改方式**：双轨制——
  1. **Smali 直改**：`apk_decoded/smali/`（编进 `classes.dex`）和 `apk_decoded/smali_classes2/`（编进 `classes2.dex`）。
  2. **Java 补丁**：`patch_src/src/aurabuyfix/` 下 **26 个 `.java`** 源码，经 `javac` + `D8` 编成一个 `classes.dex`，由打包脚本作为 **`classes3.dex`** 注入 APK。
- **固定构建命令**（在根目录用 Python 执行）：
  ```python
  import sys; sys.path.insert(0, 'analysis')
  import apply_diag_hooks, build_mod
  apply_diag_hooks.compile_java()          # 只做 javac + D8 生成 patch_build/dex/classes.dex（安全）
  build_mod.main('mod23_21.apk')           # apktool b apk_decoded -> 注入 classes3.dex -> SignApk 签名
  ```
  产物在 `build_mod/mod23_21.apk`，复制到根目录 `mod23_21.apk` 后用 `adb -s 3B162800GX700000 install -r mod23_21.apk` 覆盖安装（**仅允许 install -r 和只读 shell**）。
- **一键构建后校验**：`python analysis/verify_build.py mod23_21.apk`（检查三 dex 结构、证书 SHA1、`classes3` 无 `CRef` 定义、20 个保护文件与 mod13 基线逐字节一致）。**四项全过才安装**。
- **签名**：keystore `tools/AliveSmusic_debug.keystore`（**PKCS12**），alias `androiddebugkey`，storepass/keypass 均 `android`。证书 SHA1 必须 **`CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D`**（SHA256 `D9:53:00:4A:AA:E9:25:B2:F3:11:7F:A6:82:3C:2F:06:07:A9:2A:46:B4:A9:B8:BB:65:DC:3E:E4:62:6B:3B:36`）。`SignApk` 开启 V1/V2/V3、`minSdk=33`，实测验证输出 `VERIFIED=true v1=false v2=false v3=true` 属正常。
- **七条绝对不能踩的红线**：
  1. **严禁直接运行 `python analysis/apply_diag_hooks.py` 或调用 `apply_diag_smali()`**。它的 `__main__` 会往 `v50/xw0/b55/tk3` 注入 `Laurabuyfix/PLDiag;` 调用，而 **`PLDiag` 类在当前 APK 和 `patch_src` 中都已不存在**，注入后必 `NoClassDefFoundError` 崩溃。**只准 `import apply_diag_hooks; apply_diag_hooks.compile_java()`。**
  2. **20 个保护 smali 文件严禁改动**（精确清单见第 4 节，含 `zy.smali`、`qqbuy.smali`、`ReportUi*.smali`、`NativeGlassView`、`LiquidGlassTabs` 等）。注意 `smali/qqbuy.smali` 受保护，而目录 `smali/btm/m/auraplayer/qqbuy/ReportActivity.smali` **不受保护且已经改过**。
  3. **`CRef` 绝不能出现在 `classes3.dex` 的 `class_defs` 里**（真实实现只在 `classes2.dex`）；新写的 Java 类放进 `patch_src` 时类名不得与 `smali_classes2/aurabuyfix/` 下 437 个已有类同名。
  4. **严禁触控模拟、`am start`、`uiautomator`、截屏注入点击**。允许的 ADB 只有 `adb -s 3B162800GX700000 install -r ...` 和只读 shell（`logcat -d`、`dumpsys`、`cat` 外部诊断文件）。在 Git Bash 里给 `adb shell` 传 `/sdcard/...` 绝对路径必须加 **`MSYS_NO_PATHCONV=1`**，否则路径被 MSYS 改写成 Windows 盘符路径。
  5. **不要把关键断言和 `build_mod` / 安装拆成多个互不相干、失败后还继续跑的步骤**：把“改文件 → 断言 → 编译打包 → 校验”放进**同一个顺序 Python 流程**，assert 失败立即中止，防止把未改进去或半残的包发给用户。
  6. **smali 写字符串替换注意 `\uXXXX` 转义**：本项目 apktool 2.9.3 输出里中文全部写作 `\uXXXX`（如 `"MelodyMusic \u60ac\u6d6e..."`）。用含中文原文做 `str.replace` 会**静默不匹配**！替换时只动 ASCII 子串或用 `text.encode('unicode_escape')` 转义后匹配，**并用 dexlib2 工具 `DexMethodCheck` 直接检查最终 APK 里的方法指令**，不要只看 `.smali` 文件。
  7. **本项目 apktool smali 语法细节**：非调用指令**没有花括号**（如 `iget-boolean v1, p0, Loh;->j:Z`、`invoke-virtual` 除外，只有 `invoke-*` 写 `{v0, v1}` 或 `/range {v0 .. v5}`）；寄存器编号是**十进制**（`v16` 是 16 号不是十六进制 22）；普通 `invoke-*` 参数寄存器必须在 `v0..v15` 内（高寄存器用 `move-object/from16` 转到低寄存器，或 `invoke-xxx/range {vX .. vY}`）。

---

## 1. 版本演进与 mod23_16 → mod23_20 增量

`mod23_15` 之前的实现（可视化、歌词样式、进度条、专辑页、设计令牌等）在第 7、8 节完整保留。这里列出从交接版 `mod23_15` 之后到当前 `mod23_20` 的全部变化：

| 版本 | 安装时间（约） | 改动内容 | 对应脚本 / 源码 |
|---|---|---|---|
| `mod23_15` | 16:36:38 | 可视化圆角柱高 alpha 渐变（底 `colA` 掺黑 16%→尖 `colB` 掺白 10%）、28 根柱；重做 `drawFlowCurve` 丝绸流光带；产出 `HANDOVER_mod23_15.md` | `AuraViz.java` |
| `mod23_16` | 16:59:41 | **修复听歌统计页修改不生效**（根因：用户走 `ReportNav` 路由或“我的”内嵌页，`ReportUi.active` 未被赋值，旧逻辑直接 return）。新增三处非保护 smali 钩子调 `ReportPatch.registerController`；重写 `ReportPatch.java`（WeakReference 列表 + 常驻 OnPreDraw + footer/去 Other 归一/20dp tab 模糊）；**新增 `ReportPoster.java` 海报导出**（初版为文字按钮在 tabs 下） | `apply_mod23_16.py`；`ReportPatch.java`、`ReportPoster.java` |
| `mod23_17` | 17:09:44 | 海报按钮改为**右上角刷新按钮左侧的圆形毛玻璃分享图标**（`NativeGlassView` + 自绘 `ShareIconView` 覆盖层，tag `0x5A5A31C3`）。开始改品牌名（误改了 Manifest label 为 MelodyMusic，在 18 中纠正）。GitHub 显示与跳转改为 `iley127425658` | `apply_mod23_17.py`；`ReportPatch.ensureExportButton` |
| `mod23_18` | 17:15:54 | **纠正品牌规则**：恢复 `AndroidManifest.xml` `<application android:label="QQ音乐">`；关于页 `qm2/v13/xo`、版本串 `hk6`、通知标题 `PlaybackService`、多个 UI 完整句子中的 `AliveSmusic`→`MelodyMusic`；保留所有内部标识 | `apply_mod23_18.py` |
| `mod23_19` | 17:28:39 | 新增 **`SeamlessPlus.java`** 扩展“一镜展开”路由范围并修改压暗曲线/弹簧阻尼；首页标题误改了 `n74.M`（拍立得卡片兜底字），所以首页大标题没生效 | `apply_mod23_19.py`；`SeamlessPlus.java` |
| **`mod23_20`（当前）** | **17:38:51** | 在真正的首页大标题组件 **`n74.a`** 内读取 `ml5.a` 后无条件 `const-string v1, "MelodyMusic"`（已用 dexlib2 在成品 APK 的 `n74.a` 中确认 `CONST_STRING "MelodyMusic"`，真机已安装） | `analysis/apply_mod23_20.py`；`n74.smali` 第 44146 行后 |

**当前 `mod23_20.apk` 指纹**（根目录与 `build_mod/` 各一份）：
- 大小：`35,839,202` 字节（34.18 MiB）
- SHA256：`1d16ff661baf481f36ca8a428f147b1f5070cbdc3a8d2c47007280b50cb6079a`
- 包内 dex：`['classes.dex', 'classes2.dex', 'classes3.dex']`（`classes3.dex` 为 188,532 字节、100 个 class_defs、无 `CRef`）
- 签名：v3 通过，SHA1 与手机已装应用完全一致（`install -r` 覆盖成功）。

---

## 2. 目录与文件地图

| 路径 | 作用 | 关键备注 |
|---|---|---|
| `apk_decoded/` | **当前构建用的反编译工作树**（apktool 2.9.3） | `build_mod` 直接 `apktool b apk_decoded`；改 smali/Manifest/res 就是改这里 |
| `apk_decoded/smali/` | 主 dex（`classes.dex`）源码，原版混淆 QQ 音乐类 + 手工 smali 钩子 | 所有原生钩子（`qh5`、`sw`、`vx`、`n74`、`j14`、`ht`、`hv4`、`ia6`、`x56` 等）在这里 |
| `apk_decoded/smali_classes2/aurabuyfix/` | `classes2.dex` 内的早期补丁 smali，**共 437 个 `.smali`** | 有 `CRef.smali`、`AudioViz.smali`、`ReportUi.smali`、`NativeGlassView.smali` 等，**无 Java 源码**，改它们直接改 smali；新 Java 类不得与这里重名 |
| `patch_src/src/aurabuyfix/` | **Java 补丁源码（26 个 `.java`）** | 编译进 `classes3.dex`（约 100 个 class_defs，含内部类） |
| `patch_src/stubs/aurabuyfix/` | `CRef.java`、`HomeRecSkeleton.java` **编译期桩** | 只给 javac `-cp` 用，不进 D8 输入，运行时由 `classes2.dex` 的真 `CRef` 提供 |
| `patch_build/` | `compile_java()` 产物（`stub_classes/`、`classes/`、`dex/classes.dex`） | 每次 `compile_java()` 会先清空这三个子目录再重建 |
| `analysis/build_mod.py` | 打包签名脚本：入口 `main(out_name)` | `apktool b` → zipfile 替换 `classes3.dex` → `SignApk` 签名到 `build_mod/<out_name>` |
| `analysis/apply_diag_hooks.py` | 含 `compile_java()` 与危险的 `apply_diag_smali()` | **只用 `compile_java()`**，严禁运行脚本主函数 |
| `analysis/apply_mod23_*.py` | 各轮幂等 smali/Manifest 补丁脚本 | 最新 `apply_mod23_20.py`；`apply_mod23_16.verify_protected()` 被多个脚本复用 |
| `analysis/verify_build.py` | **一键四项构建校验脚本**（纯 Python） | 用法：`python analysis/verify_build.py mod23_20.apk` |
| `tools/dexcheck/DexMethodCheck.java` | **方法级 dexlib2 反汇编校验工具**（列出指定类的指定方法内所有字符串常量、字段与方法调用） | 已用 JDK8 编译到 `tools/dexcheck_classes/`，`java`（Java8）可直接运行；见 3.3 |
| `tools/` | `apktool.jar`(2.9.3)、`r8-java8.jar`、`apksig.jar`、`AliveSmusic_debug.keystore`、`signcli/`（`SignApk.java`/`CertCheck.java` 等） | `tools/jadx/` 有 jadx 1.4.7；注意 `tools/signcli/` 里原有 `.class` 部分由 Java17 编译，在 Java8 下跑会报 `UnsupportedClassVersionError`（见 3.1 解决方法） |
| `build_mod/` | 历史各版本 APK（含 `AliveSmusic_V3.9.6-mod23_7.apk`、`mod23_15..20.apk`） | 对比历史实现时可反编译参考（例如 mod23_7 的可视化锚点） |
| `patch_backup/` | 历次改动前备份：`mod23_16_before`、`mod23_17_before`、`mod23_18_before`、`mod23_19_before`、`mod23_20_before` 等 | 回滚单文件先来这里找 `.orig` 或同名 `.smali` |
| `analysis_tmp/mod13_dec/` | **干净基线**：`mod13.apk` 完整反编译 | `verify_protected()` 的比对基准（CRLF 归一后逐字节相等） |
| `.workbuddy/memory/2026-12-27.md`、`2026-12-28.md` | 逐轮排障流水日志（约 67KB） | 想查某个钩子为什么放这个位置，先 grep 日志（zip 内已附副本） |

**外部工具链路径（已硬编码在 `apply_diag_hooks.py` / `build_mod.py`）**：
- Java 8 JDK：`C:\Program Files\Java\jdk1.8.0_321\bin`（`javac.exe`、`keytool.exe` 建议用**全路径**，因为本机 PATH 里没有 `javac`）。
- 系统 `java`（PATH 中直接敲的 `java` / `python` 里的 `'java'`）：**实测是 Java 8（class version 52）**。所以运行 `apktool.jar`、`SignApk` 没问题，但**运行任何 `.class` 都必须是 Java 8（或更低）字节码**；本 zip 附带的 `SignApk.class`、`CertCheck.class`、`DexMethodCheck.class` 均已用 JDK8 重新编译为 v52，可直接在默认 `java` 下运行。
- Android SDK `android.jar`：`D:/iyaee/Documents/harness/tools/android-sdk/platforms/android-35/android.jar`。

---

## 3. DEX 架构、`CRef` 桥接、签名与构建校验 SOP

### 3.1 三 DEX 架构与 `CRef` 跨 dex 细节

```
classes.dex   <- apktool 编译 apk_decoded/smali/（原版主代码 + 手工 smali 钩子）
classes2.dex  <- apktool 编译 apk_decoded/smali_classes2/（437 个 aurabuyfix 早期 smali + 原包 classes2 内容）
classes3.dex  <- build_mod.py 在 zip 阶段注入 patch_build/dex/classes.dex（26 个 Java 类的 D8 产物）
```

- `CRef` 真身在 `classes2.dex`（`apk_decoded/smali_classes2/aurabuyfix/CRef.smali`）。它的 public/package 方法**大多不带 `public` 修饰符（包级私有 `static`）**，例如 `group`、`androidView`、`remember`、`mutableState`、`stGet`、`stSet`、`f0/f1/f2`、`fillMaxW`、`fillMaxS`、`hf4`、`cls`、`unit`，以及桩里没声明的 `clickMod`、`f2`、`j21`、`meth`、`flexInvoke`、`local`、`invokeLc2`、`findMethod` 等。
- `patch_src` 所有 Java 文件都声明 `package aurabuyfix;`，因此运行时同包可访问这些包级私有静态方法（同一 ClassLoader 下跨 dex 同包有效）。`patch_src/stubs/aurabuyfix/CRef.java` 只是给 `javac` 看的**子集 public 声明**：
  - 桩已声明：`remember(Object, Factory)`、`unit()`、`group(Object,int,Body)`、`f1(Cb1)`、`fillMaxW(float)`、`fillMaxS(float)`、`hf4()`、`mutableState(Object)`、`stGet(Object)`、`stSet(Object,Object)`、`cls(String)`、`androidView(Object,Object,Object,Object,int)`；内部接口 `Body.run()`、`Cb1.run(Object)`、`Factory.create()`。
  - **如果你的新 Java 代码要用 `CRef` 真身里的 `f0/f2/clickMod/j21/meth` 等桩里没有的方法**：需要先在 stub `CRef.java` 里补上同签名声明（编译期声明不影响打包，因为 stub 不进 `classes3.dex`），或者在 Java 里用 `Class.forName("aurabuyfix.CRef").getDeclaredMethod(...)` 反射调用。
- `compile_java()` 编译 stub 到 `patch_build/stub_classes`，仅 `-cp stub_dir` 传给 javac；D8 只扫描 `patch_build/classes` 下的 `.class`，所以 stub 永远不会进 `classes3.dex`。
- `SignApk` / `CertCheck` 类版本坑：本机 `tools/signcli/` 里原有的 `.class` 由 Java 17 编译（version 61），而 PATH 的 `java` 是 Java 8，直接 `java -cp ... CertCheck` 会报 `UnsupportedClassVersionError`。
  - **解决办法**：用 JDK8 `javac.exe -source 1.8 -target 1.8 -cp tools/apksig.jar` 重编译 `tools/signcli/SignApk.java` 和 `CertCheck.java` 到任意临时目录（zip 的 `signing/classes_java8/` 已提供编译好的 v52 版本）。`build_mod.py` 调用 `SignApk` 时用的现有 `tools/signcli/SignApk.class` 是 Java 8 兼容的，构建流程本身一直正常。

### 3.2 标准构建 + 校验 + 安装一条龙

建议在根目录保存或内联执行下面这个模板（**改 Java 或 smali 都走这一条顺序流程，任一步失败立即停止**）：

```python
import os, sys, shutil, subprocess
sys.path.insert(0, 'analysis')
import apply_mod23_16 as m16
import apply_diag_hooks, build_mod

# 0) 先备份要改的 smali 到 patch_backup/<版本>_before/（略），然后改文件、做 assert
m16.verify_protected()                      # 改完后先查 20 个保护文件（CRLF 归一）

# 1) 编译 Java + 打包签名（即使只改 smali 也跑一次 compile_java 保证 classes3 最新）
apply_diag_hooks.compile_java()
build_mod.main('mod23_21.apk')
shutil.copy2('build_mod/mod23_21.apk', 'mod23_21.apk')

# 2) 一键四项校验（不过会抛 AssertionError / CalledProcessError，绝不进入安装）
subprocess.run([sys.executable, 'analysis/verify_build.py', 'mod23_21.apk'], check=True)

# 3) 安装（唯一允许的写设备命令）
subprocess.run(['adb', '-s', '3B162800GX700000', 'install', '-r', 'mod23_21.apk'], check=True)
```

`compile_java()` 内部：
1. `javac -source 1.8 -target 1.8 -bootclasspath android.jar` 编译 `patch_src/stubs/aurabuyfix/{CRef,HomeRecSkeleton}.java` 到 `stub_classes`。
2. `javac -encoding utf-8 -source 1.8 -target 1.8 -bootclasspath android.jar -cp stub_classes` 编译 `patch_src/src/aurabuyfix/*.java` 到 `classes`。
3. Java8 `java -cp tools/r8-java8.jar com.android.tools.r8.D8 --min-api 33 --lib android.jar --output patch_build/dex <所有 classes 下的 class 相对路径>` 生成 `patch_build/dex/classes.dex`。输出 `D8 rc= 0` 与 `dex size: ...` 即成功。

`build_mod.main(name)` 内部：
1. `java -jar tools/apktool.jar b -o build_mod/unsigned_apktool.apk apk_decoded`（注意 apktool 有增量缓存——**不要手动去删 `build/apk` 或改 `n74.smali` 后又写回成完全相同的字节**，正常情况下改动字节必然触发 smaling）。
2. 用 `zipfile` 原样复制所有 zip 条目（保留压缩方式/元数据），跳过 `classes3.dex`，写入 `patch_build/dex/classes.dex` 为新的 `classes3.dex`（`ZIP_DEFLATED`）到 `unsigned_merged.apk`。
3. `java -cp tools/apksig.jar;tools/signcli SignApk tools/AliveSmusic_debug.keystore android androiddebugkey android unsigned_merged.apk build_mod/<name>`。控制台打印 `VERIFIED=true v1=false v2=false v3=true`。

覆盖安装与确认：
- `adb -s 3B162800GX700000 install -r mod23_21.apk` 输出 `Success` 即证明签名与手机原包匹配且安装成功（Android 会拒绝签名不一致的覆盖安装）。
- 覆盖安装会杀死 App 进程，用户手动重开即可（**不要 `am start`**）。可用只读命令确认安装时间：
  `MSYS_NO_PATHCONV=1 adb -s 3B162800GX700000 shell dumpsys package com.tencent.qqmusic | grep lastUpdateTime`

### 3.3 方法级 dex 校验工具 `DexMethodCheck`（强烈推荐给 AI 用）

自己用 Python 手写 DEX `class_data` / `code_item` 偏移解析极易出错（本项目的交接过程中就踩过 `method_id_item` 字段顺序、寄存器偏移等坑，导致误以为补丁没进 APK）。`tools/dexcheck/DexMethodCheck.java` 基于 `apktool.jar` 内置的 dexlib2，直接读 APK 里的指定方法并列出所有 `const-string`、字段访问和方法调用（带指令序号）：

```bash
# 语法：DexMethodCheck <apk路径> <L类描述符;> <方法名> [第一个参数类型描述符]
# 注意 bash 里分号要转义或加引号！
java -cp "tools/apktool.jar;tools/dexcheck_classes" DexMethodCheck mod23_20.apk "Ln74;" a "Lml5;"
```

实测输出（节录）：
```
== classes.dex Ln74;->a[Lml5;, Lyd2;, I] ==
  00005 IGET_OBJECT Lml5;->a:Ljava/lang/String;
  00006 CONST_STRING "MelodyMusic"
  ...
  00143 INVOKE_STATIC_RANGE Lan2;->f[Ljava/lang/String;, Lkf4;, ...]V
```
这条输出直接证明：标题 `v1` 在读取 `ml5.a` 后紧接着被赋成 `"MelodyMusic"`，随后一路传给 `Lan2.f`（Compose `Text`）。

---

## 4. 20 个保护文件精确清单与校验原理

`analysis/apply_mod23_16.py` 中 `PROTECTED` 常量固化了精确的 **20 个文件**（不是 20 个前缀！例如 `ReportUi` 家族只列了 `ReportUi.smali` 与 `ReportUi$Controller.smali` 两个，但为了安全请**默认所有 `ReportUi*` 都别动**）：

```
smali/qqbuy.smali
smali/ut2.smali
smali/wm3.smali
smali/zy.smali
smali_classes2/aurabuyfix/AuraUiKit$ShimmerView.smali
smali_classes2/aurabuyfix/AuraUiKit.smali
smali_classes2/aurabuyfix/BackArrowView.smali
smali_classes2/aurabuyfix/BuyGlassNativeHeader$HeaderCtl.smali
smali_classes2/aurabuyfix/BuyOverlay.smali
smali_classes2/aurabuyfix/FavLibView$Adapter.smali
smali_classes2/aurabuyfix/FavLibView$SquircleDrawable.smali
smali_classes2/aurabuyfix/FavLibView.smali
smali_classes2/aurabuyfix/LikePlView$Adapter.smali
smali_classes2/aurabuyfix/LikePlView$SquircleDrawable.smali
smali_classes2/aurabuyfix/LikePlView.smali
smali_classes2/aurabuyfix/LiquidGlassTabs.smali
smali_classes2/aurabuyfix/NativeGlassView.smali
smali_classes2/aurabuyfix/ReportUi$Controller.smali
smali_classes2/aurabuyfix/ReportUi.smali
smali_classes2/aurabuyfix/TopBlur.smali
```

- 校验方式：与 `analysis_tmp/mod13_dec/<同名相对路径>` 比对，比对前双方都把 `\r\n` 归一成 `\n`。调 `apply_mod23_16.verify_protected()` 或直接跑 `analysis/verify_build.py`。
- **便携基线**：zip 源码包内有 `baseline_protected/` 目录，存放这 20 个文件在 `mod13` 基线的原始内容。如果把项目移到别的机器、原工作目录里的 `analysis_tmp/mod13_dec` 不在，可用它们恢复校验基准或还原。
- 如果某需求看起来“必须改受保护文件”（例如 `NativeGlassView` 的圆角、`ReportUi` 的饼图、`zy` 里的配置项）：
  1. 首选在**非保护 Java 类**里通过**反射**读改字段/调方法（`ReportPatch` 改 `blurDp`、`backdropSource`、`setGenres` 就是范例），或在 View 树上叠加/改 LayoutParams/OnPreDraw 拦截。
  2. 在非保护的调用方 smali 上挂钩（`ReportRoutePage$ReportBox`、`ReportInline$HostFrame`、`ReportActivity` 都是非保护的，只有 `ReportUi*` 受保护）。

---

## 5. 品牌命名与 GitHub 地址：改了哪里、没改哪里、为什么

### 5.1 命名三分类原则（用户原话要点：“只是将显性的 AliveSmusic 改为 MelodyMusic，原来显示 QQ音乐 的地方不用管”）

| 分类 | 处理规则 | 当前实际位置与值 |
|---|---|---|
| ① 原显式品牌 `AliveSmusic`（用户可见） | **改为 `MelodyMusic`** | 见下方清单 |
| ② 原本就显示 `QQ音乐` | **保持 `QQ音乐` 不动** | `AndroidManifest.xml` `<application ... android:label="QQ音乐" ...>`（桌面图标下名字仍是 QQ音乐，用户明确要求不改） |
| ③ 内部标识 / 持久化 key / 非当前重点或历史隐藏兜底 | **保持 `AliveSmusic` 不动**（盲目全局替换会出 bug） | 见下方清单 |

### 5.2 已经改成 `MelodyMusic` 的清单（均为非保护文件）

- **首页左上角 46sp 大标题**（mod23_20 修复，见 5.4 专节）：`apk_decoded/smali/n74.smali` 的 `n74.a` 内 `iget-object v1, v0, Lml5;->a` 后紧跟 `const-string v1, "MelodyMusic"`。另外 `n74.M`（拍立得卡片兜底品牌字）在 mod23_19 也改成了 `"MelodyMusic"`。
- **关于页**：`qm2.smali`（`const-string v3/v2, "MelodyMusic"` 大标题与图标 desc、`"MelodyMusic 自有实现"`）、`v13.smali`（卡片标题与副标题相关 `"MelodyMusic"` 两处）、`xo.smali`（`"MelodyMusic 适配版本"`）。
- **版本与通知前缀**：`hk6.smali` `"MelodyMusic v"`、`gk6.smali:1090` `"MelodyMusic v"`、`PlaybackService.smali`（`const-string p2, "MelodyMusic"` 通知标题及 `"MelodyMusic Playback"` 渠道相关串）。
- **纯 UI 提示句中的品牌词**（`apply_mod23_18.py` 里的 `UI_SENTENCES` 字典，均为完整句内替换）：`ao.smali`（2 句）、`ds4.smali`（2 句）、`ec.smali`（隐私协议 1 句）、`fj7.smali`（“轻触打开 MelodyMusic”等中/英/日 3 句）、`fs4.smali`、`jv2.smali`、`le0.smali`、`t62.smali`（悬浮歌词效果预览）、`xv0.smali`（桌面小部件提示）、`zu2.smali`（`"MelodyMusic · 超级岛歌词预览"`）、`pb6.smali`（2 条设置导入错误提示语）。
- `tz4.smali` 中的 `"MelodyMusic"`（mod23_17 改的早期候选标题位置，非当前首页实际挂载点，保留无害）。
- **海报画面上的品牌字**：`ReportPoster.java` 绘制 `"MelodyMusic · 听歌报告"` 和 `brand = "MelodyMusic"`。

### 5.3 仍然保留 `"AliveSmusic"` 的位置（当前 `apk_decoded` 全部残留，刻意或需知悉）

接手后若再收到“某个角落还显示 AliveSmusic”的截图，先对照这张表定位，**不要上来就全局 `replace`**：

| 文件与位置 | 残留字面量上下文 | 性质与是否应改 |
|---|---|---|
| `smali/pb6.smali`（2 处 `const-string v3, "AliveSmusic"`） | 设置备份 JSON 的 `app` 标识字段 | **绝不能改**，改了会导致旧备份恢复时识别失败 |
| `smali/o14.smali`（`v5`） | Lyricon / 悬浮歌词 provider 名称 | 内部标识，保持不动 |
| `smali/gk6.smali:1109`（`const-string v12, "AliveSmusic"`） | map/哈希表查询键（`if-nez v4` 分支的 key） | **内部查询键**，改了可能查不到资源/配置，保持不动 |
| `smali/d9.smali:18164`（`g0` 方法） | 紧接 `StandardCharsets.UTF_8` 做字节哈希/签名/缓存键 | 内部键，保持不动 |
| `smali/lp.smali:1569`（字体相关设置 lambda） | 自定义字体预览时的兜底标题 `"AliveSmusic"`（当 `nk6.b` 为空） | 用户可见预览字，如果用户反馈这里也要改，改为 `"MelodyMusic"` 是安全的 |
| `smali/zu2.smali` 两处（`zu2.g(Lnk6;)` 行 ~1250；`zu2.o(Z)` 行 ~4471） | `zu2.r`/`nk6.b` 为空时的兜底标题 | 正常首页大标题走的是非空 `ml5.a` 分支（已由 `n74.a` 拦截），这两处属于上游深兜底；`zu2` 非保护文件，如需彻底兜底可在 `zu2.o` 改 `v4` |
| `smali/io2.smali:3339`（`io2.d` 内） | 条件分支兜底标题 `v2="AliveSmusic"` | 用户可见候选兜底；非保护文件，如截图出现可改 |
| `smali/pz4.smali:401`（`pz4.d` 内，靠近 `"oobe_intro"`） | 新手引导 OOBE 首屏大标题 `"AliveSmusic"` | 只在首次 OOBE 出现；非保护文件，如用户要求改新手引导就改这里 |
| `smali/t62.smali:5748` | 悬浮歌词预览行 1 的兜底文本 `v0="AliveSmusic"` | 与 `floating_lyrics_preview_line1` 相关，非保护文件，可按需改 |
| `smali_classes2/aurabuyfix/DiagCenter.smali` | 诊断面板内部标识 | 内部调试类，保持不动 |
| `assets/NOTICE` | 上游开源声明 `AliveSmusic 2.4.1` 和上游仓库链接 | 开源许可证归属声明，**必须保留上游真实署名**，不改 |
| `ReportPoster.java` 的相册目录与文件名 | MediaStore `RELATIVE_PATH = Pictures/AliveSmusic`，文件名 `AliveSmusic_Poster_yyyyMMdd_HHmmss.png`；Toast 提示 `"已保存到相册：Pictures/AliveSmusic"` | 文件系统目录/命名前缀；沿用原路径不会多建目录。若用户希望相册目录也叫 `Pictures/MelodyMusic`，改 `saveToAlbum` 的 3 处路径常量 + 对应 Toast 文案即可 |

### 5.4 首页大标题为什么前两次没改中（mod23_17→19→20 定位教训，极其典型）

这段过程对“在混淆 Compose 代码里找一个具体 Text”非常有借鉴意义：

1. `n74.b0(Lj04;Ljava/lang/String;...)` 是首页头部数据组装函数：内部 `new-instance v0, Lml5;`（直接调 `Ljava/lang/Object;-><init>()V` 再逐字段 `iput-object`），把 **`p1` 写入 `Lml5;->a`（标题）**、`p2` 写入 `b`（副标题）。`b0` 的调用方只有两个：`cz3.smali` 和 `l04.smali`。
2. `Lml5` 是一个没有显式 `<init>` 的简单数据类，字段包括 `a,b,q: String`、`c,e: ArrayList/Lea`、`l: Lia2`（点击/修饰 lambda）、`p: Lll5`（颜色）等。
3. `n74.smali` 里有**十几个**形如 `(Lml5;Lyd2;I)V` 的 Composable 都会读 `Lml5;->a`（`B/C/D/M/a/b/d0/e0/f0/i/i0/j/z`），它们对应不同的首页头部皮肤/子元素：
   - `M` 里面有 `"polaroidTitle"`、`"polaroidBrand"` 字符串，字号只有 14sp——是拍立得卡片的品牌小字（mod23_19 误改于此）。它原来的判断 `Lyr6.L0(a)` 还只在字符串**为空**时才走兜底 `const-string`。
   - `B` 拼 `"—— "` 前缀；`d0` 拼 `" · "`；`e0` 拼 `"♪ "`；`i` 有 `0x22` 大字号但属于引用卡片（附近有 `\u201c` 引号串）。
   - **`a`（`n74.a`）才是当前用户首页左上角那个大标题**：字号 `const/16 v10, 0x2e`（**46sp**），行高 `0x30`（48sp），字重 `Lya2;->o`，第一处 `Lan2;->f(v1..v24)` 的 `v1` 就是 `ml5.a`（约第 44700 行）。
4. **正确定位流程（以后任何“改某个 Text”都按这个套路）**：
   - 先找候选 `const-string` 或 `Lml5;->a` 读取点 → 确认所在方法的**完整签名**（别只看文件名）→ 向后追踪被赋值的寄存器（注意 `move-object/from16 v24, v1` 暂存后又 `move-object/from16 v1, v24` 还原到 `Lan2.f` 第一参数的模式）→ 看字号（`Ln74;->A0(I)J` 的入参 sp 值）和相邻专属字符串（如 `polaroidTitle` 立刻暴露了 `M` 不是首页大标题）→ 改完后用 `DexMethodCheck` 验证成品 dex 的方法指令。

---

## 6. GitHub 地址与听歌统计 / 海报导出

### 6.1 GitHub 地址（设置 → 关于）

- 显示文本：`apk_decoded/smali/t13.smali` 中 `const-string ..., "github.com/iley127425658"`（原来是 `"github.com/1989930042-pixel/AliveSmusic"`）。
- 点击跳转 URL：`apk_decoded/smali/pn1.smali` 中的 `"https://github.com/iley127425658"`（原为 `"https://github.com/1989930042-pixel/AliveSmusic"`，对应关于页作者/源码链接分支）。
- `pn1.smali` 里另外 3 个上游开源项目链接**刻意未动**：`https://github.com/jsososo/QQMusicApi`、`https://github.com/NeteaseCloudMusicApiEnhanced/api-enhanced`、`https://github.com/ColdP/AuraPlayer`。
- 若用户以后给具体的 GitHub 仓库全地址（而不只是用户名主页），只需把这两处字符串替换成新 URL 并重打包即可（两文件均非保护）。

### 6.2 听歌统计修复 `ReportPatch.java`（670 行）与 Controller 三入口（重点理解）

**为什么早期 `ReportUi` 补丁一直不生效（mod23_16 根因）**：
- 保护类 `aurabuyfix.ReportUi` 有一个静态字段 `active`，**只有 `ReportActivity`（在 `smali/btm/m/auraplayer/qqbuy/ReportActivity.smali`）的 `setup()` 路径会给它赋值**。
- 而用户实际打开听歌统计走的是另外两条路（`ReportNav` 路由或“我的”页内嵌卡片）：
  1. **路由页**：`aurabuyfix/ReportRoutePage$ReportBox` 调 `ReportUi.createRouteController(Activity, View, Runnable)` → 返回 Controller。
  2. **内嵌卡片**：`aurabuyfix/ReportInline$HostFrame` 调 `ReportUi.createInlineController(Activity, View, Runnable)` → 返回 Controller。
  这两条路径下 `ReportUi.active` 为 `null`，所以旧 `ReportPatch` 或任何检查 `active != null` 的逻辑全部空转。

**当前的三处非保护 smali 挂钩（由 `analysis/apply_mod23_16.py` 注入，全部幂等）**：
1. `apk_decoded/smali_classes2/aurabuyfix/ReportRoutePage$ReportBox.smali`：在 `createRouteController` 的 `move-result-object p1` 后插入 `invoke-static {p1}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V`。
2. `apk_decoded/smali_classes2/aurabuyfix/ReportInline$HostFrame.smali`：在 `createInlineController` 的 `move-result-object v0` 后插入 `invoke-static {v0}, Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V`。
3. `apk_decoded/smali/btm/m/auraplayer/qqbuy/ReportActivity.smali`：在 `ReportUi.setup` 调用后插入 `ReportPatch.schedule()`。
   （**再次提醒**：保护文件 `smali/qqbuy.smali` 与目录 `smali/btm/m/auraplayer/qqbuy/...` 是两回事，后者非保护。）

**`ReportPatch` 内部机制**：
- **Controller 池**：`sCtrls` 存 `WeakReference<Object>`（注册时去重），每次收集时合并反射 `ReportUi.active`（若存在且未销毁）并剔除 `disposed == true` 或 `act.isFinishing()/isDestroyed()` 的控制器。
- **守卫与触发**：
  - `schedule()` 在主线程立即执行一次 + `Handler.postDelayed` 在 80/300/800/1800/3600ms 多次补刀（应对 Compose/原生 View 异步加载与重绘覆盖）。
  - 对 Controller 的 `root`、`genreCardBox`、`liquidTabs` 三个 `View` 字段挂 `OnPreDrawListener`（View tag `0x5A5A31C2` 防重复挂），`onPreDraw` 里以 200ms 节流调用 `applySafe()`。这就是“原生重绘后也改不回来”的原因。
  - Controller 关键字段名（全反射读取，若上游改字段名只改这里）：`root`、`genreCardBox`、`liquidTabs`、`lastStats`、`backdropView`、`dark`、`accent`、`act`、`ctx`、`disposed`、`rangeMode`。
- **三件事的改法**：
  1. **流派页脚文案**：常量 `OLD_FOOTER_PREFIX = "基于你常听歌曲"`、`NEW_FOOTER = "基于本音乐的听歌流派统计"`。`fixFooterTree` 递归找 `genreCardBox` 下以旧前缀开头的 TextView 改掉（带最后 TextView 兜底）。
  2. **去 Other 并归一百分比**：`cleanStatsInternal(lastStats)` 直接改字段——`genres` 是 `ArrayList<String[]>`（`sa[0]`=流派名，`sa[1]`=百分比字符串），`genrePct` 是 `ArrayList<Number>`（相对权重百分比），`topGenreLabel` 是第一名流派名 String。匹配 `"Other"/"Others"/"其他"`（忽略大小写 trim）后移除，用剩余项 `sa[1]` 计数按**最大余数法**重算 100%，同时更新 `genrePct` 与 `topGenreLabel`；若真删了项且 `genreCardBox` 里找到 `aurabuyfix.ReportUi$GenrePieView`，反射调它的 `setGenres(List)` 并 `invalidate()` 让饼图同步刷新。
  3. **顶部 tab 统一模糊**：反射 `liquidTabs.getBackgroundGlass()` 与 `getIndicatorGlass()` 两个方法拿到 `NativeGlassView`，用 `setBlurDp(float)` 设 `20.0f`（并直接读私有字段 `blurDp` 避免重复 set），若 `backdropSource` 字段（`View`）不等于 `ctrl.backdropView` 且不构成祖先循环则调 `setBackdropSource(View)`。**注意全程反射调用 `NativeGlassView` 方法，不 import 它的类，保持 `classes3.dex` 无该类定义。**

### 6.3 海报导出按钮与 `ReportPoster.java`（1281 行）

**入口按钮（`ReportPatch.ensureExportButton`）**：
- 在 `ctrl.root` 树中按 `contentDescription == "刷新"` 找到刷新按钮 `View`；要求它的父容器是 `FrameLayout` 且 `LayoutParams` 是 `FrameLayout.LayoutParams`。
- 按钮容器是 `FrameLayout`（tag `0x5A5A31C3`），内部两层：底层反射 `glassCls.getConstructor(Context.class, boolean.class).newInstance(ctx, dark)` 构造 `NativeGlassView`（实测真机可用），调 `setIcon(0, accent)` 设为 iconMode=0，设 `backdropSource` 与刷新钮一致，挂 `OnClickListener` 调 `ReportPoster.export(ctrl, btnRef)`；上层叠一个 `ShareIconView`（自绘三节点分享折线图，不响应触摸、`IMPORTANT_FOR_ACCESSIBILITY_NO`，让点击穿透到底层玻璃钮）。
- 位置：复制刷新钮的 `LayoutParams`，`rightMargin = ref.rightMargin + btnWidth + 10dp`（放在刷新左边），已存在则只做位置同步。旧版本挂在 `liquidTabs` 下的文字条会被自动清掉（非 `FrameLayout` 的同 tag 子 View 被移除）。

**海报生成流程（`ReportPoster.export(ctrl, btn)`）**：
- `AtomicBoolean EXPORTING` 防重复点击；`setBtnState` 对非 TextView（我们的玻璃钮）只改 `enabled` 和 `alpha`（0.55 / 1.0）。
- 在后台线程 `"AuraReportPoster"` 里执行 `buildPoster` → `saveToAlbum` → 主线程弹 Toast 和预览对话框 `showPreviewDialog`。出错走 `StartupGuard.logHookError` 落盘并 Toast“海报生成失败，请重试”。
- **数据来源（`collectData`）**：
  - 从 `ctrl.rangeMode` 读时间范围（默认 3）；`ctrl.lastStats` 为空时反射调 `aurabuyfix.ReportData.compute(Context, int)` 现算；标签调 `ReportData.rangeLabel(int)`。
  - 读 `lastStats` 字段：`totalPlays`、`totalSeconds`、`uniqueSongs`、`peakSlot`（若有 `long[] slotCounts` 则取前 6 个时段最大值修正）、`topGenreLabel`、`genres`（统计非 Other、非“流行”的流派数 `nonPopGenreCount`）、`words`、`topSongs`（取第 0 个的 `title/artist/artwork/plays/seconds`）、`artists`（前 3 名 `name/avatarUrl/mid/plays/seconds`）。歌手头像为空时拼 `https://y.qq.com/music/photo_new/T001R300x300M000<mid>.jpg`。
  - 昵称与头像：`loadUserProfile` 扫描 `dataDir/shared_prefs/` 下最近修改的最多 55 个 `.xml`（<600KB），正则提取 `<string name=...>`：昵称匹配 `nick/nickname/nick_name`（打分最高）或短 `*nickname`；头像找 `headpic/avatarurl/headimgurl/avatar/headimg` 的 http URL（优先含 `qlogo`）；`uin/qq_uin/accountuin`（5–12 位数字）兜底拼 `https://q.qlogo.cn/g?b=qq&nk=<uin>&s=640`。昵称兜底为 `QQ听友<末4位>` 或 `小宇宙听友`。
  - 图片加载：HTTP 请求带 Referer `https://y.qq.com/`（QQ 音乐 CDN 防盗链必须），带内存缓存 `IMG_CACHE` 和本地缓存（含专辑封面 `artwork`）。封面也可用 `ReportUi.COVER_CACHE` 复用。
- **绘制（`buildPoster`）**：Canvas 自绘 `1216×2160`（`S=2.0f`，参考宽 608dp 高 1080dp 的 2 倍像素）蓝色玻璃质感海报：`drawGlassCard` 圆角半透明卡片、`drawVinyl` 黑胶装饰、人格标签（MBTI 风 `personaCode/personaTitle/personaDesc` 由听歌时段与流派特征在 `buildLabelsAndPersona` 生成）、时段文案、2×2 核心数据、TOP1 歌曲与 TOP3 歌手头像圆裁。顶部品牌字 `"MelodyMusic · 听歌报告"`。
- **保存（`saveToAlbum`）**：优先 `MediaStore.Images.Media` 写 `Pictures/AliveSmusic/AliveSmusic_Poster_<时间戳>.png`（先 `IS_PENDING=1` 写完再置 0，Android 13 无需存储权限）；失败回退 `getExternalFilesDir(Pictures)/AliveSmusic/` 文件目录。分享通过预览弹窗按钮把 `Uri` 发给系统分享面板。

---

## 7. 一镜展开（Seamless Card-to-Page）扩展与动画调优（mod23_19）

### 7.1 引擎链路与字段地图

链路总览：
```
用户点击卡片 -> sw.b(String route) 决定是否创建一镜转场状态 x56
   -> 存入 z56.a (类型 Lnj6 的 map)
   -> 页面宿主 vx.d(...) 计算“作用域 flag v2”传给 ne6.c(Lx56;ZZFFZZLj21;Lyd2;I)V
   -> ke6 修饰层 / ge6 圆角裁剪与矩形插值(ne6.l) / ef5.b graphicsLayer 3D 变换(仅 tilt 开启时挂载)
   -> ia6 case 5（:pswitch_f）drawBehind 背景压暗（读 Lx56;->j:F 动画进度）
   -> 进度由 x56.a(F...) 弹簧驱动（触发点在 ty.smali 第 ~402 行附近）
```

配置对象 `Loh;` 字段（已由 `oh.toString` 映射核实）：
| 字段 | 类型 | 含义 |
|---|---|---|
| `j` | `Z` | `seamlessAnimationEnabled`（设置里“一镜展开”总开关，在 `sw.b` 里读 `p0.k.j`） |
| `k` | `F` | 速度倍率 speed |
| `l` | `F` | 压暗强度 dim |
| `m` | `Z` | 3D 倾斜 tilt |
| `n` | `Z` | 背景模糊 backdropBlur |
| `o` | `Z` | 限制空闲 60fps `limitIdleRefresh60` |

注意：`sw` 构造里存到 `sw.l`、`sw.m` 的两个布尔值来自受保护文件 `zy.smali` 的 `v32`/`v13`（只读不改），它们会传给 `SeamlessPlus.allowPush` 的第 3、4 个参数。

### 7.2 `SeamlessPlus.java`（112 行，在 `classes3.dex`）

两个静态入口，内部全部 `try/catch(Throwable)` 兜底为原始逻辑，**绝不让导航因异常中断**：
- `allowPush(String route, boolean enabled, boolean l, boolean m)`：挂钩在 `sw.b(String)`，替换原推送门判断块。
  - 原规则保留：`!enabled` 返回 false；`route.equals("settings")` 或 `(!l && !m)` 返回 true。
  - 扩展条件 `isExpandedFeatureRoute(route)`（先截 `:` 前的 baseRoute）：
    - `EXTRA_ROUTES`（共 37 项）= **`ne6` 静态集合 `ne6.f`（即 `ne6.i()` 返回的 33 个路由）全集 33 项**（`login, qq_login, theme, navigation_material, alive_material, kugou_login, floating_lyrics, island_lyrics, floating_lyrics_material, cutout_ring, rear_screen, llm_translation, audio_effects, effect_library, effect_custom, effect_online, blocked_songs, downloads, aura_sing, aura_sing_downloads, aura_sing_cache, spatial_cover_downloads, spatial_cover_cache, home_order, switch_user, qq_switch_user, performance_monitor, diagnostics, crash_logs, software_update, update_log, donate, about`）**外加 4 项**（`seamless_animation`、`seamless_animation_enabled`、`appearance_seamless`、`collection`）。
    - 前缀/子串规则：`startsWith("settings")`、`endsWith("_settings")`、`indexOf("_settings:")>=0`、`indexOf("setting")>=0`、`startsWith("appearance")`、`startsWith("seamless")`、`startsWith("collection")`。
- `expandScope(String route, boolean orig)`：挂钩在 `vx.d`，`orig` 为 true 直接返回 true，否则走 `isExpandedFeatureRoute(route)`。这样“点击放行（push gate）”与“页面渲染作用域（render scope）”保持一致，不会出现放行后页面不吃一镜参数的情况。

### 7.3 两处 smali 挂钩细节与安全性论证

**① `apk_decoded/smali/sw.smali` 的 `sw.b`（替换原 343–398 行内联布尔判断块）**：
当前工作树里的实际 smali（注意非 invoke 指令无花括号）：
```
    iget-object v0, p0, Lsw;->k:Loh;

    iget-boolean v0, v0, Loh;->j:Z

    iget-boolean v1, p0, Lsw;->l:Z

    iget-boolean v2, p0, Lsw;->m:Z

    invoke-static {p1, v0, v1, v2}, Laurabuyfix/SeamlessPlus;->allowPush(Ljava/lang/String;ZZZ)Z

    move-result p0
```
- 安全性：被替换块里的内部标签 `:cond_4/:cond_5/:goto_0` 在块外零引用（`apply_mod23_19.py` 删除前检查过 `ns.count(label)==0`）。`p1` 是 route String，`p0`（`this`）在此之后不再作为 `sw` 使用而直接复用为 boolean `p0`（下游 `if-eqz p0, :cond_6` 消费）。
- **为什么扩大放行范围不会导致非卡片跳转（比如底部 Tab）乱飞**：看 `sw.b` 紧跟其后的原生代码——即使 `allowPush` 返回 true，还要同时满足：
  1. `v3.d`（`z56.d:Z` 原生捕获标志）为 true；
  2. 卡片锚点 `z56.c`（类型 `La66`）非 null，且通过它的 `a: Llc2` lambda 调 `.a()` 拿到 `Lkv5` 矩形；
  3. 矩形宽高 `c-a > 0` 且 `d-b > 0`。
  只有从写入了 `z56.c` 锚点的卡片点进来才有一镜展开；普通入口/底部 Tab 没有卡片锚点矩形，**自动回退经典转场**。

**② `apk_decoded/smali/vx.smali` 的 `vx.d`（渲染作用域注入）**：
- 在 `vx.d` 方法内第 2080–2100 行区间定位**第 2 处** `Lyr6;->d1` 调用，找到其后的 `move-result-object v1` 行，紧接着插入：
  ```
      invoke-static {v6, v2}, Laurabuyfix/SeamlessPlus;->expandScope(Ljava/lang/String;Z)Z

      move-result v2
  ```
- 寄存器安全性：`v6` 在 2150 行前是路由 String；`v2` 从插入点到紧随的 `move v3, v2` 之间没有任何覆写。`v3` 之后传给 `ne6.c` 作为作用域参数。

### 7.4 动画手感参数（mod23_19 调整值）

| 文件 | 参数 | 原值 → 现值 | 作用 |
|---|---|---|---|
| `apk_decoded/smali/ia6.smali` | 背景压暗 smoothstep 终点 float 常量 | `0x3e3851ec`（0.18f）→ **`0x3f19999a`（0.60f）** | 背景压暗原来进度到 18% 就拉满（观感生硬），现在从 0% 到 60% 平滑渐入。代码位置：`ia6` 中 `:pswitch_f` 分支（case 5，挂在 `ke6` 的 `d9.F` drawBehind 上），读 `Lx56;->j:F` 进度 |
| `apk_decoded/smali/x56.smali` | 弹簧阻尼比 dampingRatio | `0x3f75c28f`（0.96f）→ **`0x3f7ae148`（0.98f）** | 降低收尾果冻回弹；刚度仍为原生公式 `clamp(speed²*390, 100, 1800)`（未改） |

调优建议（若用户反馈）：
- **某具体页面点击卡片不走一镜**：先用 `logcat` 或临时在 `SeamlessPlus.allowPush/expandScope` 里加 `Log.w("SeamlessPlus", route + " ...")` 看该路由真实字符串是什么（注意可能带 `:参数` 后缀，`baseRoute` 已截 `:`）；若路由命中但仍不走，检查点击的卡片 Composable 是否调用了写入 `z56.c` 锚点的捕获 API（无锚点卡片设计上就会回退经典转场，强行全局开启效果会很差）。
- **某些不该触发的页面误走一镜**：收窄 `SeamlessPlus.isExpandedFeatureRoute` 里的 `indexOf("setting")>=0`（它较宽泛）等子串匹配即可，无需改 `sw.smali` 主结构。
- **压暗太重/太浅**：改 `ia6.smali` 中 smoothstep 终点（0.60f）或在 `drawBehind` 前的 dim 系数（`oh.l` 来自设置滑块）。改 `ia6` 常量后注意用 Python 确认 `s.count(old_hex)==1` 再替换。

---

## 8. 音频可视化 `AuraViz`（完整实现与血泪锚点经验）

这是 mod1–15 反复迭代最久、最容易“改了不显示”的模块，接手前务必完整阅读本节。

### 8.1 开关、持久化配置与 Compose 挂载

- **总开关**：`AuraViz.isOn()` 优先反射调用 **`aurabuyfix.AudioViz.isOn()` 与 `isOnFast()`**（位于受保护名单之外的 `apk_decoded/smali_classes2/aurabuyfix/AudioViz.smali`）。设置页里“音频可视化”总开关状态存在 `AudioViz` 自己的 SharedPreferences（键 `enabled`；兜底才读 `aura_audio_viz`）。`isOnFast()` 在 `onDraw`/`onPcm` 每帧调用，关闭时直接 return。
- **`AuraViz` 自身的 SharedPreferences**：文件名 **`aura_audio_viz`**：
  - `pos_mode`（`KEY_POS`）：`0=进度条上方`（只画 `bandA`），`1=进度条上下`（画 `bandA`+`bandB`）。
  - `render_mode`（`KEY_RENDER`）：`0=封面魔法色`，`1=翡翠流光`，`2=纯白净透`。
  - `style_mode`（`KEY_STYLE`）：`0=圆角柱律动`，`1=丝绸流光带`，`2=跳跃光点阵`，`3=LED方格频谱`。
  - `amplitude_pct` 字段虽在代码里，但 **mod23_7 起已按用户要求移除振幅滑块**，`drawBand` 固定 `amp = 1.32f`，**不要恢复滑块**。
- **Compose 挂载**：`ge5.d(...)` → `AuraViz.render(composer)` → `CRef.group(composer, 1511456901, Body)` → `renderInner`（检查 `isOn()`）→ `CRef.androidView(...)` 把 `VizView(context)` 嵌入播放页根 `Box`。Modifier 用 `fillMaxS(1.0f)` + `TopStart` 对齐（失败兜底 `fillMaxW(1.0f)`）。`VizView` 透明背景、不拦截触摸。
  - `ge5` 也可能在非全屏播放页组合，此时 `VizView` 会出现但 `computeAllBands()` 因拿不到合法 `tag0` 轨道锚点直接 return 不画——**只要锚点几何校验不被放宽，这就是安全的**。

### 8.2 PCM 采集与 FFT 频谱

- **PCM 来源**：`ht.smali` 的 `c(IJLjava/nio/ByteBuffer;)Z` 调 `AuraViz.onPcm(sink, byteBuffer)`（同处也调早期 `AudioViz.onPcm`，互不冲突）。
- `onPcm`：`isOnFast()` 关闭或字节数 <64 跳过；反射读 `sink.a`（`AudioTrack`）确认 `getPlayState() == PLAYSTATE_PLAYING`；从 `AudioTrack` 获取真实采样率与声道数；混成单声道浮点写入 4096 长环形缓冲 `sPcmRing`，更新 `sLastPcmMs`（190ms 内有数据算 active）。
- `stepAudio`：取最新 2048 样本去直流、乘 Hann 窗，自写基 2 `fft2048` 映射成 `NB = 48` 个对数频段能量，经包络平滑得到 `smoothB/envA/dispBands` 供 `sample()` 插值。断流时平滑衰减+呼吸保底。
- **封面魔法色**：`tickColors(dt)` 反射 `AudioViz.tickCoverColor()` 读其私有静态 `sTargetColA/sTargetColB` 按 `dt*4` 平滑过渡成 `colA/colB`。`c0/c1` 是低 alpha（125–142）版本，供点阵/LED 自行覆盖 alpha 使用；圆角柱和流光带在 mod23_15 起已改用高不透明度渐变，不再直接受低 alpha 影响。

### 8.3 锚点系统（最核心、踩坑最多的部分）

通过给原生 Compose `Modifier` 拼 `onGloballyPositioned` 获得原生控件在窗口中的真实矩形，存进 `sAnchor[0..4]`：

| tag | Java 方法 | 当前 smali 注入位置（mod23_14/15/20 一致） | 含义与实测窗口矩形（1256×2760 屏） |
|---|---|---|---|
| **0** | `tagQ(Object)` | **`apk_decoded/smali/qh5.smali` 约 5414 行，`qh5.Q` 内 `invoke-static/range {v0..v17}, Lqh5;->R(...)` 之前，作用于外层参数 `v12`** | `qh5.R` 的外层容器 modifier（`R` 的 `p12` 参数），即歌曲进度条区域。**唯一稳定显示的位置** |
| 1 | `tagV(Object)` | `qh5.f` 内（约 42079/43063/44220 三分支） | `win=[84,2007,1172,2338]` 播放控制区容器（限制下方 `bandB` 最大高度不盖按钮） |
| 2 | `tagW(Object)` | `qh5.f` 内（约 42201/43188/44352） | `win=[84,2395,1172,2541]` 音量行容器（当前未使用） |
| 3 | `tagP(Object)` | `qh5.f` 内（约 42350/43404/44539） | `win=[84,2541,1172,2727]` 音量下方区域（当前未使用） |
| 4 | `tagS(Object)` | `qh5.Q` 内（约 5806 行） | 时间标签 `0:00` 区域 `win=[84,1881,169,1933]`（限制 `bandB` 不压时间字） |

**实现与坐标系铁律**：
- `tagQ` 在 mod23_14 恢复为纯包装 `return wrapAnchorMod(0, mod);`（不带 label 过滤）。`wrapAnchorMod` 用 `qr5.C(kf4, nc2)`（`Modifier.onGloballyPositioned`）生成 modifier 再用 `Modifier.then` 拼到原 modifier 后面。
- `onAnchorPositioned`：调 `nd3.r()` 拿 packed `IntSize`（`w=packed>>32, h=packed`），`w<=2 || h<=1` 跳过；调 `nd3.m(float[16])` 拿局部→**窗口坐标**矩阵，变换四个角取 min/max 得 `[l,t,r,b]`。
  - **`sAnchorMs[tag]` 只能用来判断“是否至少回调过一次”（>0），绝不能加 2s/5s 过期判断！** Compose 的 `onGloballyPositioned` 只在布局变化时回调，播放中不回调，设过期会导致可视化播一会儿就消失。
  - `anchorInViz` 用 `getLocationInWindow` 把窗口矩形换算成 `VizView` 本地坐标。**严禁改用 `View.transformMatrixToGlobal`**（它含状态栏偏移，是屏幕全局坐标，与 `nd3.m` 的窗口坐标混用会导致纵向错位、锚点越界不画，mod23_8 踩过）。
- **为什么绝不把 `tagQ` 挪进内层轨道函数（mod23_9~13 失败教训）**：
  - `qh5.o` 和 `dk2.m` 是**歌曲进度条与音量滑块共用**的轨道绘制函数。`tagQ` 挂 `qh5.o` 内层 `v3` 会画到音量条上。
  - 用 `setTrackLabel(p1)` + 标签过滤区分 `播放进度`/`seek_position` 与 `媒体音量` 也不灵：当前页面的进度条走 `xl2.s`/`dk2.m` 分支，实测根本不触发带 `播放进度` 标签的那次 `qh5.o` 调用（`acceptedLabel` 恒为空，`ignoredLabel=媒体音量` 却在涨）。
  - 结论：**保持 `tagQ` 挂在 `qh5.Q` 调 `qh5.R` 前的 `v12` 不动**，左右对齐微调只改 `computeAllBands` 的 `insetX` 比例。

### 8.4 几何计算与 4 种样式

`computeAllBands`（mod23_15/20）：
- `tag0` 本地矩形校验：`rW >= 0.4*viewW`，`rH` 在 `[3dp, 320dp]`，`rT > 0.2*viewH`，`rB < 0.98*viewH`。
- `trackCy = rT + rH*0.5`，`trackHalf = min(4dp, rH*0.5)`；左右内缩 `insetX = rW * 0.0375f`（3.75%，消除外层容器比可见轨道略宽导致的两侧各多一个点的问题）。
- `bandA`（向上 `dir=-1`）：基线 `trackCy - trackHalf`（贴轨道 0 间隙），最大高 posMode==1 时 `52dp` 否则 `68dp`。
- `bandB`（向下 `dir=+1`，仅 posMode==1）：基线 `trackCy + trackHalf`，`limitY` 取 `tag4`/`tag1` 顶边约束并留 `1.2dp`，上限 `42dp`，不足 `2.5dp` 置 0；每个 Band `clipRect` 硬裁剪。

| mode | 名称 | 方法 | 实现要点（mod23_15 起沿用） |
|---|---|---|---|
| 0 | 圆角柱律动 | `drawClassicQQ` | 28 根柱，宽 `pitch*0.58`（3.0–6.8dp），0.1/0.8/0.1 弱邻域平滑；高不透明度渐变 `ensureBandGrad`：封面色根 `colA` 掺黑 16%（alpha 248）→ 尖 `colB` 掺白 10%（alpha 245）；绿模深绿 `#159A5B`→薄荷绿 `#5BF3B7`；白模高亮白；top/bot 随 `b.dir` 翻转保证尖色总在外侧 |
| 1 | 丝绸流光带 | `drawFlowCurve` | 33 点，两端各 13% 用 smoothstep **自然收尖为 0**；双正弦涌浪（相位差 ~1.1rad）叠加平滑频谱包络成双层波带；垂直 3 段渐变（外尖 alpha~195 → 中 110 → 基线 16）+ 4.5dp 柔光描边 + 随时间移动的 1.6dp 高光描边；`buildOpenCurve` 中点二次贝塞尔 |
| 2 | 跳跃光点阵 | `drawBouncingDots` | 18 颗无连线圆珠随频段跳动变半径，带径向光晕与左上高光 |
| 3 | LED方格频谱 | `drawLedMatrix` | 22 列分段方块阶梯点亮，未亮格留暗色底纹 |

### 8.5 可视化调试文件（无需 logcat 看精确几何）

路径：`/sdcard/Android/data/com.tencent.qqmusic/files/aura_viz_debug.txt`（`writeVizDebug` 每 1.5s 节流写一次）。

```bash
MSYS_NO_PATHCONV=1 adb -s 3B162800GX700000 shell cat /sdcard/Android/data/com.tencent.qqmusic/files/aura_viz_debug.txt
```

- `ts`：写入时间戳（先确认是刚写的、App 活着）；`viewLoc/viewSize`：`VizView` 窗口位置与尺寸。
- `acceptedLabel/ignoredLabel/ignoredCount`：mod23_12/13 标签实验遗留字段，mod23_14 起正常态 `acceptedLabel` 空、`ignoredCount=0` **是正常现象，别误判为 bug**。
- `tag0..tag4`：`ms`（最近一次回调 uptimeMillis，`ms=0` 表示从未回调）和 `win`（窗口坐标 `[l,t,r,b]`）。
- `bandA/bandB`：算出的 `l, r, baseY, maxH, dir`。
  - 若 `tag0 ms>0` 但 `bandA maxH=0` → 检查 `computeAllBands` 过滤条件；
  - 若 `tag0 ms=0` → `qh5.Q` 的 `tagQ` 没挂上，或当前不在全屏播放页。

同目录其它诊断文件：`aura_boot_step.txt`（`StartupGuard` 启动打点，闪退/卡死看最后一步）、`aura_crash_last.txt`（历史未捕获异常，注意看文件时间别被旧堆栈误导）、`plfix_trace.log`。也可 `MSYS_NO_PATHCONV=1 adb -s 3B162800GX700000 logcat -d | grep -E "AuraViz|AndroidRuntime"`。

---

## 9. 其它重要子系统与全部 Java 类速查

### 9.1 其它子系统要点

- **歌词样式 `LyricStyleFx`（481 行）+ `LyricStyleMenu`（63 行）**：`j14.a(Canvas, Liy3, StaticLayout, ...)` → `LyricStyleFx.onWordDraw` 返回 `boolean`（true 消费跳过原生）。默认原生逐字 + 4 种自定义（纯净渐变卡拉 OK / 逐字弹性跃动 / 柔光呼吸晕染 / 流光掠影）。实现基于 StaticLayout 整行 `drawTextRun` + `clipRect` 水平裁剪与字素偏移，**不要改成逐字符 drawText**（换行/对齐会崩）。菜单在 `n24.b` → `LyricStyleMenu.append`，共 5 项。
- **听歌统计页 `ReportData` 侧**：`smali_classes2/aurabuyfix/ReportData.smali`（非保护）与 `ReportData$5.smali` 历史上有 `cleanStats` 早期调用，当前主防线是 `ReportPatch.cleanStatsInternal` 的 OnPreDraw 守卫。
- **进度条**：`nm2.e` → `ProgressPolish.resolveProgress(float, Object)`；`gv4`/`xd5` 调 `AuraProgress`（在 `smali_classes2`）。改轨道样式时绝不碰音量滑块（音量走 `qh5.Z`/`dk2.o`/`rr.k`，标签 `媒体音量`/`media_volume`）。
- **专辑/艺术家页**：`ArtistAlbumFx.java`（942）+ `ArtistAlbumMenu.java`（88）挂钩在 `km0`（`onArtistPage/onAlbumPage/enterBigCover` 等）和 `gk0/rk0/vk0/rl`。
- **主题令牌**：`DesignTokens.java`（1016）挂在 `xz0` 构造器（`onTheme`）与 `zy.o`（外层顶栏跳过判断）。注意受保护的 `LiquidGlassTabs` 等读的是编译期 smali 常量，改 `DesignTokens` 不会自动改它们。

### 9.2 `patch_src/src/aurabuyfix/` 26 个 Java 类清单（编译进 `classes3.dex`）

| 文件 | 行数 | 职责与主要入口 |
|---|---|---|
| `AuraViz.java` | 1534 | 可视化总控、FFT、4 样式、`VizView`、设置下拉；`render`、`renderSettings`、`onPcm`、`tagQ/V/W/P/S` |
| `ReportPoster.java` | 1281 | **听歌报告海报生成/保存/分享预览**；`export(Object ctrl, View btn)` |
| `DesignTokens.java` | 1016 | 全局圆角/模糊/配色/字重令牌；`onTheme(xz0)` |
| `ArtistAlbumFx.java` | 942 | 大封面特效、入场退场、简介/发行信息过滤 |
| `ReportPatch.java` | 670 | 统计页修正守卫与分享海报玻璃钮；`registerController(Object)`、`schedule()`、`cleanStats(Object)` |
| `LyricStyleFx.java` | 481 | 4 种自定义歌词逐行绘制；`onWordDraw` |
| `SwipeNext.java` | 459 | 播放列表滑动切歌 `wrap`（`tk3.p`） |
| `AuraPanelUi.java` | 296 | 通用 Compose 面板/下拉组件（`addChoice` 等），供其它补丁类复用 |
| `HeartbeatLoadingView.java` | 234 | 心跳加载 View |
| `HeartbeatSkeletonView.java` | 207 | 心跳骨架屏 View |
| `GlassSafety.java` | 153 | 毛玻璃异常兜底 |
| `LikePlNativeOpener.java` | 148 | 原生歌单页拉起 |
| `StartupGuard.java` | 156 | 启动打点 `writeMarker`、异常落盘 `logHookError`（多个高风险钩子的 catch 调用它，失效无崩溃时优先查它的记录） |
| `ProgressPolish.java` | 106 | 进度解析平滑 `resolveProgress` |
| `ArtistAlbumMenu.java` | 88 | 专辑页菜单项追加 |
| `MixLog.java` | 84 | 混音/预读日志（`qc.run`） |
| `CanvasSafe.java` | 75 | 位图绘制尺寸/硬件加速保护（`y7.d/q` → `drawBitmapRect/XY`） |
| `PlaylistLoadGuard.java` | 96 | 歌单加载保护（`v50.Z3` → `allowZ3`） |
| `LyricStyleMenu.java` | 63 | 歌词样式选择下拉（`NAMES` 5 项） |
| `HeartbeatLoader.java` | 66 | 心跳骨架 Compose 入口（`fk0.d/ph.d` → `render`） |
| `KeyCache.java` | 53 | 密钥/解码键缓存 |
| `HbRowFx.java` | 39 | 行入场动效（`hu0`） |
| `MixPreload.java` | 34 | 预读帧数（`pv.c0` → `extraFrames`） |
| `MixPace.java` | 30 | 节奏控制 |
| `ArtFxGuard.java` | 29 | 列表动效保护 |
| **`SeamlessPlus.java`** | **112** | **一镜展开路由放行与渲染作用域扩展：`allowPush`、`expandScope`** |

### 9.3 `smali_classes2/aurabuyfix/` 早期无 Java 源码的重要类

`CRef`（Compose 桥）、`AudioViz`（可视化总开关与封面取色源，非保护但为反射目标）、`AuraProgress`、`ReportUi`/`ReportInline`（**`ReportUi*` 属保护文件，定制请走 `ReportPatch`/`ReportPoster`**）、`LiquidGlassTabs`、`NativeGlassView`、`TopBlur`、`Bridge`、`AuraUiKit`、`CoverOverlay`、`ArtFx`、`LikePl`、`FavLib`、`MssSingBridge`（人声消除/跟唱）、`NetMeter`（流量统计）、`SingCapsuleUi` 等。
> 部分 `.smali` 文件名不是标准 Java 类路径命名（例如目录同名的无后缀 lambda 注入文件），修改前先看 `.class` 声明的真实类描述符。

---

## 10. 混淆类与 Compose 速查表

| 混淆描述符 / 调用 | 真实身份与用途 |
|---|---|
| `Lyd2;`（字段 `U:J`、`T:Z` 等） | Compose `Composer`（`.d0(I)` startReplaceableGroup，`.e0(I)` startRestartGroup，`.q(Z)` endGroup，`.g0()` 等） |
| `Lkf4;` | Compose `Modifier` 接口（`mModThen` 反射 `Modifier.then` 拼接 modifier） |
| `Lqr5;->C(Lkf4;Lnc2;)Lkf4;` | `Modifier.onGloballyPositioned` 工厂（`AuraViz.wrapAnchorMod` 用反射调用它） |
| `Lnd3;` | `LayoutCoordinates` 接口：`.r()J` = packed IntSize，`.m([F)V` = 局部→窗口变换矩阵写入 16 元 float 数组 |
| `Lan2;->f(String, Lkf4, J, J, Lwa2, Lya2, Lia2, J, Lez6, J, I, Z, I, I, Lnc2, Lv27, Lyd2, I, I, I)V` | Compose `Text(String, ...)` 文本绘制（第 1 参 `String` 为文本，第 2 参 `Lkf4` 为 Modifier；`Lya2` 为 FontWeight 枚举，`m`/`o` 等为 Bold 等字重） |
| `Ln74;->A0(I)J` / `Ln74;->z0(D)J` | sp 字号/文本单位转换（返回 packed TextUnit long） |
| `Lyr6;->L0(CharSequence)Z` | Kotlin `StringsKt.isNullOrBlank`（字符串 null 或全空白返回 true；非空非空白返回 false！所以 `if-eqz` 跳进的是“为空”的兜底分支） |
| `Llc2;` / `Lnc2;` / `Lj21;` | Kotlin 函数/lambda 接口（`Llc2.a()` 无参调用返回 Object，与 `Function0.invoke` 混淆名对应） |
| `Lnj6;` / `Lz56;` | 一镜转场注册表/状态持有对象（`z56.a` 是存 `x56` 的 map，见 `sw.b`；`z56.c:La66` 卡片锚点，`z56.d:Z` 捕获标志） |
| `La66;` / `Lkv5;` | 一镜卡片锚点包装（`a: Llc2` 回调）与矩形值类（`a,b` 左/上，`c,d` 右/下 float） |
| `Lu8;` | 页面根 View 类（向上找容器用） |
| `NATIVE glass`（`aurabuyfix.NativeGlassView`） | 原生毛玻璃 View：`setBlurDp(float)`、`setBackdropSource(View)`、`setIcon(int mode, int color)`、私有字段 `blurDp`、`backdropSource`（全部只能反射用，不能进 `classes3` 定义或直接 import 编译进 dex） |

反编译参考技巧：用 jadx（`tools/jadx/bin/jadx.bat`）查看混淆类 Java 伪码时，在 Python 里用 `subprocess.run(['cmd','/c', jadx_path, '--show-bad-code', ...])` 传参数列表，避免 Git Bash/cmd 吃掉内部类名里的 `$`；内层类代码输出在 `<Outer>.java` 里。单独用 apktool 反编译某个历史 APK 的 `classes.dex` 时，apktool 输入必须是 zip/apk（裸 `.dex` 会报 `ZipException`，先 zip 一下再 `java -jar tools/apktool.jar d -r -f ...`）。

---

## 11. Smali 与构建工程铁律（写补丁前过一遍）

1. **无花括号 vs 有花括号**：本项目 apktool 2.9.3 反编译输出中，`move/iget/iput/sget/sput/const` 等指令**不写花括号**：
   - 正确：`iget-boolean v1, p0, Loh;->j:Z`
   - 调用指令才有花括号：`invoke-static {p1, v0, v1, v2}, L...;->foo(...)Z`，或 `invoke-static/range {v0 .. v17}, L...;->bar(...)`
2. **寄存器编号十进制 + 4-bit 限制**：`v10` 就是 10 号。普通 `invoke-xxx` 编码只有 4-bit 寄存器空间（`v0..v15`），`p1`/`p2` 在大方法里常映射到 `v22`、`v36`，直接写 `invoke-static {p1}, ...` 会报 `register v22 out of range`。
   - 解法：先用 `move-object/from16 v2, p1`（或 `/from16` 范围支持 v0..v255）挪到低局部寄存器 `v2` 再调用；或用 `invoke-static/range {p1 .. p1}, ...`（注意 range 寄存器必须连续）。插入代码前检查 `.locals` 是否够用，不够就调大 `.locals` 并确认新局部寄存器不与参数寄存器（`p0..`）冲突。
3. **smali 中文 `\uXXXX` 转义**：用 Python 替换中文串时务必写成 `s = ph.encode('unicode_escape').decode('ascii')` 再匹配双引号字面量；只替换行内 ASCII 子串最稳。改完用 `DexMethodCheck` 查 APK 字符串池/指令里真实值（它输出的 Java String 已自动解码 `\uXXXX`，看到中文原文即正确）。
4. **不要用有缺陷的脚本批量盲改**：`str.replace` 后用 `assert s != orig` 或 `assert s.count(old)==1` 确认真替换到了；`apply_mod23_*.py` 都是幂等的（已存在新值就跳过），写新脚本也保持幂等。
5. **备份与行尾**：改前复制原文件到 `patch_backup/<版本>_before/`。写文件统一用 `'wb'` 写 `s.replace('\r\n','\n').encode('utf-8')`（LF 行尾），避免同一文件 CRLF/LF 混杂。Windows `glob` 返回反斜杠路径，拼路径用 `os.path.join` 或 `os.path.relpath`。
6. **验证成品而非源文件**：历史上出现过“脚本以为自己改了、但改的不是生效分支”和“自己写 Python 解析 DEX 解析错”两类假阴性。以 `DexMethodCheck` 查 APK 方法指令为准。
7. **不留后台任务**：构建同步前台执行，`Bash` `timeout` 设 `600000`（一轮约 40–90 秒），不用 `nohup`/`&` 挂后台。
8. **新类命名避撞**：往 `patch_src/src/aurabuyfix/` 加新 Java 类前，检查 `apk_decoded/smali_classes2/aurabuyfix/<NewClass>.smali` 不存在同名类。需要直接 new `NativeGlassView` 时若报构造器/方法不可见（包级私有），用 `getDeclaredConstructor` + `setAccessible(true)` 或 `getMethod`（公共方法）反射（现有 `ReportPatch` 代码已实测可用，照搬它的写法即可）。
9. **`Write` 工具覆盖已有文件前必须先 `Read`**，否则会报错中断流程。

---

## 12. 常见需求快速指引

| 需求 / 问题 | 去哪改 | 关键注意点 |
|---|---|---|
| 首页左上角大标题又变了/换文案 | `apk_decoded/smali/n74.smali` 的 **`n74.a`**（`iget-object v1, v0, Lml5;->a` 后的 `const-string v1, "MelodyMusic"`） | 不是 `n74.M`！改后用 `DexMethodCheck mod23_xx.apk "Ln74;" a "Lml5;"` 验证 |
| 关于页品牌名 / 版本号前缀 | `qm2.smali`、`v13.smali`、`xo.smali`、`hk6.smali`、`gk6.smali:1090` | 保持 Manifest `android:label="QQ音乐"` 不动；别改 `pb6` JSON app 键和 `gk6:1109` map 键 |
| GitHub 链接换仓库地址 | `t13.smali` 显示文本 + `pn1.smali` 对应 URL | 别动 `jsososo`、`NeteaseCloudMusicApiEnhanced`、`ColdP/AuraPlayer` 三个链接 |
| 其它零星页面还显示 AliveSmusic | 对照第 5.3 节残留表定位到 `lp/zu2/io2/pz4/t62` 对应行 | 内部 key（`d9`、`o14`、`pb6` JSON 字段）绝不能改；`assets/NOTICE` 署名保留 |
| 统计页文案/百分比/tab 模糊不生效 | `ReportPatch.java`（`registerController`/`applySafe`/`cleanStatsInternal`） | **禁止改 `ReportUi*.smali`**；若新入口仍不生效，查它的入口是否也走了 `createRouteController`/`createInlineController` 而未触发钩子，在非保护宿主补 `registerController` |
| 海报内容、配色、品牌字、保存目录 | `ReportPoster.java`（`collectData`/`buildLabelsAndPersona`/`buildPoster`/`saveToAlbum`） | 相册路径改的话要同步改 `saveToAlbum` 和 Toast 提示；网络头像必须带 Referer `y.qq.com` |
| 一镜展开某页面不支持/误触发 | `SeamlessPlus.java`（`EXTRA_ROUTES`、`isExpandedFeatureRoute`） | 卡片必须原生写入了 `z56.c` 锚点矩形，否则原生安全回退经典转场；别改 `zy.smali` |
| 一镜压暗渐入快慢、弹簧回弹 | `ia6.smali`（`0x3f19999a` 0.60f 终点）、`x56.smali`（`0x3f7ae148` 0.98f 阻尼） | 替换 float hex 前确认全文件唯一 |
| 可视化颜色/粗细/间距/振幅/样式 | `AuraViz.java` 的 `computeAllBands` 与 `draw*` | 别动 `qh5.Q` 的 `tagQ` 挂钩位置；别给锚点加时间过期；别恢复振幅滑块 |
| 可视化不显示排障 | 先 `cat aura_viz_debug.txt` 看 `tag0 ms` 与 `bandA` | `acceptedLabel` 为空属正常；区分窗口坐标与屏幕坐标 |
| 歌词样式外观/新增样式 | `LyricStyleFx.java` + `LyricStyleMenu.java`（同步加 `NAMES`） | 保持整行 `drawTextRun` + 裁剪方案，SharedPreferences mode 键兼容 |
| 毛玻璃参数/圆角 | 优先非保护 Java 里反射改 `blurDp`/`setBlurDp` 或在调用方改参数 | 不改 `NativeGlassView`、`LiquidGlassTabs`（保护文件） |

---

## 13. 配套源码包 `handover_mod23_20_sources.zip` 内容索引

解压后可对照本文件直接使用：

```
handover_mod23_20_sources.zip
├── HANDOVER_mod23_20.md              # 本交接文档完整副本
├── README_FIRST.txt                  # 解压后快速上手 20 行说明
├── patch_src/                        # 26 个 Java 源码 + 2 个编译期 stub（原目录结构）
├── analysis/                         # build_mod.py、apply_diag_hooks.py（警告勿运行主函数）、
│                                     # apply_mod23_1..20 等全部 apply_*.py 补丁脚本、verify_build.py 一键校验脚本
├── signing/                          # AliveSmusic_debug.keystore、SignApk.java、CertCheck.java、VerifyInfo.java、
│                                     # classes_java8/（Java8 编译的 SignApk.class / CertCheck.class，可直接用 java 8 跑）、
│                                     # keystore_info.txt（SHA1/SHA256/有效期/DN/常用命令）
├── verify_tools/                     # DexMethodCheck.java + classes_java8/DexMethodCheck.class（方法级指令检查）
├── baseline_protected/               # 20 个受保护 smali 的 mod13 原始基线副本（便携备份，也可当校验基准）
├── smali_diffs/                      # changed_smali_vs_mod13.txt（68 个相对 mod13 有差异的 smali 清单）+
│                                     # all_changed_smali_vs_mod13.diff（这 68 个文件的统一 unified diff，含全部 smali 钩子上下文）
├── key_sources_snapshot/             # mod23_16~20 涉及的小体积 smali 完整快照（sw/vx/ia6/x56/t13/pn1 等）、
│                                     # n74_M_and_a_methods.txt（n74.M 与 n74.a 完整方法反汇编源码）、
│                                     # 三处统计入口宿主 smali 完整副本、AndroidManifest.xml
└── dev_logs/                         # .workbuddy/memory/2026-12-27.md 与 2026-12-28.md 历史逐轮排障流水日志
```

> 外部二进制工具（`apktool.jar` ~20MB、`apksig.jar`、`r8-java8.jar`、`android.jar`）体积较大未塞进 zip；路径与版本已在第 2、3 节写明，原工作机上全部现成。在新机器上复建时，把 zip 里 `patch_src/`、`analysis/` 按目录合入解包后的 `apk_decoded/` 同级，放好 `tools/` 里的 `apktool.jar`、`apksig.jar`、`r8-java8.jar` 与 keystore，并按新机器实际路径修改 `analysis/apply_diag_hooks.py` 顶部的 `JAVA8` / `ANDROID_JAR` 常量即可构建。

---

*祝接手顺利。本项目的核心经验是：先在非保护宿主找到真实的运行时分支（路由/内嵌/皮肤分支），用反射在非保护 Java 层做修改；改 smali 后一定用 dexlib2 验证最终 APK 的方法指令，再装机。*
