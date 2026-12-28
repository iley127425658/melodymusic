# AliveSmusic（QQ 音乐定制魔改版）mod23_15 开发者 / AI 交接文档

> 编写时间：2026-12-28（对应真机已安装版本 `mod23_15`，`lastUpdateTime=2026-12-28 16:36:38`）
> 适用对象：接手修改本应用的其他开发人员或大模型 AI。
> 配套源码包：同目录 `handover_mod23_15_sources.zip`（含 `patch_src/` 全部源码、构建/补丁脚本与签名源码）。

---

## 0. 一页速览（先读这 30 行再动手）

- **包名**：`com.tencent.qqmusic`（AliveSmusic V3.9.6，基于 QQ 音乐二次开发，内置 TFLite / MSS 跟唱等模块，`versionName=V3.9.6-qq`，`versionCode=3000206`，`minSdk=33`，`targetSdk=37`）。
- **工作根目录**：`D:/iyaee/Documents/WorkBuddy/2026-12-27-15-24-41`（下文所有相对路径均以此为根）。
- **修改方式**：**Smali 反编译树直改（`apk_decoded/`） + Java 源码补丁（`patch_src/src/aurabuyfix/` 经 javac + D8 编成 `classes3.dex` 注入）**。
- **改 Java 的固定流程**（详见第 4 节）：
  ```python
  import sys; sys.path.insert(0, 'analysis')
  import apply_diag_hooks, build_mod
  apply_diag_hooks.compile_java()              # 只做 javac + D8，安全
  build_mod.main('mod23_16.apk')               # apktool b + 注入 classes3.dex + 签名
  ```
  之后复制到根目录或直接 `adb -s 3B162800GX700000 install -r build_mod/mod23_16.apk`。
- **签名**：keystore `tools/AliveSmusic_debug.keystore`（PKCS12 格式），alias `androiddebugkey`，storepass/keypass 均为 `android`。证书 SHA1 必须为 **`CDAE983BA2F9415BD516E0142921D02C72CDA08D`**，否则覆盖安装失败。
- **五条绝对不能踩的红线**：
  1. **严禁直接运行 `python analysis/apply_diag_hooks.py`**（`__main__` 会调用 `apply_diag_smali()` 往 `v50/xw0/b55/tk3` 注入 `Laurabuyfix/PLDiag;` 调用，而 **`PLDiag` 类在当前 APK 和 patch_src 中都已不存在**，注入后必 `NoClassDefFoundError` 崩溃）。**只允许 `import apply_diag_hooks; apply_diag_hooks.compile_java()`。**
  2. **20 个保护 smali 文件严禁改动**（清单与校验脚本见第 5 节），不要重定义受保护类，不要让 `CRef` 进入 `classes3.dex` 的 `class_defs`。
  3. **严禁触控模拟、`am start`、`uiautomator`**。允许的 ADB 操作仅限：`adb -s 3B162800GX700000 install -r ...` 和只读诊断（`logcat`、`dumpsys`、读取外部 files 下诊断标记文件）。
  4. **不要全量扫描数万 smali 文件**，只针对具体类名/方法/字符串做定向查询；构建同步前台执行并设置充足 `timeout`（600000ms），不留后台构建进程。
  5. Git Bash 下执行 `adb shell` 带 `/sdcard/...` 绝对路径会被自动转成 Windows 路径（报 `D:/LenovoSoftstore/.../sdcard/...`），必须加 **`MSYS_NO_PATHCONV=1`** 前缀。

---

## 1. 当前版本实现了哪些功能

- **音频可视化 `AuraViz`**（播放页进度条外侧律动，mod23_15 最新）：
  - 2 个显示位置（进度条上方 / 进度条上下）、3 种渲染配色（封面魔法色 / 翡翠流光 / 纯白净透）、4 种差异明显的样式（圆角柱律动 / 丝绸流光带 / 跳跃光点阵 / LED方格频谱）。
  - 移除设置页振幅滑块，固定振幅增益 `1.32f`；贴轨道起始（0dp 间隙），硬裁剪不遮挡原生文字与按钮。
- **歌词样式 `LyricStyleFx` + `LyricStyleMenu`**：默认原生逐字 + 4 种自定义效果（纯净渐变卡拉 OK / 逐字弹性跃动 / 柔光呼吸晕染 / 流光掠影（当前句）），按 StaticLayout 整行 `drawTextRun` + 水平裁剪实现。
- **听歌统计页修正 `ReportPatch`**：footer 固定显示“基于本音乐的听歌流派统计”；`cleanStats` 去掉 `Other` 并用最大余数法把百分比归一到 100%；顶部 tab 统一模糊（20dp）；用常驻 `OnPreDrawListener` 保证重组后不被原生覆盖。
- **播放进度 `ProgressPolish` / 早期 `AuraProgress`**：进度解析与拖动优化、进度条样式选择。
- **专辑/艺术家页 `ArtistAlbumFx` + `ArtistAlbumMenu`**：大封面特效、入场/退场、统计隐藏、简介与发行信息过滤、附加字段。
- **列表与交互**：`SwipeNext`（滑动切歌）、`FavLib`/`LikePl`/`MyPageTabs`（歌单/收藏/我的页 tab）、`ArtFx`/`MotionGuard`（列表入场动效）、`HeartbeatLoader`/`HeartbeatSkeletonView`（心跳骨架屏）、`HomeRefresh`/`RefreshSpin`（下拉刷新）、`MssSingBridge`/`SingCapsuleUi`/`SingUiFix`（MSS 人声消除/跟唱胶囊）、`SpeedCapsule`（倍速胶囊）。
- **全局 UI 体系**：`DesignTokens`（主题/圆角/模糊/字重令牌）、`LiquidGlassTabs`、`TopBlur`、`NativeGlassView` 等毛玻璃组件（属保护文件，勿直接改）。
- **网络/稳定性**：`NetMeter` 流量统计、`MixFix`/`StreamCacheKey`/`StreamHeadProbe` 播放流修复、`StartupGuard` 启动步骤与崩溃日志守护、`PlaylistLoadGuard` 歌单加载保护、`KugouSync` 酷狗同步失败处理。

---

## 2. 目录与文件地图

