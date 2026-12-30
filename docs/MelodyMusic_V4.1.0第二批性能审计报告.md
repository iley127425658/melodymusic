# MelodyMusic V4.1.0 第二批（桌面图标 / 包体瘦身 / 性能审计）交付与性能审计报告

> 本批对应方案《V4.0.3 第二批改动方案：图标切换 · 包体瘦身 · 性能审计》。方案标题中的「V4.0.3 第二批」按批次代号处理；因 V4.1.0 已作为上一正式版发布，本批安装包版本号沿用 **V4.1.0**（主版 `V4.1.0-qq`），`versionCode` 保持固定值 **3000206**，安装包文件名加 `-b2` 后缀用于本地区分。

## 0. 交付物与验证边界

### 0.1 本地交付物（未上传 GitHub，未覆盖旧正式包）

| 交付物 | 包名 / 应用名 | versionName / versionCode | 文件大小 | SHA-256 |
|---|---|---|---|---|
| `MelodyMusicV4.1.0-b2-qq.apk` | `com.tencent.qqmusic` / `QQ音乐` | `V4.1.0-qq` / `3000206` | 35,615,235 B（约 33.97 MiB） | `02aa883cf94206719508488d7a135e407cdf38eaedf94ee906fc1bdc178d2549` |
| `MelodyMusicV4.1.0-b2-coexist.apk` | `com.melodymusic` / `Melody Music` | `V4.1.0` / `3000206` | 35,615,235 B（约 33.97 MiB） | `602ee6656024f46ca3d374c27820d2a05ad48de212b5f9dd7667696d2eeb7999` |

- 两包均为同一 debug keystore **纯 v3 签名**（v1=false、v2=false、v3=true），证书 SHA-256 均为 `d953004aaae925b2f3117fa6823c2f0607a92a46b4a9b8bb65dc3ee4626b3b36`，支持同签名覆盖安装、不丢数据。
- 桌面原有 `MelodyMusicV4.1.0-qq.apk`（SHA-256 `3b0b37d7…c4616`）与 `MelodyMusicV4.1.0-coexist.apk`（SHA-256 `82479022…d1dd8`）保持原样未覆盖。
- 按你的要求，本批只本地交付：**没有执行任何 git push / GitHub Release / 官网改动**（此前临时同步用的临时 workflow 已清理）。

### 0.2 已完成的本地静态验证（双包均全绿）

1. **签名与对齐**：`apksigner verify --print-certs` 纯 v3 签名与证书指纹断言通过，`zipalign` 已对齐。
2. **DEX 完整性**：两包均为 6 个 DEX、共 10,659 个类定义、**跨 DEX 重复类 0**；本批修改/新增的 242 个方法引用经全量 `method_ids` 父类链核查 **真实缺失 0**（排除此前 `IntroDotsOpt` 方法名笔误后已复测通过）。
3. **Binary Manifest（`aapt dump xmltree`）**：`MainActivity` 保留 `exported=true` 与原有属性、**无 MAIN/LAUNCHER intent-filter**；`LauncherDefault`（`enabled=true`）与 `LauncherDark`（`enabled=false`）均声明 `exported=true`、`targetActivity=btm.m.auraplayer.MainActivity`、独立 `icon`/`roundIcon`（默认款 `0x7f0b0000`/`0x7f0b0001`、深色款 `0x7f0b0002`/`0x7f0b0003`）、label 各自包名对应（`QQ音乐` / `Melody Music`）及 MAIN+LAUNCHER 过滤器；且 `<activity-alias>` 均在目标 `<activity>` 之后声明（符合 Android 官方规范要求）。
   - 备注：用 `aapt` / `aapt2 dump badging` 查看时，`launchable-activity:` 一行不会出现——这是 `aapt` badging 工具只从 `<activity>` 节点提取该字段、不解析 `<activity-alias>` 的已知工具限制（Appium 等工具链官方文档亦专门提示此现象）。Android 系统运行时由 PackageManager 直接解析 binary XML 中的 `<activity-alias>` 注册启动器入口，不依赖 `aapt` 的 badging 报告。
4. **资源瘦身包内核验**：两包 `res/` 下 `.webp` 均为 40 张、`.png` 残留 **0**；`locales` 列表均精确为 `en, en-AU, en-CA, en-GB, en-IN, en-XC, ja, zh-CN, zh-HK, zh-TW`（删除语言 `fr/de/ar/ko/es/ru` 等均已不在包内），`resources.arsc` 含 `ic_launcher_dark` / `ic_launcher_background_dark` 资源名。
5. **未做项（严格按你的边界约束）**：遵守「今晚不用 ADB」要求，**全程未连接 ADB、未装机、未点击/启停手机应用、未截图录屏**，因此**未跑手机端 `dex2oat` MethodVerifier 门禁、未做真机运行验收**；性能项按方案 §3.1 定稿口径**不做量化跑分测试**，以代码层审计 + 你后续日常体感对照（基准：上游 AliveSmusic 官方 1.0.2 包）为准。

---

## 1. 第 1 部分：桌面图标切换（已落地）

### 1.1 实现内容

- **两套图标**：
  - 默认款：现有浅蓝渐变音符 + 白底（`@mipmap/ic_launcher` / `ic_launcher_round`）。
  - 深色款：`#1C1C1E` 深灰黑底 + 同一音符（`@mipmap/ic_launcher_dark` / `ic_launcher_round_dark`，`mipmap-anydpi` 自适应 XML 背景指向 `@drawable/ic_launcher_background_dark`、前景复用同一音符，另配 5 档 mipmap PNG，已随全局一并无损 WebP 化，资源名不变）。