| 路径 | 作用 | 备注 |
|---|---|---|
| `apk_decoded/` | **当前构建用反编译工作树**（apktool 2.9.3 解包） | `build_mod` 直接对它执行 `apktool b`；改 smali 就是改这里 |
| `apk_decoded/smali/` | 主 dex（`classes.dex`）源码，主要是原版混淆 QQ 音乐类 | 所有 smali 钩子（`qh5`、`j14`、`ht`、`hv4` 等）在这里 |
| `apk_decoded/smali_classes2/aurabuyfix/` | `classes2.dex` 内的早期补丁类（约 437 个 `.smali`，来自 mod1–16） | 含真实的 `CRef.smali`、`AudioViz.smali`、`ReportUi.smali` 等 |
| `patch_src/src/aurabuyfix/` | **新版 Java 补丁源码（25 个 `.java` 文件）** | 被编译为 `classes3.dex`，与 `smali_classes2` 类名**零重叠** |
| `patch_src/stubs/aurabuyfix/` | `CRef.java`、`HomeRecSkeleton.java` **编译期桩类** | 只给 javac 用，**绝不进入 D8 输入**，运行时由 `classes2.dex` 提供真身 |
| `patch_build/` | `compile_java()` 的输出目录（`stub_classes`/`classes`/`dex/classes.dex`） | 每次 `compile_java()` 会清空重建 |
| `analysis/build_mod.py` | 打包脚本：`apktool b` → zip 注入 `classes3.dex` → `SignApk` 签名 | 入口 `main(out_name)`，产物在 `build_mod/` |
| `analysis/apply_diag_hooks.py` | 只准用它的 **`compile_java()`** 函数 | **严禁调用/运行 `apply_diag_smali()`**（注入不存在的 `PLDiag`） |
| `analysis/apply_mod23_*.py` | 各轮 smali 补丁脚本（幂等写法可参考） | mod23_14 恢复了当前 `qh5.Q` 的 `tagQ` 挂钩 |
| `build_mod/` | 历史各版本 APK 与最新 `unsigned_apktool.apk`/`mod23_15.apk` | `AliveSmusic_V3.9.6-mod23_7.apk` 等可反编译对比历史实现 |
| `patch_backup/` | 历次改动前的 smali/Java 备份（如 `mod23_13_before/`） | 回滚前先看这里的原始文件 |
| `analysis_tmp/mod13_dec/` | **干净基线**：`mod13.apk` 的完整反编译 | 校验 20 个保护文件的基准（CRLF 归一比对） |
| `tools/` | `apktool.jar`、`r8-java8.jar`、`apksig.jar`、`AliveSmusic_debug.keystore`、`signcli/`（`SignApk.java`） | `tools/jadx/` 内有 jadx 1.4.7 可用于反编译参考 |
| 根目录 `mod23_*.apk` | 各轮交付给用户的安装包副本 | 当前最新根目录副本为 `mod23_15.apk`（34.16 MB） |
| `.workbuddy/memory/2026-12-28.md` | 各轮改动排障流水日志 | 想查某轮为什么改，先搜这里 |

**外部工具链路径**（已硬编码在 `analysis/apply_diag_hooks.py` 中）：
- Java 8 JDK：`C:\Program Files\Java\jdk1.8.0_321\bin`（`javac.exe`、`java.exe` 均取自这里）
- Android SDK `android.jar`：`D:/iyaee/Documents/harness/tools/android-sdk/platforms/android-35/android.jar`
- 系统 `java`（运行 apktool / apksig）：`PATH` 中的 `java`（构建脚本直接用 `'java'`）

---

## 3. DEX 三层架构与 `CRef` 桥接（理解本项目的钥匙）

最终 APK 有 **3 个 dex**（已用 zip 核实 `['classes.dex', 'classes2.dex', 'classes3.dex']`）：

```
classes.dex   <- apktool 编译 apk_decoded/smali/（原版 QQ 音乐主代码 + 手工注入的 smali 钩子）
classes2.dex  <- apktool 编译 apk_decoded/smali_classes2/（含 aurabuyfix 早期 437 个 smali 类 + AndroidX 等）
classes3.dex  <- build_mod.py 在 zip 阶段强制注入 patch_build/dex/classes.dex（patch_src 25 个 Java 类的 D8 产物）
```

**为什么 `CRef` 需要 stub，且绝不能进 `classes3.dex`？**
- `CRef` 的真实字节码在 `classes2.dex`（`apk_decoded/smali_classes2/aurabuyfix/CRef.smali`）。
- `patch_src` 里的 Java 类要调用 `CRef`，javac 编译时需要一个类声明，所以用 `patch_src/stubs/aurabuyfix/CRef.java`（方法体全空）。
- `compile_java()` 编译 stub 到 `patch_build/stub_classes`，仅通过 `-cp stub_dir` 提供给 javac；跑 D8 时**只传入 `patch_build/classes` 下的 class**，因此 `stub_classes` 不会进 `classes3.dex`。
- **如果你把 `CRef` 的 class 塞进 `classes3.dex` 的 `class_defs`，会跟 `classes2.dex` 里的 `CRef` 类冲突或覆盖真实现**，所以每次构建后必须校验 `classes3` 的 `class_defs` 中没有 `CRef`（校验脚本见 4.3）。

**混淆类名速查（已实测确认）**：
- `Lyd2;` = Compose `Composer`
- `Lkf4;` = Compose `Modifier`（`.d(Lkf4;)` 为 `Modifier.then`）
- `Lnc2;` / `Llc2;` = Kotlin 函数/lambda 接口（`qr5.C` 接收 `nc2`）
- `Lnd3;` = Compose `LayoutCoordinates` 公开接口（`.r()` 返回 packed IntSize，`.m([F)V` 把矩阵变换到**窗口坐标**）
- `Lqr5;->C(Lkf4;Lnc2;)Lkf4;` = `Modifier.onGloballyPositioned`
- `Lu8;` = 页面根 View 类（`AuraViz.findCvView()` 向上找父容器时识别 `u8`）
- 查询陌生混淆类名/方法时，可用 jadx 单类反编译或 baksmali 查 `apk_decoded` 对应 `.smali` 的调用点。