- **Manifest 入口**：采用 `activity-alias` 标准切换方案，`MainActivity` 摘除 LAUNCHER filter，`LauncherDefault`（初始 `enabled=true`）与 `LauncherDark`（初始 `enabled=false`）分别指向它。主版 label 为 `QQ音乐`、共存版 label 为 `Melody Music`。
- **设置入口与原生风格**：在真实生效的设置渲染链（`UpstreamHub.renderSettings` → `UpstreamHubClean.render` → `renderGroupVisual`）的「外观与动效」组末尾新增宿主原生点击行 `h21.d`（标题「桌面图标」，副标题实时显示当前模式 `IconSwitch.summary()`），与现有设置项样式一致；弹窗复用树内 `NativeUi.showLightDialog`（浅色原生圆角弹窗 `#FFFBF9FF`，不用深色大卡/主题色高亮）。
- **三种模式与切换时机（`IconSwitch.java`）**：
  - `auto`（默认）：跟随系统暗色，但**只在「应用已退后台（不在前台）且当前未在播放音乐（`AudioManager.isMusicActive() == false`）」时**才真正执行组件启停切换，避免前台切图标导致 Activity 重建/闪断音乐。首次安装默认开启 `LauncherDefault`，不会在冷启动时强制改图标。
  - `default` / `dark`：手动固定模式。**手动切换前弹浅色原生确认框**，文案明确提示「切换后应用会被重新加载，正在播放的音乐会中断」，提供「取消 / 确认切换」按钮。
  - 切换实现顺序：先 `setComponentEnabledSetting(目标 alias, ENABLED, DONT_KILL_APP)` 启用目标，再禁用另一 alias，防止中间态两个入口同时消失；带 `DONT_KILL_APP` 标志尽量降低对运行中进程的直接强杀。
- **冷启动开销控制**：`AuraApplication.onCreate` 中 `IconSwitch.onAppCreate` 仅注册 `ComponentCallbacks2` 与 `ActivityLifecycleCallbacks`，**不在启动时读 prefs、不做 PackageManager IPC、不自动切图标**；评估只在前后台切换或系统配置变化回调时触发。
- **多语言/检索说明**：本批按方案只在「外观与动效」设置组加原生点击行，未伪造设置搜索索引路由项（避免搜索跳转路由与实际设置页内部路由不一致）。

---

## 2. 第 2 部分：包体瘦身（已落地，不损功能）

### 2.1 实测结果

脚本：`scripts/slim_resources.py`（已归档到本地仓库 `scripts/`，支持 `--root`/`--dry` 参数），执行报告：`slim_report.json`。

1. **语言目录精简**：
   - 本树 `res/` 下实际删除了 **76 个**非保留 `values-*` 语言目录（方案预估约 84 个，差异来自本二改树原始目录基数）。
   - 完整保留：`values`、`values-night`、`values-sw411dp` 及 `values-en`、`values-en-rAU`、`values-en-rCA`、`values-en-rGB`、`values-en-rIN`、`values-en-rXC`、`values-ja`（原树无 `values-ja-rJP`，已核实）、`values-zh-rCN`、`values-zh-rHK`、`values-zh-rTW`。
   - 未误删任何非语言限定目录（`values-night` / `values-sw411dp` 等均完好）；`drawable-*` 等非 `values-` 目录未动；`assets/languages/*.json`（应用内语言包）完全未动。
   - 打包后 `aapt` 实测 locales 只剩默认 + 上述 10 个语言区，精简在最终 APK 中确实生效。
2. **PNG 无损转 WebP**：
   - 转换 **40 张** `res/**/*.png`（原树 `*.9.png` 为 0，显式跳过 `.9.png` 的逻辑保留在脚本中）；转换后 `res/` 下 `.png` 残留 **0**、`.webp` 共 **40 张**（含新增的深色图标 mipmap 资源，XML 中 `@mipmap/ic_launcher_dark` 等资源名引用不变，`resources.arsc` 映射已验证）。
   - 原始 PNG 共 1,174,358 B → WebP 共 784,112 B（原始文件减少 390,246 B，约 33.2%）。
   - **像素级一致性校验**：用 Pillow 重新打开全部 40 张 `.webp` 与原 PNG 逐一对比，尺寸、RGBA 模式、alpha 通道完全一致，`alpha>0` 区域 RGB **100% 一致（0 张不一致）**。
   - **严格未动**：`.so` 原生库、tflite 模型、全部 `.dex`、`assets/` 目录及清单外非资源内容零改动。

### 2.2 最终 APK 体积变化

| 包 | 上版 V4.1.0 正式包 | 本批 `b2` 包 | 实际减少 | 降幅 |
|---|---|---|---|---|
| 主版 `qq` | 36,113,775 B | 35,615,235 B | **498,540 B（约 487 KB）** | **1.38%** |
| 共存版 `coexist` | 36,113,775 B | 35,615,235 B | **498,540 B（约 487 KB）** | **1.38%** |

- 实省约 487 KB，低于方案预估的 0.8–1.3 MB：原因是 WebP 原始体积收益（约 390 KB）叠加语言目录精简在 ZIP  deflate 与 `resources.arsc` 字符串池压缩后的净收益，以及新增深色图标自适应资源的小幅增量，压缩后部分抵消。全部大头（`.so`、模型、dex、`assets`）均按定稿保留未动。

### 2.3 方案 §2.5 验证清单核对

- [x] 删除目录数量与名称核对（76 个语言目录，保留清单内语言与 `values-night`/`values-sw411dp`）；
- [ ] 装机后中文/英文/日文系统语言下检查文字回退（留待起床真机验收，理论无崩溃风险：Android 对缺失 locale 资源自动回退默认 `values`；`assets/languages` 内应用内多语言 JSON 未动，应用内切换非系统 locale 也不受影响）；
- [ ] 装机后目视图标/封面/空态图与自适应图标显示（已做像素级一致性预校验，留待真机目视确认）；
- [x] 主版与共存版双包构建、包名/label/版本号/签名一致性静态核验通过（覆盖安装行为留待装机确认）；
- [x] 体积前后对比完成（见 §2.2）。

---

## 3. 第 3 部分：冷启动与四列表滑动性能审计报告