**`CRef`（真实 `classes2.dex` 实现）提供的桥接方法**（`patch_src/stubs/aurabuyfix/CRef.java` 中声明的子集均可直接调用）：
`group(Composer, int key, Body)`（Composer 分组作用域）、`androidView(factory, modifier, updateCb, Composer, 0)`（在 Compose 中嵌入原生 Android `View`）、`remember`、`mutableState` / `stGet` / `stSet`、`f0`/`f1`/`f2`（把 `CRef.Cb0/1/2` 包装成混淆的 Kotlin Function0/1/2 接口实例，用于回调）、`fillMaxW(float)`/`fillMaxS(float)`/`hf4()`（常用 Modifier）、`cls(String)`（反射 Class）、`unit()`。

---

## 4. 签名、构建、校验、安装 SOP

### 4.1 签名参数（必须与手机已装签名一致）

- Keystore：`tools/AliveSmusic_debug.keystore`（PKCS12 格式，代码中用 `KeyStore.getInstance("PKCS12")` 加载）
- 别名：`androiddebugkey`
- 密码：storepass = `android`，keypass = `android`
- 证书 DER SHA1：`CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D`
- 签名工具：`tools/signcli/SignApk.java`（基于 `tools/apksig.jar` 的 `ApkSigner`），开启 V1/V2/V3 签名、`minSdkVersion=33`。
  - 实测输出 `VERIFIED=true v1=false v2=false v3=true` 是正常的：minSdk 33 时 Android 只使用 v3 方案校验，keytool 能读到证书指纹即正常。

### 4.2 一键构建命令（改完 `patch_src` 后）

在根目录执行（PowerShell / Git Bash 均可，建议 Git Bash）：

```bash
python -c "
import sys
sys.path.insert(0, 'analysis')
import apply_diag_hooks, build_mod
apply_diag_hooks.compile_java()
build_mod.main('mod23_16.apk')
"
```

`compile_java()` 内部步骤：
1. 用 Java8 `javac -source 1.8 -target 1.8 -bootclasspath android.jar` 编译两个 stub 到 `stub_classes`。
2. 编译 `patch_src/src/aurabuyfix/*.java`（`-cp stub_dir`）到 `patch_build/classes`。
3. 用 Java8 运行 `java -cp tools/r8-java8.jar com.android.tools.r8.D8 --min-api 33 --lib android.jar --output patch_build/dex <所有非stub class路径>` 生成 `patch_build/dex/classes.dex`。

`build_mod.main(name)` 内部步骤：
1. `java -jar tools/apktool.jar b -o build_mod/unsigned_apktool.apk apk_decoded`（自动重打包改动过的 `smali/` 与 `smali_classes2/` 为 `classes.dex`、`classes2.dex`）。
2. 以 `zipfile` 重写整个 APK（保留原压缩方式与元数据），跳过旧 `classes3.dex`，写入新的 `classes3.dex` 为 `unsigned_merged.apk`。
3. 调用 `java -cp tools/apksig.jar;tools/signcli SignApk <ks> android androiddebugkey android unsigned_merged.apk build_mod/<name>`。

> **如果只改了 `apk_decoded/` 下的 smali（没改 Java）**，也建议跑一遍 `compile_java()`（很快），确保 `patch_build/dex/classes.dex` 存在且最新；`build_mod` 每次都会重新注入 `classes3.dex`。
> **smali 语法报错**：`apktool b` 返回非 0，stderr 会给出具体文件/行号与寄存器错误（最常见是普通 `invoke-*` 用了 `v16+` 寄存器）。

### 4.3 构建后必跑校验脚本（证书 + CRef + 20 保护文件）

20 个保护文件范围：`smali/{qqbuy,ut2,wm3,zy}.smali` 4 个，加 `smali_classes2/aurabuyfix/` 下 16 个早期 UI 类（`LiquidGlassTabs`、`NativeGlassView`、`ReportUi`/`ReportUi$Controller`、`TopBlur`、`AuraUiKit`/`ShimmerView`、`BuyOverlay`、`BackArrowView`、`BuyGlassNativeHeader$HeaderCtl`、`FavLibView`、`LikePlView` 等 mod14–16 改过、后恢复为 mod13 基线的 UI smali 及其内部类）。下面的脚本比 20 个更严格（覆盖这 11 个前缀的全部 98 个家族文件），实测当前全部通过：

```python
import zipfile, subprocess, struct, os

apk = 'build_mod/mod23_16.apk'  # 改成你的构建产物

# 1. 证书 SHA1
kt = r'C:\Program Files\Java\jdk1.8.0_321\bin\keytool.exe'
r = subprocess.run([kt, '-printcert', '-jarfile', apk], capture_output=True, text=True, errors='replace')
shas = [l for l in r.stdout.splitlines() if 'SHA1' in l]
assert shas and 'CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D' in shas[0], shas
print('SHA1 OK:', shas[0].strip())

# 2. classes3.dex class_defs 不含 CRef
with zipfile.ZipFile(apk) as z:
    dex = z.read('classes3.dex')
s_off = struct.unpack_from('<I', dex, 60)[0]   # string_ids_off (header offset 0x3C)
t_off = struct.unpack_from('<I', dex, 68)[0]   # type_ids_off (0x44)
c_sz, c_off = struct.unpack_from('<II', dex, 96)  # class_defs_size / off (0x60)
def rstr(i):
    p = struct.unpack_from('<I', dex, s_off + i*4)[0]
    while dex[p] & 0x80: p += 1
    p += 1
    return dex[p:dex.index(b'\x00', p)].decode('utf-8')
for i in range(c_sz):
    ci = struct.unpack_from('<I', dex, c_off + i*32)[0]
    si = struct.unpack_from('<I', dex, t_off + ci*4)[0]
    assert 'CRef' not in rstr(si), 'CRef leaked into classes3!'
print('CRef check OK')

# 3. 保护文件 CRLF 归一比对 mod13 基线
smali_dir = 'apk_decoded/smali'
aur_dir = 'apk_decoded/smali_classes2/aurabuyfix'
files = [os.path.join(smali_dir, n + '.smali') for n in ('qqbuy', 'ut2', 'zy', 'wm3')]
prefixes = ('ShimmerView', 'AuraUiKit', 'TopBlur', 'LiquidGlassTabs', 'NativeGlassView', 'BuyOverlay',
            'BackArrowView', 'BuyGlassNativeHeader$HeaderCtl', 'ReportUi', 'FavLibView', 'LikePlView')
sel = sorted(os.path.join(aur_dir, f) for f in os.listdir(aur_dir) if f.endswith('.smali') and f.startswith(prefixes))
for p in files + sel:
    b = os.path.join('analysis_tmp/mod13_dec', os.path.relpath(p, 'apk_decoded'))
    if not os.path.exists(b): continue
    a = open(p, 'rb').read().replace(b'\r\n', b'\n')
    c = open(b, 'rb').read().replace(b'\r\n', b'\n')
    assert a == c, 'Protected file modified: ' + p
print('Protected files OK')
```

### 4.4 安装与设备限制

```bash
adb -s 3B162800GX700000 install -r build_mod/mod23_16.apk
adb -s 3B162800GX700000 shell dumpsys package com.tencent.qqmusic | grep lastUpdateTime
```
- 覆盖安装后 App 进程会被系统杀掉，需用户手动重新打开进入播放页（**不要**用 `am start` 拉起）。
- 禁止触控模拟、UIAutomator、截图点按注入；调试靠代码里的标记文件和只读 `adb shell cat`。
- 备份习惯：改 smali 前先 `cp` 到 `patch_backup/<版本>_before/`；Java 文件也可备份，方便快速回滚（`build_mod/` 保留了历史全部 APK）。

---

## 5. `patch_src/src/aurabuyfix/` 25 个 Java 类速查

这些类编译进 `classes3.dex`，通过 `apk_decoded/smali/` 里的 `invoke-static` 挂钩被原生混淆代码调用（Java 类内部再通过 `CRef` 反射回调 Compose）。

| 分组 | 文件（行数约） | 职责与对外入口 | 主要 smali 挂钩位置（已核实） |
|---|---|---|---|
| **音频可视化** | `AuraViz.java`（~1530） | 可视化总控 + `VizView` + 4 样式 + 设置页下拉。入口 `render(Composer)`、`renderSettings(Object)`、`onPcm(sink, ByteBuffer)`、`tagQ/V/W/P/S` | `ge5.d` → `render`；`hv4.d` → `renderSettings`；`ht.c` → `onPcm`；`qh5.Q` / `qh5.f` → 5 个 `tag*`（详见第 6 节） |
| **歌词效果** | `LyricStyleFx.java`（481） | 4 种自定义歌词绘制（StaticLayout 整行 `drawTextRun` + 水平裁剪），`readMode/saveMode/onWordDraw` | `j14.a(Canvas, Liy3, ...)` → `onWordDraw` |
| | `LyricStyleMenu.java`（63） | 歌词样式选择菜单注入（`NAMES` 共 5 项：默认 + 4 自定义） | `n24.b` → `append` |
| **统计页** | `ReportPatch.java`（366） | 常驻 `OnPreDrawListener`：footer 文案改为“基于本音乐的听歌流派统计”、20dp tab 模糊、`cleanStats` 去 Other 最大余数法归一 | 早期 `ReportUi`/`ReportInline`（`ar0` 等）配合触发 `schedule()` |
| **进度条** | `ProgressPolish.java`（106） | 进度解析与拖动平滑，`resolveProgress(float, Object)` | `nm2.e(...)` → `resolveProgress` |
| **专辑艺术家** | `ArtistAlbumFx.java`（942）、`ArtistAlbumMenu.java`（88） | 大封面特效进出、页面埋点、附加字段/简介/发行行过滤、菜单项追加 | `km0`（`onArtistPage`/`onAlbumPage`/`enterBigCover` 等）、`gk0`/`rk0`/`vk0`/`rl` |
| **列表与滑动切歌** | `SwipeNext.java`（459） | 播放列表左右滑动切歌手势包装 `wrap` | `tk3.p` → `wrap` |
| **设计令牌** | `DesignTokens.java`（1016） | 统一圆角/模糊/间距/字号/深浅色配色令牌，`onTheme(xz0)` 拦截主题对象 | `xz0` 构造器 → `onTheme`；`zy.o` → 外层顶栏跳过判断 |
| **玻璃与画布保护** | `GlassSafety.java`（153）、`CanvasSafe.java`（75） | 毛玻璃异常兜底、位图绘制尺寸/硬件加速安全包装 | `y7.d`/`y7.q` → `CanvasSafe.drawBitmapRect/XY` |
| **骨架屏/加载** | `HeartbeatLoader.java`、`HeartbeatSkeletonView.java`、`HeartbeatLoadingView.java`、`HbRowFx.java` | 心跳风格骨架屏与加载动画、行入场动效 | `fk0.d`/`ph.d` → `HeartbeatLoader.render`；`hu0` → `HbRowFx.enter/exit` |
| **稳定性守护** | `StartupGuard.java`（156）、`PlaylistLoadGuard.java`（96）、`ArtFxGuard.java`（29）、`KeyCache.java`（53） | 启动阶段打点、崩溃日志落盘、歌单加载拦截保护、密钥缓存 | `StartupGuard.writeMarker/logHookError` 被 `n24`/`j14` 等异常处调用；`v50.Z3` → `PlaylistLoadGuard.allowZ3` |
| **UI 与面板** | `AuraPanelUi.java`（296）、`LikePlNativeOpener.java`（148） | 通用 Compose 面板组件（下拉选择 `addChoice` 等）、原生歌单页拉起 | 被其他 Java 类调用（如 `LyricStyleMenu`、`ArtistAlbumMenu`） |
| **播放流** | `MixPreload.java`、`MixPace.java`、`MixLog.java` | 预读帧数、节奏与混音日志 | `pv.c0` → `MixPreload.extraFrames`；`qc.run` → `MixLog.append` |

**`smali_classes2/aurabuyfix/` 下的早期类（没有 `.java` 源，改它们就是直接改 `.smali`）**：
`CRef`、`AudioViz`（可视化总开关与封面取色源）、`AuraProgress`、`ReportUi`/`ReportInline`（20 个保护文件之一！改统计行为请改 `ReportPatch.java`，不要改 `ReportUi*`）、`LiquidGlassTabs`、`NativeGlassView`、`TopBlur`、`Bridge`、`AuraUiKit`、`CoverOverlay`、`ArtFx`、`LikePl`、`FavLib`、`RandomMode`、`MssSingBridge`、`NetMeter` 等。
> 混淆后缀 `.smali` 与无后缀目录同名文件（如 `mytabclick`、`qqrec`）说明：部分历史 smali 文件不是以标准类名命名（通过 hook 注入的独立 lambda 类），改 `apk_decoded/smali/` 顶层文件前先看 `.class` 声明。