### 3.1 审计口径与风险分级

- **达标基准（方案定稿）**：同机型同场景下**不劣于上游 AliveSmusic 官方原版 1.0.2 APK**；不做量化基准跑分，方式为**代码层审计 + 日常使用体感验收**。
- **审计范围**：冷启动（`AuraApplication.onCreate`、`MainActivity.onCreate` / `onResume`、首屏加载链）+ 四个核心列表场景（**首页、收藏/喜欢页（含三平台合并网格与专辑页）、歌单详情、搜索页**）的 item 组合、行修饰符、`Modifier.draw*` / `Canvas` / `onDraw` 绘制路径、动画定时器与回调。
- **风险等级定义**：
  - **高**：落在每帧 `draw`/组合路径或高频（如 400ms 定时）主线程回调中，存在未缓存反射（`getMethod`/`getField`/`Class.forName`）、异常驱动查找、每次新建 Proxy 代理实例/大量 Paint 分配、主线程批量 JSON 解析或同步磁盘写盘（`commit()`），会随列表项数或歌词时长放大成卡顿/GC 尖峰。→ **本版必须处理掉**。
  - **中**：存在固定的小额反射查找或对象分配、但仅在低频交互（tab 切换、详情页头部组合）或带节流保护下发生，或处于组合入口但核心反射已被本次修复消除。→ 列观察项，给出后续建议，不在本版大改合并逻辑。
  - **低**：已做 Method/Field 缓存、仅轻量字段读写/一次 boolean 判断、O(1) 内存 map 查询，或在后台线程执行。→ 记录备案。

### 3.2 审计方法与注入面统计

1. **全量外部钩子扫描**：扫描宿主全部非自研 smali 对自研类（`aurabuyfix/` 约 872 类及根包自研类 `SearchLock`、`qqbridge`、`qqlyric` 等）的 `invoke-*` 调用，共定位 **324 处外部调用点、238 个不同目标方法**，并反向核查树内自研类对外暴露的绘制/列表/启动钩子。
2. **以当前构建树 smali 原文为准**：审计中对比发现，部分旧 Java 源码（如仓库旧版 `UniFav.java`、`IntroDots` 反编译片段）落后于当前二改树内实际 smali（缺少后期新增的 `platformOfKey`、`wrapAlbums` 等方法或 `drawOn` 片段），JADX 对个别混淆方法亦反编译不全。因此本批**所有结论均逐行核读 `dec_clean` 当前 smali 原文**；所有修复均采用「新增独立 Java 小工具类（javac → D8 → apktool d 出标准 smali）+ 将原私有方法体改为 5–8 行纯转发器或修改内部调用点」的最小侵入方式，**不使用旧 Java 源码整类覆盖**（唯一整类重编的是极小工具类 `HomePad`，重编前已逐一断言原有 4 个公开静态方法签名完全保留）。被改原始 smali 已全部备份。
3. **对照原版三问核查**：对每个注入点核对「上游 AliveSmusic 原版此处做什么 / 我们二改新增了什么 / 是否落入每帧、每行、每按键或冷启动主线程热路径」。

---

### 3.3 方案 §3.3 已核对情况表（原表逐项回填，含全部「待逐处核」项）