---

## 6. 深度专题：音频可视化 `AuraViz`（mod23_15 现状与排障经验）

这是最近 15 轮迭代的重点区域，坑最多，接手前请务必读完这一节。

### 6.1 开关、配置持久化与 UI 挂载

- **总开关**：`AuraViz.isOn()` 优先通过反射调用 **`aurabuyfix.AudioViz.isOn()`** 和 `AudioViz.isOnFast()`（位于 `smali_classes2/aurabuyfix/AudioViz.smali`）。也就是说设置页里“音频可视化”的总开关状态存在 `AudioViz` 自己的 SharedPreferences 里，键为 `enabled`（兜底逻辑才读 `aura_audio_viz`）。`isOnFast()` 在 `onDraw` 和 `onPcm` 中每帧调用，若开关关闭直接 `return`，`VizView` 不再重绘。
- **`AuraViz` 自身的 SharedPreferences**：文件名 **`aura_audio_viz`**：
  - `pos_mode`（`KEY_POS`）：`0=进度条上方`（只画 `bandA`），`1=进度条上下`（画 `bandA`+`bandB`）。对应 `POS_NAMES`。
  - `render_mode`（`KEY_RENDER`）：`0=封面魔法色`，`1=翡翠流光`，`2=纯白净透`。对应 `RENDER_NAMES`。
  - `style_mode`（`KEY_STYLE`）：`0=圆角柱律动`，`1=丝绸流光带`，`2=跳跃光点阵`，`3=LED方格频谱`。对应 `STYLE_NAMES`。
  - `amplitude_pct`（`KEY_AMP`）和 `sAmpState` 等字段还在代码里，但 **mod23_7 起已从 `renderSettingsInner` 移除振幅滑块**，`drawBand` 固定 `amp = 1.32f`。不要再把振幅滑块加回去（用户明确要求删掉）。
- **Compose 挂载链路**：`ge5.d(...)` 内调用 `AuraViz.render(composer)` → `CRef.group(composer, 1511456901, Body)` → `renderInner` → 检查 `isOn()` → 用 `CRef.androidView(...)` 把 `new VizView(context)` 嵌入 Now Playing 根 `Box`。
  - `buildModifier()` 用 `CRef.fillMaxS(1.0f)`（铺满）+ `BoxScope` 的 `TopStart` 对齐（通过反射 `if0.a` / `e5.j` 获取，失败兜底 `fillMaxW(1.0f)`）。`VizView` 本身透明背景、`dispatchTouchEvent`/`onTouchEvent` 返回 false（**完全不拦截点击**）。
  - 注意：`ge5` 在非全屏播放页容器（如底部迷你播放条附近）也可能被组合，此时 `VizView` 会短暂出现在其它位置（调试文件曾出现 `viewLoc=[46,2552]`），但因为拿不到 `tag0` 轨道锚点，`computeAllBands()` 会直接 return 不画任何图形。只要锚点判断可靠，这就是安全的。

### 6.2 PCM 采集与频谱计算

- **PCM 来源**：`ht.smali` 的 `c(IJLjava/nio/ByteBuffer;)Z` 方法内调用 `AuraViz.onPcm(sink, byteBuffer)`（同一处也调用了早期 `AudioViz.onPcm`，互不冲突）。
- `onPcm` 逻辑：
  - 先查 `isOnFast()`，非 `ByteBuffer` 或剩余字节 `<64` 跳过。
  - 通过 `sink` 的公有字段 `a`（`AudioTrack`）确认 `getPlayState() == PLAYSTATE_PLAYING`，未播放时不喂数据。
  - 从 `AudioTrack` 反射获取真实采样率 `sSampleRate` 与声道数 `sChannels`（也尝试读 `sink.b` 格式字段）。
  - 把 PCM 混单声道/浮点化写入 **4096 长度环形缓冲 `sPcmRing`**，并记录 `sLastPcmMs`（190ms 内有新 PCM 视为 `active`）。
- `stepAudio`：取最新 `FFT_N = 2048` 个样本去直流均值、乘 Hann 窗，调用自写的基 2 FFT `fft2048(float[] re, float[] im)`（预计算旋转因子与位反转表），映射成 **`NB = 48`** 个对数/频段能量数组，再经平滑得到 `smoothB`（平滑包络）、`envA`（瞬态包络）、`dispBands`（显示频段）供各样式 `sample()` 插值采样。断流时有衰减和呼吸保底，不会僵死在最高点。
- **封面魔法色**：`tickColors(dt)` 反射调用 `AudioViz.tickCoverColor()`，读取其私有静态字段 `sTargetColA`/`sTargetColB`，按 `dt*4` 插值平滑过渡到 `colA`/`colB`。`c0`/`c1` 是带约 50% 透明度（alpha 125–142）的版本，**供跳点/LED 等自行 `withAlpha` 覆盖透明度的样式使用**；圆角柱和流光带在 mod23_15 已不直接依赖 `c0/c1` 的低 alpha。

### 6.3 锚点系统（血泪经验集中区，改位置前必读）

`AuraViz` 通过给原生 Compose `Modifier` 拼接 `onGloballyPositioned` 来获取原生控件的真实位置，共 5 个槽位 `sAnchor[0..4]`：

| tag | Java 方法 | 当前 smali 注入位置（mod23_14/15） | 含义与实测窗口矩形（1256×2760 屏幕） |
|---|---|---|---|
| 0 | `tagQ(Object)` | **`apk_decoded/smali/qh5.smali` 第 5414 行附近，在 `qh5.Q` 内 `invoke-static/range {v0..v17}, Lqh5;->R(...)` 之前，作用于 `v12`** | **`qh5.R` 的外层容器 modifier（`R` 的 `p12` 参数）**，代表歌曲进度条区域。左右含少量内边距，故绘制时左右各内缩 3.75%。**这是唯一能让当前页面稳定显示的位置！** |
| 1 | `tagV(Object)` | `qh5.f` 内（约 42079 / 43063 / 44220 三处分支） | 实测 `win=[84,2007,1172,2338]`，播放控制区容器（用于限制下方 `bandB` 的最大高度，不盖按钮） |
| 2 | `tagW(Object)` | `qh5.f` 内（约 42201 / 43188 / 44352） | 实测 `win=[84,2395,1172,2541]`，音量行容器（当前 `computeAllBands` 未使用） |
| 3 | `tagP(Object)` | `qh5.f` 内（约 42350 / 43404 / 44539） | 实测 `win=[84,2541,1172,2727]`，音量下方区域（当前未使用） |
| 4 | `tagS(Object)` | `qh5.Q` 内（约 `qh5.smali:5806`） | 时间文本标签（如 `0:00`），实测 `win=[84,1881,169,1933]`，用于限制下方 `bandB` 不压时间文字 |