| 模块/注入点（方案原条目） | 实际位置（树内核实） | 频度 | 审计后风险 | 依据与结论 / 建议 |
|---|---|---|---|---|
| `PlayerMode.update` + `MemGuard.tickMemoryPressure` | `qh5.g`（播放页 composable）入口 | 每次播放页重组 | **低**（维持原判，已核实） | `ModelIdleGuard.ensureStarted()` 用 `AtomicBoolean` CAS 幂等，`MemGuard.ensureInit()` volatile 快速返回；每次仅 new 1 个极小的 `WeakReference(vm)`；`tickMemoryPressure` 有 **120 秒节流**，最多 2 分钟一次 `ActivityManager.getMemoryInfo` 系统调用，无每次分配/系统调用问题 |
| `AuraViz$VizView.onDraw`（`PlayerMode.isCover()`/`isShown()` 门控） | 频谱 View 绘制 | 每帧（仅封面态） | **低**（维持原判，已核实） | 方法首行即查开关与 `PlayerMode.isCover()`、`isShown()` 门控，非封面/不可见直接 `return-void`，不走 `postInvalidateOnAnimation`；门控判断无反射、无字符串拼接；内有 `lastFrameMs` 帧率节流 |
| `DesignTokens.onTheme/onDensity` | Compose 主题节点，每次组合 | 每次主题重组 | **低**（维持原判） | `onTheme` 实测仅 11 行，只存引用与 float；无反射链、无分配开销 |
| `TrafficSaver.onStreamUri` | `uu.smali`（`StreamHeadProbe` 调用点） | 每次取流请求前 | **低**（已核实并微调说明） | 调用点在 `uu.run()`（网络流探测**后台执行体线程**），**不在 UI draw/列表主线程**；方法尾部（第 451/464 行）含 1 处未缓存 `Class.forName` + `getMethod`（限容/回退探测分支），因不在主线程不造成界面卡顿，列低优先级可选缓存项 |
| 列表行注入类模块：`HbRowFx`、`ArtFxGuard`、`ProgressPolish`、`CapsulePress`、`ChartRoll`、`ListRow*` 等 | 各列表 item 组合 / 装饰 | 每行 / 每帧 | **低-中（详见 §3.5 观察项）** | 逐项核查：`ProgressPolish.resolveProgress`（`nm2.e`）`sGetValue` Method 已静态缓存、纯浮点平滑无 prefs/IO（低）；`ArtFx.staggerRow`（`ol0.i`/`tk3.p`，10 处调用点）与 `ArtFx.artworkFade` 非 burst 窗口或被 `HbRowFx.suppressing()` 抑制时直接返回原 modifier，burst 时最多 `ROW_MAX=20` 行跑动画且核心 Method（`mAlpha`/`mOffset`/`mStGet` 等）已缓存（低-中，仅 `artworkFade.readAlpha` 内 `getMethod("getValue")` 未复用缓存，见 §3.5）；动画不可见/非 burst 即停帧回调，无每帧 `requestLayout` 或全量 adapter 重建 |
| `LoginGuard` / `LoginHealth` / `MetaSync` / `SourceSync` / `PlaySession` / `AutoResume` / `TrafficGuard` | 启动与登录态相关 | 冷启动路径 | **高 → 已修复（LoginVault）+ 其余低-中** | 发现高风险：`LoginVault` 在冷启动 `onAppCreate` 恢复登录态及登录/捕获链共 **8 处 `SharedPreferences.Editor.commit()` 主线程同步 fsync 写盘**（本版已全部改为 `apply()`，见 §3.4-④）。其余：`PlaySession.onColdStart` 只读一次 `ps_pos_ms`/`ps_index`/`ps_paused_by_user` 等 prefs 后用 Handler `postDelayed` 延迟恢复，不同步联网播放（低）；`MixFix.onMainResume` 在 `MainActivity.onResume` 有 `test54_mix_enabled_once` 一次性 `apply` 守卫，仅 post 300ms/1800ms 两个轻量延迟任务（低-中） |
| 首页与收藏页的数据来源（`FavLib`、`LikePlNativeOpener`、`SourcePulse`、首页推荐卡） | 首屏初始化 / 收藏页组合 | 冷启动首屏 / 每行组合 | **高 → 已修复（HomePad / UniFav 系列）** | 发现多处首页/收藏组合热路径高风险：`HomePad` 每次组合未缓存反射与装箱、`UniFav` 每卡 `Proxy.newProxyInstance` 与角标每帧 `new Paint`/未缓存 `getMethod`（本版均已修复，见 §3.4-①②）。`FavLib.isQqSong` 内 `dj2TMethod` 与 `boolField`/`strField` 已走缓存助手（无 `getField`），剩余 `LikePl.contains` 为 O(1) `HashMap.containsKey` 内存查询（低-中，见 §3.5）。无每行 `SharedPreferences.getAll()`，prefs 写回仅迁移分支 `apply()` |
| `GhUpdater`（检查更新）/ `CheckUpdateUi`（弹窗） | 关于页/设置入口 | 仅点击触发 | **低**（维持原判，已核实） | 全树扫描宿主对 `GhUpdater` 的 `check`/`checkAsync` 自动调用为 **0**；`AuraApplication.onCreate` 未调 `checkAsync`，只有 `cachedNotes`/`fetchNativeJson` 与手动入口 `CheckUpdateUi`，冷启动不触发自动检查更新网络请求 |
| 本次新增：`UiTextScale`、`UpdateDownloader`、`IconSwitch` | — | 各自触发路径 | **低**（均已核实） | `UiTextScale.watch` 只挂在自研原生 View/弹窗 attach（`FavLibView`/`LikePlView` 等），不在四列表每行滚动项中；`UpdateDownloader` 只在点击更新下载时启动；`IconSwitch`（本批新增）`onAppCreate` 仅注册回调，零 prefs 读取、零 PM IPC，评估仅在前后台/配置变化时执行 |
| 本次新增：`SearchLock`（含聚合搜索锁定拦截） | `GlassDropdownPreference` 首行；聚合锁定挂 `v50.i(...)` | 设置下拉组合 / 搜索协程执行时 | **低**（维持原判并核实锁定路径） | `SearchLock.hideRow` 仅 7 行字符串比较，不在四列表 item 路径。另核方案「搜索 `onValueChange`」：`SearchLock.intercept` 虽挂在 `v50.i`，但全树 `Lv50;->i(` 的调用方只有 `q.smali` 与 `s.smali` 协程 resume 的 `.o(Object)`（**搜索执行协程**，非输入框逐按键 `onValueChange` 同步回调），且 `intercept` 内无 `getMethod`（`initRefl` 已缓存构造器），每次仅搜索触发时一次 `new Chain`/`new ArrayList`，搜索输入热路径无重计算 |

### 3.4 高风险清单（本版已全部处理，按严重度排序）

以下 5 组高风险项**均已在本次双包构建中修复并通过 DEX 引用完整性校验**。所有修复严格保证：**不改变 UI 外观、不改变角标颜色/尺寸/文字、不改变三平台合并/去重/排序规则（含「收藏专辑去重、不标来源」）、不改变喜欢页合并与一镜展开逻辑**。

#### ① 【高】歌词圆点绘制链触发播放队列每 400ms 主线程最多 500 条 JSON 全量重解析
- **位置与依据**：`PlaybackProbe.smali` 私有方法 `parseQueueAndCurrent(SharedPreferences)`。树内 smali 显示其在 `for (i=0; i<min(count,500); i++)` 循环中，对每个槽位执行 `"item." + i`（new `StringBuilder`）→ `prefs.getString` → 非空即 `new JSONObject(raw)` + `fromJson` + `new Track` 放入新建 `ArrayList`，随后在 `synchronized(cachedQueue)` 内整体替换静态列表，再 `new Track` 拷贝 15 个字段返回当前曲目。调用链上 `refresh(false)` 节流间隔为 `0x190`（**400ms**），而全屏歌词绘制 `IntroDots.drawOn`（`hi5.onDraw` 注入）每帧调 `PlaybackProbe.current()`（`current()` 内部触发刷新评估）——即**歌词显示期间主线程每 400ms 对整列最多 500 首歌做全量 JSON 解析与对象分配**，造成周期性 GC 与掉帧尖峰。上游原版无此队列快照轮询逻辑。
- **本版处置（加缓存/降重）**：`parseQueueAndCurrent` 方法体改为纯转发到新工具类 `PlaybackQueueOpt.parseQueue(SharedPreferences)`。内部缓存 `sKeys[500]`（`"item."+i` 只拼一次）、`sRaw[500]`（上次解析的 JSON 字符串引用）、`sTrack[500]`（对应的已解析 `Track` 实例）。每轮只调 `getString` 并做 `raw.equals(sRaw[i])` 内容比较，**未变化的槽位直接复用原 `Track` 对象**，只有内容变化的槽位才重新 `new JSONObject` 并用缓存 `Method` 调 `fromJson`；队列发布仍在原 `cachedQueue` 对象监视器锁下通过缓存 `Field` 写入 `volatile` 字段；当前曲目返回仍按原 smali 逐字段 `new Track` 拷贝 15 字段（对外行为与快照隔离语义完全一致）。稳态下 500 次 JSON 解析/轮降为 **0 次**。

#### ② 【高】收藏页三平台合并与角标：每次组合反射查找、每卡新建动态代理、每帧分配 Paint/FontMetrics
- **位置与依据**：`UniFav.smali`（注入收藏页网格 `le0.G` / `wrapGrid`、卡片角标修饰符 `badgeModifier` 与绘制 `drawBadge`）：
  - `fld`/`fieldAny`/`callNoArg`/`callBool` 被 `strFld`/`longFld`/`intFld`/`specialType`/`wrapAlbums`/`wrapGrid` 等大量卡片合并函数反复调用，内部无缓存 `getField`/`getDeclaredField`（且 `fieldAny` 先 `getField` 抛 `NoSuchFieldException` 异常再回退 declared，靠异常驱动查找），类名亦每次 `Class.forName`。
  - `UniFav.smali` 内另有 **9 处裸 `Class.getMethod`、14 处单参 `Class.forName`**。
  - `badgeModifier(Object, Object)` 每张卡片每次组合都执行 `CRef.f1`（内部 `Proxy.newProxyInstance` **新建代理实例**）+ `new CRef$3` + `new UniFav$4` + `Method.invoke` 创建圆角/绘制修饰符。
  - `drawBadge(Object, String)` 每帧绘制左下角标胶囊时调 5 次未缓存 `callNoArg`（每次 `getMethod`），并每次 `new` 3 个 `Paint`、1 个 `RectF`、`getFontMetrics()`（隐式分配 `FontMetrics`）及 3 次 `measureText`。
- **本版处置（反射句柄缓存 / 去异常查找 / 去 Proxy 每卡新建 / 绘制对象复用）**：
  - 新增 `UniFavPerf`：128 槽写时复制数组无锁缓存 `Class+Field/Method` 句柄（命中零锁、零 StringBuilder、零数组分配），`Class.forName` 用 `ConcurrentHashMap` 按字符串缓存；`UniFav` 的 `fld`/`fieldAny`/`callNoArg`/`callBool` 方法体改为纯转发器，剩余 9 处 `getMethod` 改调 `UniFavPerf.getMethodCached`、14 处 `Class.forName` 改调 `UniFavPerf.classFor`。
  - 新增 `UniFavBadgeOpt.badgeModifier`：缓存 `platformOfKey`、`CRef.f1`、`dwMethod`、`UniFav$4(String)` 构造器等反射句柄，设 3 平台固定槽 `sMod[3]/sOut[3]` 缓存生成好的 `drawWithContent` 修饰符，同平台输入 `mod` 命中直接返回（不再每次 `new Proxy`）。异常兜底 `Log.w` 并返回原 `mod`（与原异常分支一致）。
  - `drawBadge` 转发至 `UniFavBadgeOpt.drawBadge`：静态复用 3 个 `ANTI_ALIAS_FLAG` `Paint`、`RectF` 和 `Paint.FontMetrics`（用 `getFontMetrics(sFm)` 填充，零分配），`z7.a` 原生 Canvas 方法句柄静态缓存；只在屏幕 density 变化时才重设 `textSize=8f*d` 并重测 3 平台 label 宽度。胶囊位置/尺寸由 `b()` size 与 `a()` density 算出的公式、`0x66000000` 半透明黑底、圆角半径 `bh/2`、平台小圆点颜色（QQ `0xFF3FD698` / 网易云 `0xFFFF6F82` / 酷狗 `0xFF55B0FF`）、8dp 假粗体白字与文字内容（`QQ音乐`/`网易云`/`酷狗`）逐行按原 smali 保留，输出像素完全一致。

#### ③ 【高】首页组合 `HomePad` 每次执行 `getConstructor`/`getMethod`/`getField` 与装箱分配
- **位置与依据**：`HomePad.smali` 的 `section` / `padMod` / `zeroHoriz` / `bannerRowMod` 挂在首页组合路径（`i70.D/t/y`、`xl2.g`），每次首页重组都做无缓存 `Class.getConstructor`、`getMethod`、`getField` 反射查找，并反复 `Float.valueOf` / `Integer` 装箱。
- **本版处置（静态缓存句柄与常量对象）**：静态缓存 `ql7.b0` Method、`i35` 四参 Constructor、`zeroHoriz` 按 `Class` 缓存的 Constructor 与字段 `b`/`d`；预缓存 `Float`（`F16`/`F0` 等）与 `Integer` 常量对象。`section` 仍每次 `newInstance` 返回新实例以保证 Compose 修饰符隔离，但只分配 1 个 `Object[4]` 参数数组；`zeroHoriz` 缓存命中只做 2 次 `Field.getFloat` 返回基本类型。公开方法签名与行为完全不变。

#### ④ 【高】`LoginVault` 在冷启动主线程与登录点击/捕获链使用 8 处同步写盘 `commit()`
- **位置与依据**：`LoginVault.smali` 共 **8 处 `SharedPreferences$Editor.commit()Z`**，分布为：`beginExplicitTag` 3 处（用户点击登录主线程路径）、`doCapture` 4 处（cookie 捕获链 `captureNow`）、`onAppCreate` 1 处（`AuraApplication.onCreate` 主线程冷启动恢复酷狗登录态）。`commit()` 会同步 fsync 落盘，阻塞调用线程。
- **本版处置（`commit` → `apply`）**：先逐处断言后续指令均无 `move-result`（8 处返回值均无人消费），再全部替换为 `apply()V`。`apply()` 同样立即同步更新内存中的 `SharedPreferences` map（后续读取立即可见、跨进程可见性语义不变），仅把磁盘异步刷写放到后台线程，消除主线程同步 IO 阻塞。