**`tagQ` 与 `tagV/W/P/S` 的关系**：
- `tagQ(Object mod)` 在 mod23_14 已恢复为 **`return wrapAnchorMod(0, mod);`**（纯函数，不带标签判断）。
- `wrapAnchorMod(tag, mod)` 用反射 `mOnGloballyPos = qr5.C(kf4, nc2)` 创建 `onGloballyPositioned` modifier，再通过 `mModThen.invoke(mod, gm)`（`Modifier.then`）拼到原 `mod` 后面，回调里调 `onAnchorPositioned(tag, coords)`。
- `onAnchorPositioned` 的实现（mod23_7 原样保留至今，已验证正确）：
  - 调 `nd3.r()` 拿 packed `IntSize`（`w = (int)(packed>>32)`，`h = (int)packed`），`w<=2 || h<=1` 直接跳过。
  - 调 `nd3.m(float[16])` 获取局部→**窗口坐标**的变换矩阵，把 `(0,0),(w,0),(0,h),(w,h)` 四个角变换后取 `min/max` 得 `[l, t, r, b]` 存入 `sAnchor[tag]`，更新 `sAnchorMs[tag]`。
  - **`sAnchorMs` 只用于判断“是否至少回调过一次”（`sAnchorMs[tag] > 0`），绝不能加 2 秒/5 秒过期判断！** Compose 的 `onGloballyPositioned` 只在布局尺寸/位置变化时才回调，播放中进度条布局不变时不会一直回调，设过期必导致可视化过一会儿就消失。
- `VizView.anchorInViz(tag, out)` 用 `getLocationInWindow(myLoc)` 做 `sAnchor[tag] - myLoc` 得到 `VizView` 本地坐标。**严禁改用 `View.transformMatrixToGlobal`**：那是屏幕全局坐标（含状态栏高度），而 `nd3.m` 是窗口坐标，两套坐标混用会产生纵向偏移，导致锚点越界检查失败而完全不画（mod23_8 踩过此坑）。

**为什么不要动 `tagQ` 的位置（mod23_9 ~ mod23_13 的失败教训）**：
- `qh5.o(F, String label, ...)` 和 `dk2.m(F, String label, ...)` 是**歌曲进度条与音量滑块共用**的内层轨道绘制函数，内部调 `Ld9;->b` 画轨道。
  - mod23_9 把 `tagQ` 挂到 `qh5.o` 内层 `v3` modifier 上 → 结果大量画到了**音量滑块**上方（用户截图指出“放到音量条上面了”）。
  - mod23_12 试图用 `setTrackLabel(p1)` + 标签过滤区分 `播放进度`/`seek_position` 与 `媒体音量` → 真机调试文件显示 `acceptedLabel` 永远为空，`ignoredLabel=媒体音量 ignoredCount=164`：**当前页面的歌曲进度条根本不会触发 `qh5.o` 里带播放进度标签的那次绘制调用**（`xl2.s` 走 `dk2.m` 或 `xl2.p` 分支，而实测 `xl2.p` 的 `d9.b` 行上挂的 `tagTrack` 连包装调用都发生 0 次，`acceptedLabel` 为空）。
  - 最终证明：**`qh5.Q` 调 `qh5.R` 时的外层参数 `v12` 是当前页面唯一稳定回调的歌曲进度条锚点**（mod23_7 就是靠它显示的）。如果你需要更窄的左右对齐，改 `computeAllBands` 里的 `insetX` 比例，**不要**再迁移 `tagQ` 的挂钩位置。

### 6.4 `computeAllBands` 几何规则（mod23_15）

- `tag0`（外层 `v12`）本地矩形 `[rL, rT, rR, rB]`，校验：`rW >= 0.4*viewW`、`rH` 在 `[3dp, 320dp]`、`rT > 0.2*viewH`、`rB < 0.98*viewH`，不满足则不画。
- `trackCy = rT + rH*0.5`，`trackHalf = min(4dp, rH*0.5)`（模拟中心画出的细轨道半厚）。
- 左右范围：`insetX = rW * 0.0375f`，`leftX = max(0, rL+insetX)`，`rightX = min(viewW, rR-insetX)`（消除外层容器比可见轨道宽导致的两侧各多一个点位）。
- **`bandA`（向上生长，`dir=-1`）**：基线 `topBase = trackCy - trackHalf`（贴轨道上边沿，0dp 间隙），最大高度 `topMaxH` = posMode==1 时 `52dp`、否则 `68dp`，`topLimit=0f`（顶端限制较宽）。裁剪区 `[baseY-maxH, baseY]`。
- **`bandB`（向下生长，`dir=+1`，仅 `sPosMode==1` 时画）**：基线 `botBase = trackCy + trackHalf`（贴轨道下边沿），`limitY` 取 `tag4`（时间标签）顶边和 `tag1`（控制区）顶边中大于 `trackCy` 的最小值，留 `1.2dp` 安全间距后 `botMaxH = min(42dp, limitY-botBase-1.2dp)`，若 `<2.5dp` 则置 0（防挤成一条线）。
- `drawBand` 对每个 Band 做 `c.clipRect` 硬裁剪，严格限制在轨道外侧增长区内，绝不侵入轨道本身、时间文字或播放按钮。

### 6.5 4 种样式（`style_mode`）在 mod23_15 的实现