#### ⑤ 【高】歌词前奏圆点 `IntroDots` 每帧全字段反射缓存失效与重复全表歌词扫描
- **位置与依据**：`hi5.onDraw` 有 4 处 `IntroDots.drawOn` 注入点，但**每个注入点下方紧跟 `return-void`（互斥分支汇出），每帧实际只执行 1 次 `drawOn`**（并非每帧 4 次，特此澄清）。非前奏期 `activeFor` 返回 false 直接 `return-void`，不做圆点绘制也不 `postInvalidateOnAnimation`。但非前奏期每帧仍会执行：
  - `resolveInkColor(Object)`：原 smali 中缓存判断写成 `hasInkColor && p0 == null`（`p0` 恒非 null），逻辑笔误导致 `hasInkColor=true` 之后**前奏期每帧仍执行 `getFields()` + 循环 + `getDeclaredFields()` + `getName()` 比较并分配 `Field[]` 数组**。
  - `firstSungStartMs(List)`：遍历歌词行调用 `AiWordLyrics.startOf`/`textOf`/`isSungText`，直到首个已唱行为止（长纯前奏歌曲若首句很晚或前奏窗口内 `drawOn` 会调 2 次），无缓存。
  - 每帧调 `PlaybackProbe.current()` 还会进 `declared-synchronized` 类锁与内层 track 锁并 `new Track` 拷贝 14 个字段（其中 400ms 一次的全队列 JSON 解析大头已在 ① 中消除，每帧小拷贝本身开销极轻，降级为观察项）。
- **本版处置（缓存修正与 TTL 降频）**：
  - `firstSungStartMs` 的 2 处内部调用点改道至新工具 `IntroDotsOpt.firstSungCached(List)`：按 `lines` 引用 + `size()` + **1000ms TTL** 缓存结果，miss 时用缓存 `Method` 调原私有静态方法（原方法保留未动，避免递归，公开行为一致）。
  - `resolveInkColor` 的 1 处调用点改为 `IntroDotsOpt.inkColorCached(Object)`：以 **3000ms TTL** 缓存墨色结果，miss 才调原 `resolveInkColor`（其内部使用已缓存 `Method` 句柄）；异常兜底返回 `-1`（与原 catch 兜底一致）。墨色最多 3 秒内跟随一次刷新，视觉无感。

---

### 3.5 中风险观察项（本版不改，附依据与后续建议）与低风险备案

| 风险等级 | 模块 / 位置 | 实测依据 | 建议（后续批次可择期做） |
|---|---|---|---|
| 中（观察项） | `UniFav.wrapGrid`（收藏网格内容注入 `le0.G`） | 方法约 1125 行，每次 `le0.G` 重组合并三平台歌单与收藏专辑（`wrapAlbums` 合并去重专辑、`loggedIn` 按 3 平台循环、`playlists` 拉列表，遍历歌单调 `matchesTab`/`makePlatformCard` 重建 `ArrayList`）。已核实 `Log.i` 有 `sLastLogAt` 时间节流（**不是每次组合打日志**）；本轮已通过修复 `fld`/`fieldAny`/`callNoArg`/`getMethod`/`Class.forName` 大幅消减其内部反射成本，剩余 `makePlatformCard` 每次新建 `f32`/`ww0`/`nc2` 卡片对象与列表拷贝属于合并功能本身开销 | **刻意不做整表结果记忆化**：`wrapGrid` 内部直接读 Compose State 快照，若按外部输入列表做记忆化，异步加载完成后状态变化可能被旧缓存挡住导致歌单不刷新。建议后续观察大歌单账号（数百歌单）首次进收藏页重组耗时，必要时将 `makePlatformCard` 的对象构造按歌单 id+版本号做局部缓存 |
| 中（观察项） | `ArtistAlbumFx.filterReleaseLine1/2`（专辑详情 `rk0.d` 头部两行文案） | 每次组合做 `split(", ")`、`getPref` 和 `findFieldValue`（沿父类循环 `getDeclaredField` 抛 `NoSuchFieldException` 异常驱动查找，每次组合约 3 次字段反射）；位于专辑详情 header，不在四列表 item 滚动项内，重组频率低 | 给 `findFieldValue` 加 `Field` 静态缓存（消除 `NoSuchFieldException` 异常开销）；本批未动非四列表路径 |
| 中（观察项） | `TabKeep.onTabState`（主框架底部 tab `zy.d` 组合） | 每次调 `AuraUiKit.dismissHomeLoading()`（内部每次 `new WeakReference(null)`）+ `CRef.flexInvoke(obj,"h")` → `CRef.meth`（`declared-synchronized`，**缓存命中也先 new StringBuilder 拼 `类名#方法名` key 再查 `METH` map**）。仅主 tab 切换组合触发，prefs 只在索引变化时 `apply()` 一次 | 后续给 `CRef.meth` 加不拼 String 的快速二级缓存、给 `dismissHomeLoading` 加已 dismiss 快速返回 |
| 低-中（观察项） | `PlaybackProbe.current()` 每次 `new Track` 拷贝（歌词圆点每帧调用） | 全队列 500 条 JSON 解析已在 §3.4-① 消除；现每次为进 `declared-synchronized` 类锁 + track 锁 + `new Track` 拷贝 14 字段（约百字节 bump 分配，极轻） | 歌词圆点位置如需进一步极致优化，可改为只读共享只读快照对象或位置 float 缓存，不每帧拷贝 `Track` |
| 低-中（观察项） | `ArtFx.artworkFade.readAlpha` | 非动画 burst 窗口直接返回不执行；burst 窗口内最多 20 行，`readAlpha` 里 `getMethod("getValue")` 未复用静态缓存（同类其它 Method 均已缓存） | 后续把 `getValue` Method 也提为静态字段 |
| 低-中（观察项） | `FavLib.isQqSong`（歌单卡 `nl0.k` lambda）与 `LikePl.contains`（喜欢心标 `v50.r2`） | `FavLib.isQqSong` 走 `rememberSong` 去重 map 与已缓存 `dj2TMethod` invoke，`boolField`/`strField` 已走缓存助手（`getField=0`）；`LikePl.contains` 经 `readComposeState`/`ensureLoaded`/`FavLib.keyOf` 后 `sByKey` HashMap O(1) 查询（非线性遍历、无反射） | 保持现状观察即可，均属小额开销 |
| 低-中（冷启动备案） | `StartupGuard.install` 冷启动写标记文件与 `AmbientSynth`/`ListenBrainzHub` 线程创建 | `StartupGuard` synchronized 幂等，注册默认异常处理器，`writeMarker` 调 2 次（每次写 `getExternalFilesDir` 和 `getFilesDir` **两处文件**，共 4 次小文件写 `aura_boot_step.txt`）；`AmbientSynth.init` 创建 1 个执行器线程、`ListenBrainzHub.start` 创建 1 个单线程定时执行器并 `scheduleWithFixedDelay`（网络提交在后台线程，不在主线程，但冷启动主线程多创建 2 个后台线程） | 量级均为毫秒级内小对象/小文件操作；若想进一步压冷启动，`StartupGuard` 首个 marker 可挪到 `Application.onCreate` 末尾异步线程写，或 2 个 marker 合并为 1 次写 |
| 低 | `AuraProgress.onDraw`、`ProgressPolish.resolveProgress`、`DesignTokens`、`SearchLock.hideRow`、`SourceDefaults.migrate`、`qqlyric.init`、`PlayerMode.update`/`MemGuard.tickMemoryPressure` | `AuraProgress` 反射句柄已静态缓存无 `getMethod`；`SourceDefaults.migrate` 只读一次 boolean 且迁移仅一次 `apply()`；`qqlyric.init` 只读一次 int prefs 构造 Compose State；其余见 §3.3 | 保持现状 |
| 低 | `UiTextScale`、`UpdateDownloader`、`GhUpdater`、`CoverOverlay` 封面解码 | `CoverOverlay` 外部宿主直接 `invoke` 为 0（内部入口仅 `access$000`），`loadBitmap` 在 `CoverOverlay$4.run()` **工作线程**执行解码，结果经 `CoverOverlay$3` Runnable 回调 `onBitmap` 回主线程，配 `LruCache`（`CoverOverlay$1` 定义 `sizeOf`），**不在主线程解码大图**；`UpdateDownloader` 仅点击下载启动；`GhUpdater` 冷启动零自动检查更新 | 注：树内未命中名为 `CoverFlow`/`CoverFlowView` 的独立类文件，封面流相关效果由现有 `CoverOverlay` 等类承载，已按实际承载类核实后台解码与 LruCache |

### 3.6 方案 §3.4「四列表 & 冷启动」清单逐条打勾

**冷启动（点桌面图标 → 首帧可见）**
- [x] **`AuraApplication` 的 `attachBaseContext/onCreate` 注入的所有钩子：无同步 IO、无大对象、无同步网络、无 `Class.forName` 批量初始化**
  - 说明：本版已将 `onCreate` 链路上唯一的主线程同步写盘（`LoginVault.onAppCreate` 的 `commit()`）改为异步刷盘 `apply()`；`SourceDefaults.migrate` 无写盘（非迁移分支）或一次性 `apply()`；`IconSwitch.onAppCreate` 零 prefs/IPC；剩余 `StartupGuard` 4 次 KB 级标记文件写入属低-中观察项（已如实列出，非同步网络、非批量类初始化）。无同步网络请求。
- [x] **`MainActivity.onCreate` / 首屏 Composable 路径无新增同步重负载**
  - 说明：`AutoResume.onMainCreate` → `PlaySession.onColdStart` 只读少量 prefs 后 Handler `postDelayed` 延迟执行；`onResume` 的 `MixFix` 有一次性迁移守卫与延迟轻任务；首屏组合中 `HomePad` 反射/装箱已缓存消除，`TabKeep` 列观察项（仅 tab 切换触发）。
- [x] **开机/默认首页数据加载路径（首页推荐、收藏计数、登录态检测 `LoginGuard/LoginHealth`）不因我们新增并发/同步请求**
  - 说明：登录态读取本地已持久化凭据，`LoginHealth`/`GhUpdater` 无冷启动自动网络并发请求；`ListenBrainzHub` 定时任务在独立后台线程执行。
- [x] **启动守卫 `StartupGuard` / `PlaylistLoadGuard` 的兜底循环不阻塞主线程**
  - 说明：`StartupGuard` 只注册 UncaughtExceptionHandler 与写标记文件，`GlassSafety.schedule` 为 Handler 延迟 post；无 `Thread.sleep`/`runBlocking`/自旋循环阻塞主线程（文件小写已列观察项）。
- [x] **冷启动不触发 `GhUpdater.checkAsync` 之类的自动网络动作（除非原版就有）**
  - 说明：全树核实 `checkAsync` 在 `AuraApplication` 调用为 0，仅手动检查更新入口触发。

**首页 / 收藏（喜欢）页 / 歌单详情 / 搜索页 四个列表**
- [x] **每行 / item lambda 中我们的注入：无反射（`getDeclaredField/getMethod`）每次取、无日志字符串拼接、无 `new ArrayList/HashMap` 每行、无正则**
  - 说明：本批已把 `HomePad`、`UniFav`（含 `matchesTab`/`wrapGrid` 内部反射链）及 `UniFavBadgeOpt` 的 `getMethod`/`getField`/`Class.forName` 全部静态缓存化，消除了原每行/每卡异常驱动字段查找；`UniFav.wrapGrid` 日志带 `sLastLogAt` 节流；剩余 `wrapGrid` 按合并结果构造卡片列表属三平台合并功能本身（已在 §3.5 解释为何不整表记忆化），`LikePl.contains` 等无反射、无正则、无日志拼接。