| mode | 名称 | 绘制方法 | 视觉与实现要点 |
|---|---|---|---|
| 0 | 圆角柱律动 | `drawClassicQQ` | 28 根圆角柱，宽 `pitch*0.58`（3.0–6.8dp），弱邻域平滑（0.1/0.8/0.1）保留峰谷对比。mod23_15 改为高不透明度渐变 `ensureBandGrad(b, y0, y1, topC, botC)`：默认封面色根 `colA` 掺黑 16%（alpha 248）→ 尖 `colB` 掺白 10%（alpha 245）；绿模深绿 `#159A5B`→薄荷绿 `#5BF3B7`；白模高亮纯白。top/bot 颜色随 `b.dir` 自动翻转使尖端始终在最外侧。 |
| 1 | 丝绸流光带 | `drawFlowCurve` | mod23_15 完全重做：33 个采样点，两端 13% 用 `smooth01`（smoothstep）**自然收尖到 0**（消除旧版直立硬切边）。两条错位相位（相位差 ~1.1rad）的正弦涌浪 + 低频平滑频谱包络合成双层波带；垂直 3 段 `LinearGradient`（外尖亮 alpha~195 → 中段 110 → 基线 16）填充；`pathMain` 外加 4.5dp 柔光描边；最上层是一道随 `phase*0.22` 循环从左向右扫过的移动高光渐变描边（1.6dp）。曲线用 `buildOpenCurve` 中点二次贝塞尔平滑。 |
| 2 | 跳跃光点阵 | `drawBouncingDots` | 18 颗圆珠无连线，随频段能量上下跳动并改变半径（2.6–4.8dp 基础），每颗带 2.1 倍径向光晕、200 alpha 实心球体和左上高光点。 |
| 3 | LED方格频谱 | `drawLedMatrix` | 22 列分段方块按能量逐格点亮，未点亮格留暗色底纹，阶梯跳段效果。 |

### 6.6 可视化调试文件（不需要 logcat 也能看精确数值）

`AuraViz` 内置 `writeVizDebug`（每 1500ms 节流写一次），路径：
`/sdcard/Android/data/com.tencent.qqmusic/files/aura_viz_debug.txt`

读取命令（**必须加 `MSYS_NO_PATHCONV=1`**）：
```bash
MSYS_NO_PATHCONV=1 adb -s 3B162800GX700000 shell cat /sdcard/Android/data/com.tencent.qqmusic/files/aura_viz_debug.txt
```
字段含义：
- `ts`：System.currentTimeMillis 写入时间戳（与当前时间对比判断 App 是否活着、是否新版本）。
- `viewLoc` / `viewSize`：`VizView` 在窗口中的左上角坐标与自身宽高。
- `acceptedLabel` / `ignoredLabel` / `ignoredCount`：mod23_12/13 遗留的调试统计字段（mod23_14 起 `tagQ` 已恢复纯 wrapper，正常态为 `acceptedLabel` 空、`ignoredCount=0`，**属于正常现象**）。
- `tag0..tag4`：`ms` 为该锚点最近一次回调的 `uptimeMillis`（`ms=0` 表示从未回调过），`win` 为窗口坐标矩形 `[l,t,r,b]`。
- `bandA` / `bandB`：最近一次算出的 `l, r, baseY, maxH, dir`。**若 `tag0 ms>0` 但 `bandA maxH=0`，检查 `computeAllBands` 的几何过滤条件；若 `tag0 ms=0`，说明 `qh5.Q` 的 `tagQ` 没挂上或不在播放页。**

其它有用的设备诊断文件（同目录下）：
- `aura_boot_step.txt`：`StartupGuard.writeMarker` 写入的启动步骤打点（排查启动卡死/闪退看最后一步）。
- `aura_crash_last.txt`：历史未捕获异常堆栈（注意看文件修改时间，可能是旧崩溃，别被过期堆栈误导）。
- `plfix_trace.log`：歌单/播放列表历史诊断日志。
- 也可以用只读 `MSYS_NO_PATHCONV=1 adb -s 3B162800GX700000 logcat -d | grep -E "AuraViz|AndroidRuntime"` 查看 `AuraViz` 的 `Log.w(TAG, ...)` 警告（`tagQ`/`wrapAnchorMod`/`render`/`ensureAudioRefl` 异常都会静默或打 warning）。

---

## 7. 其它重要子系统的设计思路与修改入口

### 7.1 歌词样式（`LyricStyleFx` + `LyricStyleMenu`）
- 挂钩点：`j14.a(Landroid/graphics/Canvas;Liy3;Landroid/graphics/StaticLayout;...)`（原生逐字绘制方法）→ 调 `LyricStyleFx.onWordDraw(selfJ14, canvas, iy3Obj, layout, ...)`。
- `LyricStyleFx` 返回 `boolean`：自定义样式已消费绘制则返回 true 跳过原生绘制，否则走原生。4 种模式通过 StaticLayout 的 `getLineStart/getLineEnd` 取整行文本，用 `canvas.drawTextRun` + `clipRect` 水平裁剪实现卡拉 OK、按字素偏移量（逐字弹性）实现跃动、多重模糊/透明叠画实现呼吸晕染、移动裁剪窗口实现流光掠影。修改时**不要**再试图逐字符绘制（换行和对齐容易崩），当前“整行 `drawTextRun` + 裁剪”的方案是稳定基线。
- 菜单：`n24.b` → `LyricStyleMenu.append` 往歌词设置卡追加“样式效果”下拉（共 5 项：`默认（原生逐字）` + 4 个效果），选中后调 `LyricStyleFx.saveMode(index)`。

### 7.2 听歌统计页（`ReportPatch.java`）
- **20 个保护文件里的 `ReportUi*` 绝对不能改**！所有定制都在 `ReportPatch.java`：
  - `schedule()` 注册常驻 `OnPreDrawListener`（不用一次性 post，否则原生 Compose 重绘后又变回去）。
  - 把 footer 文案替换为 `基于本音乐的听歌流派统计`；顶部 tab 加统一模糊（20dp）。
  - `cleanStats(Object stats)` 删除 `Other` 项并用**最大余数法**重新分配整数百分比使总和严格为 100%。
  - 早期 `ReportData.compute` 返回的 `v1` 前插了 `cleanStats` 调用；统计卡通过 `ar0` → `ReportInline.renderInCard` 挂载。改文案/图表样式优先在 `ReportPatch` 里用 View 树查找 TextView/布局参数实现。

### 7.3 进度条样式与保护（`ProgressPolish` / `AuraProgress`）
- `nm2.e` → `ProgressPolish.resolveProgress(float candidate, Object dragState)` 处理进度值；`gv4` 与 `xd5` 调早期 `AuraProgress` 的 `onSelect`/`options`/`styleState`/`onDraw`。如果修改进度条绘制样式，注意 `qh5.o`/`dk2.m`/`xl2.p` 的层级关系，且**绝不能影响音量滑块**（音量走 `qh5.Z`/`dk2.o`/`rr.k`，标签为 `媒体音量`/`media_volume`）。

### 7.4 启动守护与异常排查（`StartupGuard.java`）
- 启动关键步骤会写 `aura_boot_step.txt`，`logHookError(Throwable)` 被多个高风险钩子（`j14` 歌词绘制、`n24` 菜单构建）catch 块调用——修改这些区域代码后若功能失效但没崩溃，优先去 `logcat` 或标记文件查是否进了 catch 兜底。

---

## 8. 历史踩坑与寄存器/smali 工程规范（AI 写 smali 必看）

1. **普通 `invoke-*` 只能用 `v0..v15`（或 4-bit 编码寄存器）**：`qh5.o`/`dk2.m` 里参数 `p1` 映射到 `v22`/`v34` 等高寄存器，直接写 `invoke-static {p1, v3}, ...` 会报 `register v22 out of range`。
   - 解决办法：优先用低局部寄存器（如 `v3`/`v5`/`v12`，先 `move-object/from16` 转移），或者用 `invoke-static/range {p1 .. p1}, ...` 先传给一个静态暂存方法，再用低寄存器调下一个方法。
2. **`p` 参数与局部变量命名**：在 smali 中寄存器号是**十进制**（`v16` 是十六进制还是十进制？smali 里写 `v10` 就是十进制 10，不要用 Python `int(x, 16)` 去解析！）。
3. **`Modifer.then` 拼接顺序**：`mModThen.invoke(mod, gm)` 是把我们的 `onGloballyPositioned` 拼在原生 modifier 链**后面**。它返回的是一个新的 `Modifier` 接口实例（类型仍是 `Lkf4`），赋回原 `v12`/`v7` 寄存器安全，后续按 `Lkf4` 使用即可。
4. **Windows 路径与行尾**：
   - Python 读 smali 用 `io.open(..., encoding='utf-8').read().replace('\r\n', '\n')`，写回时指定 `newline='\n'` 避免 CRLF 混入导致比对失败或 apktool 行为异常。
   - `glob.glob` 在 Windows 返回带反斜杠 `\` 的路径，拼接前注意 `.replace('\\', '/')` 或 `os.path.relpath`，避免拼出 `apk_decoded/apk_decoded/...`。
   - `Write` 工具覆盖已有文件前必须先 `Read`。
5. **apktool 与 jadx 用法**：
   - 单独反编译某个历史 APK 的 `classes.dex` 时，`java -jar tools/apktool.jar d -r -f out.zip` **要求输入是 zip/apk 格式**（直接把裸 `.dex` 传给 apktool 会抛 `ZipException`；先把 `classes.dex` 用 Python `zipfile` 打成 zip 再喂给 apktool，就会走 baksmali 输出 smali）。
   - jadx 路径 `tools/jadx/bin/jadx.bat`，在 Git Bash 里用 `cmd //c` 调用时类名含 `$` 内层类会被 shell/cmd 吃掉 `$`，建议用 Python `subprocess.run(['cmd','/c', ...])` 传列表参数，并加 `--show-bad-code` 以导出控制流复杂（如 `computeAllBands`）的方法体。内层类反编译输出在父类 `<OuterClass>.java` 文件里。
6. **保护文件不可重定义**：新增 Java 类放进 `patch_src/src/aurabuyfix/` 时，类名不能与 `smali_classes2/aurabuyfix/` 已有的类重名（虽然 `classes3` 在 dex 加载顺序上靠后，但同名类跨 dex 极易引起校验冲突或意外链接到旧类）。新增前先检查 `apk_decoded/smali_classes2/aurabuyfix/` 是否有同名 `.smali`。
7. **不要留后台任务**：所有构建/校验用前台同步执行，`timeout` 给足（构建一轮约 40–90 秒，设 600000ms）。

---

## 9. 常见需求快速指引

| 想改什么 | 去哪改 | 注意 |
|---|---|---|
| 可视化颜色、粗细、样式、振幅、间距 | `patch_src/src/aurabuyfix/AuraViz.java`（`draw*` 方法和 `computeAllBands`） | 别动 `qh5.Q` 的 `tagQ` 挂钩位置；别恢复振幅滑块；编译走 `compile_java` |
| 可视化显示位置微调 | `AuraViz.computeAllBands` 的 `insetX` / `trackHalf` / `topMaxH` | 先用调试文件 `tag0 win` 的真实值核对再改比例 |
| 可视化总开关默认状态 | `smali_classes2/aurabuyfix/AudioViz.smali` 的开关持久化 | `AudioViz` 不在 20 个保护名单内，但它是 `isOn()` 反射目标，改完需真机确认开关仍可用 |
| 歌词样式外观/增加第 5 种样式 | `LyricStyleFx.java` + `LyricStyleMenu.java`（`NAMES` 同步加项） | `readMode`/`saveMode` 的 SharedPreferences 键保持兼容 |
| 统计页文字/百分比/模糊 | `ReportPatch.java` | **禁止改 `ReportUi*.smali`**（保护文件） |
| 新增通用 Compose UI 卡片 | 新建 `XxxUi.java`（用 `CRef` API）+ 在目标 smali 找一个未保护的 Composable 插入 `invoke-static {composer}` | 新类名避开 `smali_classes2/aurabuyfix` 已有类；Composer 寄存器常 >15，注意用 `/range` |
| 全局圆角/模糊/主题色令牌 | `DesignTokens.java` | 保护文件里的 `LiquidGlassTabs` 等读的是编译期 smali 常量，改 `DesignTokens` 不会自动改到它们 |

---

*祝接手顺利。遇到任何“怎么改都不显示/位置不对”的问题，第一反应应是去读设备上的真实锚点矩形（`aura_viz_debug.txt`）和确认 smali 挂钩点在当前页面分支上真的被执行，而不是盲目继续叠加过滤条件。*