- [x] **`Modifier.draw*` / `Canvas` 注入只做轻量绘制，不每帧 new `Paint`/`Path`/`Shader`，不每帧读 prefs**
  - 说明：`UniFavBadgeOpt.drawBadge` 已改为复用静态 3 个 `Paint`、`RectF`、`FontMetrics`，density 不变时零 `measureText`、零对象分配，亦不读 prefs；`AuraProgress`、`AuraViz` 门控后直接早退或轻量绘制；`ArtFx.artworkFade` 仅 1 处非 burst 不走的 `getMethod("getValue")` 已列低-中观察项。`IntroDots.drawOn` 修复后非前奏期零 `getFields`、前奏扫描有 1s TTL 缓存。
- [x] **各列表滚动时：不每帧 `requestLayout`、不每帧 `invalidate` 全屏、不每帧 `notifyDataSetChanged`/重建 adapter**
  - 说明：`AuraViz` 非封面/不可见直接 `return-void` 不再续帧，`IntroDots` 非前奏期 `activeFor=false` 立即 `return-void` 不 `postInvalidateOnAnimation`，`ArtFx` 非动画窗口不启帧回调；均为 Compose modifier 级增量更新，无重建 RecyclerView/adapter 行为。
- [x] **搜索页：`onValueChange`（每次按键）里无同步搜索/无重计算**
  - 说明：已沿字节码调用点核实 `SearchLock.intercept` 所在 `v50.i` 由协程 resume 回调 `q.smali`/`s.smali` 调用（搜索执行链，非逐按键输入框 `onValueChange`），且内部无 `getMethod` 反射；输入框 `onValueChange` 路径未发现自研同步搜索或重计算注入。
- [x] **有动画/加载（心跳 `Heartbeat*`、骨架屏、`ChartRoll`）的看是否按需启停，列表滚走/不可见时应停止帧回调**
  - 说明：`ArtFx` burst 动画限 20 行且窗口外直接返回原 modifier；`HbRowFx.suppressing()` 时抑制；`AuraViz`/`IntroDots` 均有明确早退停止续帧逻辑。
- [x] **若在列表里做了封面/头部视图扩展（`CoverOverlay`、`CoverFlow` 之类），确认没在主线程解码大图（`BitmapFactory.decode*`）**
  - 说明：`CoverOverlay.loadBitmap` 在工作线程执行、LruCache 缓存、Handler 回调主线程，未在主线程解码大图。

---

## 4. 起床后真机体感验收建议（今晚未执行）

由于今晚不使用 ADB，以下项目留给你白天自行安装验收（如需我协助再做最小操作）：

1. **桌面图标**：桌面默认显示浅蓝渐变音符图标且名称正确、能正常点开（主共存两个图标入口互不冲突）。进入「设置 → 外观与动效 → 桌面图标」，副标题应显示「自动跟随系统」；手动改选「深色」会弹出浅色确认框并提示重载/播放中断，确认后桌面图标变为 `#1C1C1E` 深色款且音乐按提示中断/恢复；系统暗色模式下切到 `auto`，退后台且暂停播放后图标自动跟随切换，正在播放时退后台不会立即切换。
2. **瘦身回归**：切换系统语言为英文/日文看界面文字无乱码/空白（其它语言系统应回退默认/英文，应用内语言包未动）；看设置页、更新说明、图标/封面/空态图无黑块或透明异常。
3. **收藏页与播放回归**：收藏页自建歌单、收藏歌单、收藏专辑（多平台合并去重、专辑不标来源、歌单角标颜色文字正确）、「我喜欢的音乐」合并与一镜展开打开均与上版一致；歌单详情与首页上下滑动流畅。
4. **性能体感对照（方案 §3.4 基准：上游 AliveSmusic 官方 1.0.2）**：同机分别安装本批包与上游 1.0.2（注意包名/签名冲突时需用共存版对比），按「冷启动到首页 → 首页上下滑 → 进收藏/喜欢滑 → 进歌单详情滑 → 搜索一个词并滑结果」顺序主观对比；重点观察全屏歌词播放长歌单（数百首队列）时歌词圆点前奏/掉帧情况是否比上版改善。若发现具体某页卡顿，抓取卡顿时段 logcat 中 `Choreographer` 或主线程堆栈定位到具体钩子类即可。

---

## 5. 本地源码与补丁归档记录（仅本地，未 push）

已同步到本地仓库 `melodymusic-repo`（纯文件复制，未执行 git 提交或推送）：

- `patch_src/src/aurabuyfix/`：新增 `IconSwitch.java`、`UniFavPerf.java`、`UniFavBadgeOpt.java`、`PlaybackQueueOpt.java`、`IntroDotsOpt.java`、`HomePad.java`（均经检查原先不存在同名旧文件，无覆盖旧源码冲突）。
- `patch_src/smali_overrides/`：按包目录归档本批修改/新增的 20 个 `aurabuyfix/*.smali`（含全部 `IconSwitch` 内部类）及 `btm/m/auraplayer/AuraApplication.smali`。性能修复前的原始 smali 亦完整备份于本机 `D:\melody_final_work\b2_work\backup_pre_perf\`。
- `scripts/`：保留已归档的 `slim_resources.py`，并新增归档 `b2_build_b2.py`（双包构建）、`b2_verify_apks_b2.py`（静态验收）、`b2_apply_part1_icon.py`、`b2_apply_perf_fixes.py`、`b2_compile_perf_java.py` 供追溯。
- `docs/`：本报告同时归档至仓库 `docs/` 目录。
