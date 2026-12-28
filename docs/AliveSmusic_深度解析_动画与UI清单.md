# AliveSmusic（TFLite_MSS_86）深度解析：UI 设计语言与动画清单

> 分析对象：`AliveSmusic_TFLite_MSS_86_signed.apk`（36.1 MB）
> 版本：`V3.9.6-qq`（versionCode `3000206`），`minSdk=33`（仅支持 Android 13+），`targetSdk=37`，仅含 `arm64-v8a` 原生库。
> 包名与应用名：包名 **`com.tencent.qqmusic`**，桌面名称 **`QQ音乐`**（伪装/借壳包名，并非腾讯官方 QQ 音乐）。

---

## 0. 先认清这个包的本质（后续改包必读）

这不是原生 QQ 音乐，也不是纯净的 AliveSmusic 官方包，而是**两层拼装**：

1. **主程序（classes.dex，17.4 MB，R8 混淆）**：开源音乐播放器 **AliveSmusic / AuraPlayer**（作者 `btm_m`，应用入口 `btm.m.auraplayer.AuraApplication` / `MainActivity`）。
   - UI **95% 以上用 Jetpack Compose 编写**。全包 `res/layout` 只有 7 个 XML，且全部是**桌面小组件** RemoteViews 布局。
   - 代码被 R8 混淆进默认包 `defpackage`（约 8072 个 `.java`，存在大量横向类合并），枚举常量名与多语言键值保留。
2. **二改补丁层（classes2.dex，0.59 MB，未混淆）**：`aurabuyfix`（80 个类）+ `aurasmfix`（6 个类），外加 `com.peace.nativeapp.vocalsep`（人声分离桥接）与 `com.md3music.premium`。
   - 用**原生 Android View（自定义 Canvas / FrameLayout / RecyclerView / 自定义 NativeGlassView）** 以反射 Hook + 覆盖层方式注入 Compose 主界面。
   - 负责：一镜转场的 Web/已购页动画（`BuyAnim`）、封面擦除转场（`CoverOverlay`）、音频律动波形（`AudioViz`）、四种进度条（`AuraProgress`）、液态玻璃分段控件（`LiquidGlassTabs`）、列表错峰入场（`ArtFx`）、按压回弹（`AuraUiKit`）、下拉刷新旋转（`RefreshSpin`）、顶部渐变模糊（`TopBlur`）、听歌报告页（`ReportUi` / `TrafficChart` / `ReportData`）、喜欢/歌单页增强（`FavLib` / `LikePl`）、人声分离胶囊（`SingCapsuleView` / `SpeedCapsule`）、倍速定时胶囊、诊断与流量统计（`DiagCenter` / `NetMeter`）。
   - Activity 转场动画资源全部以 `aurabuy_` 开头，版本号后缀 `-qq`，进一步印证这是第三方二改版。

**风格一句话总结**：
以 **HyperOS / MIUI 式的“一镜展开 + 液态玻璃 / Alive 材质”** 为交互骨架，叠加 **Material You（2021/2025 规范 + MaterialKolor 调色盘）动态取色**，并提供 **Hyper / Material / One（One UI）** 三套界面风格切换；同时混入二改补丁层的 **原生毛玻璃 View、明亮蓝（#3482FF）卡片风** 与丰富的**黑胶、逐字歌词、流体波形**视听动效。

---

## 一、应用功能与页面结构总览（背景认知）

- **音源与曲库**：本地无损（FFmpeg / 原生解码，支持 USB DAC 独占输出）+ 网易云音乐、QQ 音乐、酷狗概念版（内置 `127.0.0.1` 本地签名/登录服务 `libkugou_server.so`）云端曲库；支持纯净本地模式（一键关闭所有云端功能）、聚合搜索、智能换源、心动推荐、雷达/每日推荐。
- **核心 AI / DSP 能力**：
  - **Aura Sing 人声伴奏分离**：APK 内置 `assets/vocalsep/mss-model.tflite`（TFLite + GPU 代理），并支持下载 ONNX Runtime + MDX-Net / HTDemucs 模型与高通 QNN NPU 运行库；支持人声/伴奏比例实时调节、缓存管理与 WAV/ZIP 导出。
  - **专业 DSP 音效引擎**：参量均衡器（峰值/低架/高架滤波，可增删频段）、压缩器、混响、空间声场、立体声宽度、低频交叉馈送、谐波染色、前置增益与防爆音削波保护（自动增益余量分配），支持音效预设导入导出（JSON / 二维码图片）。
  - **内置音效预设（21 种）**：原声本真（PCM 直通）、智能调音（实时频谱自适应）、电子歌姬、深潜低鸣、原木清音、暖声入心、古典交响、贝斯律动、爵士微醺、现场临境、清透澄澈、番剧原声、鼓点冲击、电音脉冲、日系跃动、摇滚狂潮、琴键独白、原声吉他、电吉他、开阔声场等，并支持按曲风自动匹配预设。
- **四大入口 Activity**：
  - `MainActivity`：主 Compose 界面（边缘到边缘、透明状态栏/导航栏、`layoutInDisplayCutoutMode=3` 挖孔屏全屏覆盖、USB DAC 音量键拦截）。
  - `RearPlayerActivity` + `RearScreenShellService`：背屏/外屏沉浸播放器（小米背屏等）。
  - `OfficialLoginActivity`：QQ 音乐官方登录跳转（受包名+签名白名单影响）。
  - `qqbuy.WebActivity` / `qqbuy.ReportActivity`：购买/已购网页容器与报告页（应用了专门的 `Theme.Aura.Web` 与 `aurabuy_*` 窗口动画）。
- **首次启动 OOBE 引导（5 步，`e05` 枚举）**：欢迎页 → 权限预备（本地音频、通知权限）→ 协议勾选（用户协议/免责声明/隐私政策，中/日/英三语）→ 功能卡片横滑介绍（8 张功能卡片：空间封面、Aura Sing、逐字歌词+LLM 翻译、DSP+USB DAC、融合曲库、多风格界面与液态玻璃、桌面小部件与背屏、歌词分享海报）→ 完成页。

---

## 二、UI 设计语言清单

### 2.1 全局界面风格（`interface_style` → 枚举 `mh`）
| 选项 | 枚举值 | 说明 |
|---|---|---|
| **Hyper** | `HYPER` | 澎湃 OS / MIUI 视觉语言：大标题、卡片分组、毛玻璃与液态玻璃质感 |
| **Material** | `MATERIAL` | Material You / Material 3 视觉语言（MaterialKolor 调色盘驱动） |
| **One** | `ONE` | 三星 One UI 风格（设置/列表分组、圆角卡片语言） |

辅助开关：
- **关闭高级材质**（`disable_advanced_material`）：开启后玻璃、流光等高级材质（含“关于”页）全部回退为纯色，降低 GPU 负载。
- **界面整体缩放**（`ui_scale`）：支持自定义缩放比例。

### 2.2 底部导航与材质体系
**底部导航项**（`zc0` 枚举，支持自定义显示内容与排序 `bottom_navigation_content` / `bottom_navigation_order`）：
默认 5 项：**首页**（`home`）· **收藏**（`cloud`）· **本地**（`local`）· **我的**（`my`）· **心动**（`guess`）。

**导航栏形态与排版**：
- **底栏材质**（`app_glass_material` / `navigation_material` → 枚举 `fh`）5 种：
  1. **液态玻璃**（`GLASS`）：支持 **Liquid Glass 版本切换 V26 / V27**（`xm3` 枚举），折射参数可调。
  2. **Hyper Glass**（`HYPER_GLASS`）
  3. **Soft Glass**（`SOFT_GLASS`）
  4. **Alive 材质**（`ALIVE`，`nav_hyper_glass`）
  5. **流畅材质**（`SOLID` 纯色/普通模糊回退，`nav_smooth`）
- **材质参数调整面板**（`nav_material_*`，提供“高级参数模式”和“恢复默认参数”）：
  - 折射强度、折射厚度、模糊度、背景不透明度/通透度（最不透明 ↔ 最通透）、色散、阴影、高光强度、内晕光与内晕光范围、跟手光、按压折射增强、选中胶囊不透明度。
  - **Alive 材质专属参数**（`alive_*`）：模糊度、选中胶囊、平滑融合（Alive 融合演示：分开 ↔ 融合，间距可调）、跟手光、内晕光、边缘高光、触摸形变、着色强度、阴影。
- **标签与高度**：底部导航栏标签显示方式（图标和文本 / 仅图标 / 仅文本）；底部导航栏垂直偏移。
- **导航页标题显示**（`nav_title_mode`）：收缩 / 正常 / 隐藏（大标题滚动折叠）。
- **自适应导航形态**（`sv` 枚举）：底栏 `BOTTOM_BAR`、手机横屏侧边 Rail `PHONE_LANDSCAPE_RAIL`、平板侧边 Rail `TABLET_RAIL`。
- **设置首页图标样式**（`settings_icon_style`）5 种：**不显示 / 元素 / 圆角 / 圆形 / 镂空**。

### 2.3 色彩系统（Material You 强化版）
- **明暗模式**（`m72`）：跟随系统 / 深色模式 / 浅色模式 / 自定义时段（`CUSTOM`）。补丁层 UI 也有独立深浅色适配（如背屏支持 AMOLED 纯黑背景、主题跟随主屏幕）。
- **取色模式**（`color_extraction_mode`）：**关闭 / Oklab 颜色 / Monet 颜色**（支持从专辑封面取色生成主题色）。
- **色彩规范**（`cz0`）：设置页开放 **经典（2021）** 与 **丰富表现（2025）** 两种；代码内部还实现了 **`SPEC_2026`**（`cz0.m`，在 `tz0.java` 等处有 Material 色彩角色映射，当前 UI 下拉框未开放，属于可挖掘的隐藏项）。
- **调色盘风格**（`ie7` 共 10 种）：柔和彩调（TonalSpot）、鲜艳（Vibrant）、丰富表现（Expressive）、保真（Fidelity）、内容（Content）、彩虹（Rainbow）、水果沙拉（Fruit Salad）、中性（Neutral）、单色（Monochrome）、**CMF**。
- **预设主题色**（11 种，`zy.java`）：
  **澄空蓝、清泉青、薄荷绿、苔庭绿、暖琥珀、杏霞、玫瑰砂、藤烟紫、暮靛、岩雾、黑白极简**，另支持**自定义颜色选择器**（`color` 选择器带色相/饱和度调节）。
- **页面背景色来源**（`jn2` / `qi7` 等）：
  - 首页背景样式：默认 / 颜色 / 颜色模糊。
  - 背景色来源选项：默认（跟随应用）、自定义颜色、封面取色、封面取色模糊；内部还有自动/封面模糊/极光辉光/纯色 tonal（`qi7: AUTO, BLUR_COVER, AURORA_GLOW, SOLID_TONAL`）。
- **主题色 CompositionLocal 双模式**：代码中存在 `lh` 枚举 `MIUIX` / `COLOR` 两种取色上下文分支。

### 2.4 正在播放界面视觉体系（`ev4` / `tt5` 状态模型，`qh5` 主界面）

**A. 界面主题（播放器皮肤，`ej5` 枚举 7 种）**：
1. **流光**（`AURORA`）：极光流体渐变背景（可调“流光模糊”）
2. **流光模糊**（`AURORA_BLUR`）：流光叠加模糊玻璃层
3. **模糊**（`BLUR`）：封面高斯模糊背景（模糊程度可调）
4. **颜色**（`COLOR`）：纯色/封面主色背景
5. **全屏**（`FULLSCREEN`）：封面铺满全屏 + 压暗/模糊（全屏背景模糊、不透明度、压暗均可调）
6. **Material**（`MATERIAL`）：Material 取色卡片式背景，配 **Material 混色强度**（0–100%，默认 50%）与“玻璃效果”开关
7. **One**（`ONE`）：One UI 风格播放页背景

播放器明暗模式：`跟随应用 / 浅色主题 / 深色主题`（`ri7`）。

**B. 封面形态与动效配置（`fb1` 枚举 4 种）**：
| 形态 | 说明 |
|---|---|
| **方形**（`SQUARE`） | 经典方封面（默认），支持圆角与阴影 |
| **Coverflow**（`COVERFLOW`） | 3D 横向翻页封面流，支持**横屏自动进入 Coverflow**、**Coverflow 3D 体感视差**（陀螺仪驱动分层景深与倾角，倾斜灵敏度可调） |
| **平铺**（`TILED`） | 封面墙平铺，中心主封面高亮；支持**平铺 3D 体感视差**（主封面与两侧封面墙悬浮景深）、**停留播放时长**设置 |
| **黑胶**（`VINYL`） | 圆形黑胶唱片盘造型，播放时旋转 |

其他封面相关 UI 选项：
- **切歌封面动画**（8 种，见动画清单 3.3）
- **适配不规则封面**：非 1:1 封面按原图比例自适应容器，不强制裁成正方形。
- **Apple Music 动态封面**：下载并循环播放 Apple Music 官方视频动态封面；可“强制使用沉浸式封面”；`仅在 Wi-Fi 下加载动态封面`（默认开）。动态播放模式支持 **关闭动态 / 仅播一次 / 倒放 / 循环**（`w70` 枚举，也用于首页动态照片横幅）。
- **专辑页 / 歌手页动态视觉**：专辑页面显示动态封面；从 Apple Music 获取唱片公司信息、高清艺术家图片与**动态艺术家肖像视频**（歌手页顶部循环播放）。
- **随机模式取色封面遮罩**：随机播放时两侧卡片显示取色色块遮罩，滑动时在真实封面与取色遮罩间渐变过渡。
- **空间封面效果**（实验性，独立设置与缓存管理页）：
  - 深度估计模型默认 `depth_anything_v2_small`、抠图模型默认 `matting_u2netp`（可选不同空间渲染/抠图模型，SHA-256 校验后按需下载，不占 APK 体积）。
  - 本地 ONNX Runtime 推理（支持 QNN 骁龙 NPU v79/v81、Adreno GPU、XNNPACK 多核加速）生成多层深度图，结合陀螺仪/拖动做 3D 视差着色，支持双击重置、全屏预览与空间缓存清理。

**C. 背景与环境特效**：
- **特殊效果**（`vj5`）：**不显示 / 降雪 / 降雨**（粒子天气动效）。
- **首页横幅样式**（`et3` 枚举）：**无 / 圆角卡片 / 沉浸式 / 沉浸玻璃 / 毛玻璃海报 / 流光氛围**（6 档）；支持自定义横幅图片或**动态照片横幅**（并带 `BannerSignature` 签名/压印绘制）。

**D. 进度条与音频律动（二改补丁层重点定制区）**：
- **进度条样式**（`AuraProgress` + 原版设置）：原版支持**炫光进度条**、**进度条显示缓冲段**（半透明缓存区间）；补丁层 `AuraProgress` 提供 4 种自绘样式：
  **经典细线** / **流光炫影** / **圆润胶囊** / **音浪律动**（存储在独立配置 `aura_qq_progress` → `style`）。
- **音频律动波形**（`aurabuyfix.AudioViz`，实时音频可视化双曲线）：
  - 显示位置：播放键上方 / 播放键上下 / 播放键下方（细分空档位置）。
  - 振幅大小可调。
  - 渲染方式 3 种：**柔和光晕**（半透明辉光）/ **霓虹发光**（高亮荧光管）/ **极简线条**（无辉光细线）。
  - 曲线样式 3 种：**经典双流** / **镜像对称** / **灵动交织**。
  - 默认配色：暖橙珊瑚双色（`#FF7A4D` 与 `#FF6348`）。

### 2.5 歌词视觉体系（重点：12 套主题 × 12 种绑定特效）

**A. 歌词字号与字体**：
- **歌词大小** 5 档：极小 / 小 / 常规 / 大 / 极大（`v04` 枚举）。
- **歌词字体**（`lyric_font` → `vy3` 枚举）：系统默认 `SYSTEM_DEFAULT` / 衬线 `SERIF` / 圆体 `ROUNDED` / 预设字体文件夹 `PRESET_FOLDER` / 自定义字体 `CUSTOM`（支持导入 **TTF / OTF**）。
- **显示开关**：显示翻译、显示发音（罗马音/注音）、优先使用歌词库内歌词（支持导入 LRC / TTML / ZIP 歌词库管理）、内置歌词优先、歌词复制方式（6 种原文/翻译/发音组合）、双击歌词跳转进度、翻译按钮收纳进「更多」。

**B. 全屏歌词主题（`b14` 枚举 12 种）与绑定视觉特效（`ty3` 枚举，`an2.java` 参数表）**：
切换带动态光影/3D 的主题时，App 会弹出**功耗提示**（“包含动态光影、特殊字体渲染或 3D 视效，可能提高耗电与发热”）。

| # | 歌词主题 | 专属视觉特效（`ty3`） | 字体与字重特征（`an2.java` 实测） |
|---|---|---|---|
| 0 | **模糊**（默认） | 无特殊效果（常规模糊） | 默认字体，正文 700 / 次行 500 |
| 1 | **深潜星海** | **焦散波纹**（`CAUSTIC_WAVE` 深海光波折射） | `sans-serif-light`，字重 600/400，微字距 0.035 |
| 2 | **余晖漫岸** | **水面镜倒影**（`WATER_MIRROR` 水面镜像波动） | `serif` 衬线，600/400，开启斜体感 |
| 3 | **流光碎影** | **棱镜斜切**（`PRISM_SLASH` 斜向棱镜光刃） | `sans-serif-medium`，800/500 粗体 |
| 4 | **光年漫溯** | **空间扭曲**（`SPACE_WARP` 时空透镜偏移） | `sans-serif-light`，500/300 细体，大字距 0.06 |
| 5 | **霓虹城市** | **赛博故障**（`CYBER_GLITCH` 信号错位闪烁） | `monospace` 等宽字体，800/500 |
| 6 | **风起信笺** | **竖排书法**（`VERTICAL_CALLIGRAPHY` 竖向排布笔触） | `serif` + 斜体，600/400 |
| 7 | **碎星揽月** | **星座连线**（`CONSTELLATION` 星点连线） | `serif`，600/400 |
| 8 | **青柠苏打** | **波普贴纸**（`POP_STICKER` 描边贴纸弹跳） | `sans-serif-condensed` 窄体，800/500 |
| 9 | **莫奈花园** | **油画绽放**（`PAINTERLY_BLOOM` 笔触晕染） | `serif`，500/400 |
| 10 | **褪色胶片** | **胶片光闸**（`CINEMA_GATE` 胶片框与曝光） | `serif`，700/500 |
| 11 | **3D 东京** | **东京天际线**（`TOKYO_SKYLINE` 3D 城市视差漫游） | `sans-serif-medium`，700/500 |

注：每套主题在 `d14` 结构里还预置了专属配色组（主色/副色/强调色/辉光色）、辉光半径、非当前行缩放（如 1.08–1.15x）、行间距倍率、扫光角度与速度、模糊层参数与装饰粒子参数（`an2.java` 中 12 个 `d14` 实例）。东京系列额外支持：
- **6 个东京地标场景**（`j57`）：城市漫步、涩谷十字路口、东京塔、新宿不夜街、浅草仲见世、台场彩虹湾（含 `d57` 建筑类型：玻璃塔楼/杂货商业楼/町家传统建筑）。
- **6 种东京时段**（`k57`）：跟随系统时间、清晨、上午、正午、黄昏、夜晚（不同光照配色），可叠加降雪/降雨。

**C. 歌词低功耗与 AOD 状态机**（`cj5` 枚举）：
`ACTIVE`（正常）/ `LYRICS_IDLE`（歌词静置）/ `LANDSCAPE_IDLE`（横屏静置）/ `IMMERSIVE`（歌词自动沉浸，沉浸等待时间可调）/ `IMMERSIVE_LOW_POWER`（沉浸低功耗：**降亮度、限 30Hz、关闭歌词模糊/发光/逐字动效/背景模糊/封面动效**）/ `SIMULATED_AOD`（模拟 AOD：**静置 15 秒进入纯黑低亮显示，歌词按行静态刷新，触摸立即退出**）。另有「显示歌词时屏幕常亮」「沉浸歌词刷新率」档位设置。

### 2.6 桌面、悬浮与跨屏视觉组件

**A. 桌面小组件**（RemoteViews + Canvas 自绘位图，非 Compose）：
- 尺寸覆盖：`2x1`、`2x2`、`4x1`、`4x2`、`4x3`、`4x4` 播放器控制小组件 + `4x4` **大封面播放器**（`AuraCoverWidgetProvider`）。
- 视觉风格 4 种（`yi7`）：**跟随正在播放界面 / 极简光影（模糊） / Material 胶囊 / One UI**。
- 背景材质：纯色 / 模糊（模糊强度、背景不透明度可调）；小组件圆角、封面圆角可调（设置里提供“自动贴合设备屏幕物理圆角半径”类能力及“边框微光描边”1px 高光）。
- 可开关元素：音质徽章（无损/Hi-Res/HQ 胶囊，默认深紫黑底 `#2B2A38`）、收藏按钮、循环与队列辅助按钮、进度条与时间都显示（进度条样式支持线性/波形等）、4x3/4x4 底部「下一首播放」卡片。
- 小组件取色来源（`qi7`）：自动 / 封面模糊色 / 极光辉光 / 纯色 tonal。
- 刷新策略：播放时每 15 秒定时刷新进度条与时间戳（非 60fps 连续动画）。

**B. 挖孔光环**（屏幕前置摄像头挖孔周围的悬浮环，`cutout_ring_*` 51 个键）：
- 环形位置：自动适配屏幕挖孔（读取系统 cutout 区域）/ 居中对齐 / 左对齐 / 右对齐，配水平/垂直偏移、环形宽度与高度、圆角平滑度（支持胶囊形/圆形）。
- 环形显示内容（`gd1` 4 种）：**歌曲进度 / 媒体音量 / 音频律动 / 睡眠定时**；调音量时临时切为音量环片刻后恢复（`temp_volume`）。
- 外观：环形颜色（跟随封面取色 / 跟随主题色 / 自定义）、粗细、不透明度、背景底环开关与底环不透明度、顺时针/逆时针方向、圆头端点、柔和外发光光晕。
- 行为：仅播放时显示、横屏自动隐藏、应用外显示（需悬浮窗权限，触摸穿透不拦截点击）。

**C. 悬浮歌词（桌面歌词，64 个键）**：
- 浮窗形态（`l72`）：`FLOATING_TEXT`（纯文字悬浮）/ `FROSTED_GLASS`（毛玻璃胶囊背景）。
- 背景材质：纯色 / 模糊，背景色调（跟随系统/深色/浅色/自定义颜色）、不透明度、模糊半径、圆角半径、边框不透明度。
- 文字：高亮颜色（跟随封面 / 跟随主题 / 经典纯白 / 自定义）、字号、文本对齐（左/中/右）、**文本阴影+描边**、第二行优先显示翻译/音译、**逐字流光扫过动画**（羽化扫光还原 Aura 质感）。
- 交互与状态：拖动调整位置、轻触展开控制条（锁定后点击穿透下层应用）、暂停时柔和淡出（`floating_lyrics_hide_when_paused`）、应用内自动隐藏、横屏隐藏；针对小米/ColorOS/vivo/三星/荣耀/魅族机型给出后台保活引导。

**D. 超级岛歌词 / 灵动岛 / 通知栏歌词**：
- 小米超级岛歌词（HyperIsland，需焦点通知权限，可选 Shizuku 绕过，支持小米推送通道断网绕过策略：关闭/标准 100ms/加强 500ms/自定义）：
  - 摘要态布局（`ov2`）：图标左歌词右 / 歌词左圆环右 / 标题左歌词右；摘要态左侧图标可环绕播放进度圈；摘要态最大字数、歌词使用强调色。
  - 展开态样式（`pu2` / `island_lyrics_expanded_style`）：封面歌词与进度条卡片 / 图文与快捷播放按钮 / 简洁图文卡片。
  - 首次上岛自动展开、应用内自动撤下、暂停自动撤下、无歌词时回退歌名+歌手。
- 兼容 **HyperLyrics Enhanced / Lyricon Provider**（Lyricon Central 注册状态管理）与标准 MediaStyle 通知栏歌词（自定义通知栏左右按钮、原生歌词图标 `ic_media_lyrics_on/off`）。

**E. 背屏播放器**：AMOLED 纯黑背景、主题跟随主屏幕、浅色/深色/跟随系统、歌词大小与行距、显示音量控件、左右滑动切歌、显示歌词时常亮（实验性功耗提示）。

### 2.7 歌词分享海报设计（`k04` 24 套模板 + `uy3` 12 款滤镜）

**24 套模板**（枚举 `k04`）：
- **12 套独立排版模板**（`share_tpl_*`）：
  **极光流光、封面弥散、黑胶唱片、素雅纸笺、瑞士网格、拍立得、沉浸舞台、深夜墨韵、落日胶片、森屿晨雾、深海潮汐、霓虹声波**。
- **12 套主题同款模板**：与 12 套歌词主题（模糊、深潜星海…3D 东京）一一同名对应的视觉模板。

**12 款色彩滤镜**（`uy3`）：
默认、**徕卡 M3、徕卡 M9、徕卡 M10R、千禧年、阿宝色、富士 NC、柯达金 200、电影青橙、宝丽来褪色、高反差黑白、赛博霓虹**。

**排版与导出参数**：字体选择（含自定义字体文件）、行距 4 档（紧凑 / 标准 / 宽松 / 疏朗）、显示封面与曲目信息、显示笔记（带 `NOTE` 角标）、显示 `AURA PLAYER` 品牌行、自定义背景图+背景模糊度、导出圆角图片、图片质量 5 档（极低/低/常规/高/极高）。保存方式支持存相册、另存为、直接分享（`vx3`）。

### 2.8 补丁层 UI 色板与几何规范（`aurabuyfix.AuraUiKit`）

补丁层原生 View 页面（喜欢/已购/报告/弹层等）使用固定色板，**与主程序 Material You 动态取色相互独立**（改主色时需注意这一点）：

| 角色 | 浅色模式 | 深色模式 |
|---|---|---|
| 主题强调色 Accent | `#3482FF`（明亮蓝） | `#62A0FF`（浅蓝） |
| 页面底色 PageBg | `#F5F6F8` | `#0B0C10` |
| 卡片底色 CardBg | `#FFFFFF` | `#1B1D24` |
| 主文字 TextPrimary | `#17181C` | `#F2F3F7` |
| 次文字 TextSecondary | `#6E7380` | `#A0A4B0` |
| 分隔线 Divider | 深色 12% alpha | 白色 12% alpha |

- **圆角规范**：大卡片圆角 **24 dp**，内层元素圆角 **16 dp**。
- **分段控件**（`LiquidGlassTabs`）：外层玻璃容器 + 内层选中玻璃胶囊（双层折射，外容器折射 10dp/12dp、选中胶囊 8dp/10dp，模糊 0dp），内边距 3.5dp，字号 13.5sp，Tab 文字未选中色 `#6B717E`（亮）/ `#998DA2` 级别灰紫（暗）。

---

## 三、动画与动效清单（含精确参数与代码位置）

### 3.1 页面级转场与一镜展开（核心招牌动效）

| 动效名称 | 开关与可调参数 | 具体实现与参数 | 代码位置 |
|---|---|---|---|
| **一镜展开 / 收起（无缝容器转场）** | 开关 `seamless_animation_enabled`（关闭后回退经典“滑动 + 淡入”）；**动画速率** `seamless_speed`（如 `1.00x` 滑块）；**背景压暗** `seamless_dim`（0–100%）；**展开背景模糊** `seamless_backdrop_blur`；**3D 透视倾斜** `seamless_tilt` | 卡片/封面位置展开为正在播放页，过程中底层页面做渐变模糊与压暗，卡片附带轻量 3D 旋转倾斜，收起时逆向回收 | Compose 侧：设置面板 `xx0.java` / `xh.java` / `ph.java`；播放器展开态 `qh5.java` |
| **静止时限制 60Hz（省电联动）** | `limit_idle_refresh60` 开关 | 仅在一镜转场期间释放高刷（120Hz），转场结束立即请求 60Hz；关闭则始终跟随系统刷新率 | 设置搜索项 `ad6.java` |
| **预测性返回动画（Predictive Back）** | `predictive_back` 开关 + `back_maximum`（最大进度百分比） | 手势返回时页面跟手预览缩放/偏移，松手回弹或完成关闭 | 设置键映射 `m.java`（`back_maximum` / `predictive_back`） |
| **补丁层已购/Web 页“一镜展开”**（`BuyAnim`） | 受 `seamlessEnabled(context)` 开关约束，速率受 `speedVal` 缩放 | **进入 460ms / 退出 360ms**（打断中途反向时用 `remainMs` 按比例折算剩余时长，最短 120–150ms，最小速率因子 0.3）；缓动 **`APPLE_EASE` = cubic-bezier(0.32, 0.72, 0.0, 1.0)**；锚点默认屏幕比例 (0.878, 0.5804) 或触点；收起最小缩放 `END_SCALE=0.075`；背景压暗 `DEFAULT_DIM=0.32`；Web 加载完成才揭幕（超时 1600ms / 硬上限 8000ms）；支持 Android 13 `OnBackInvokedCallback` 返回手势接管 | `aurabuyfix/BuyAnim.java` |
| **听歌报告 / 弹层展开动画** | 复用 `APPLE_EASE` 与 `FAST_OUT_SLOW_IN (0.4, 0, 0.2, 1)` | 报告页内联展开/收起（`ReportInline`），卡片缩放+透明度+位移联动 | `aurabuyfix/ReportUi.java`、`ReportInline.java`、`BuyOverlay.java` |

### 3.2 窗口级 Activity 转场 XML（`res/anim/aurabuy_*.xml` + `styles.xml`）

- **`Theme.Aura.Web` 默认动画组 `AuraWebWindowAnimation`**：右推入 `push_in_right` / 左推出 `push_out_left` / 左淡入 `pop_in_left` / 右淡出 `pop_out_right`（`interpolator="fast_out_slow_in"`，快速档 **170ms**，慢速档时长不同）。
- **额外内置 3 组可选风格**：
  - `AuraWebWindowAnimationFast`（快速缩放推入）
  - `AuraWebWindowAnimationSlow`（慢速推入）
  - `AuraWebWindowAnimationClassic`（经典 **270ms** `decelerate_cubic`：`12%p` 横向位移 + 0→1 透明度渐变，返回时对称反向）。
- 其中 `push_in_fast` 的缩放曲线非常特别：X 轴 `0.34→1.0`、Y 轴 `0.58→1.0`、中心点 50%（类似 iOS/快捷指令弹出缩放）。
- 主窗口 `Theme.Aura`：父主题 `Theme.DeviceDefault.NoActionBar`，`windowBackground=#FFF5F4F8`，`colorAccent=#FF7962D9`（紫罗兰），状态栏/导航栏透明、`windowLightStatusBar=true`，`windowSplashScreenAnimatedIcon=@drawable/aura_splash_blank`（**空白启动图标**，刻意去掉启动图标动画避免闪烁）。

### 3.3 切歌封面转场动画（8 种，`cb1` 枚举）

设置项「正在播放 → 切歌时的封面动画」（`player_cover_animation`）：
**默认 `DEFAULT` / 卡片 `CARD` / 模糊 `BLUR` / 覆盖 `COVER` / 翻页 `PAGE` / 堆叠 `STACK` / 垂直翻转 `VERTICAL_FLIP` / 水平翻转 `HORIZONTAL_FLIP`**。
- 渲染入口：`dm2.b(...)`（`dm2.smali` 中 `cb1` 分支，负责不同切换模式的位移、缩放、旋转、模糊度计算）、`gd5` / `gu3` / `jc5` / `qh5`。
- 默认模式配合 `player_swipe_tracks`（左右滑动切歌手势）与封面分页手势联动。
- **补丁层封面切换叠加效果 `CoverOverlay`**（针对部分封面容器）：
  - 新封面 **620ms 擦除揭示**（`WIPE_MS=620`，缓动为三次方 easeInOutCubic：`f<0.5 ? 4f³ : 1-(-2f+2)³/2`）；
  - 旧封面 **300ms 淡出**（`OLD_FADE_MS=300`），挂起状态超时 `1600ms` 自动清理；
  - 参考设计分辨率 1256×2760。

### 3.4 黑胶旋转与唱片机视效

- **黑胶旋转**（`hc5.smali` 逐帧角度累加器，在 `qh5` 主播放页中以两参构造 `i=3` 调用）：
  - 角速度 **20.0°/秒**，即 **18 秒一圈（约 3.33 RPM）**，角度对 `360.0f` 取模。
  - 帧间隔 `dt` 上限截断为 **0.05s（50ms）**，防止页面掉帧后唱片瞬间跳一大段角度。
  - 与播放状态绑定：播放时累加角度，暂停时停止推进（保留当前角度）。
  - `hc5` 其他分支常量还有 `120.0f`（快速旋转/加载）与 `600.0f` 相位模长（流光渐变相位）。
- **Coverflow / 平铺 3D 体感视差**：读取陀螺仪/加速度计倾角，实时驱动封面倾角 `rotationX/Y` 与分层 `translationZ/translationX` 位移，灵敏度滑块可调；不需要加载神经网络模型（区别于空间封面）。

### 3.5 逐字歌词与主题特效动画

- **逐字高亮 / 逐字流光扫光**：按 TTML / 逐字 LRC 时间戳计算每字进度，应用柔和高亮与羽化扫光（悬浮歌词设置中明确描述为“逐字时间轴歌词启用柔和羽化扫光，还原 Aura 歌词质感”）。
- **滚动与行级过渡**：当前行放大（各主题预置缩放约 `1.08x–1.15x`）、非当前行缩小并降低透明度/模糊（各主题参数不同，如余晖漫岸/深潜星海带背景虚化模糊），颜色插值平滑过渡（默认 `tween` 300ms，见下方通用动画工厂）。
- **11 种专属主题视觉特效**（`ty3`，随主题切换渲染器分支）：焦散光波、水面镜波动倒影、棱镜光刃斜切、空间透镜扭曲、赛博信号故障抖动、竖排书法行展开、星点星座连线生长、波普贴纸缩放弹跳、颜料晕染绽放、胶片光闸/片框曝光、3D 东京天际线推进（城市建筑分层 3D 视差、随时间/天气切换光影与雨雪粒子）。
- **自动沉浸与低功耗降级**：静置达到 `player_immersive_delay` 后进入沉浸（淡出非必要控件），低功耗模式下直接关掉歌词模糊、发光、逐字动效与背景模糊，锁定 30Hz；模拟 AOD 则 15 秒后纯黑按行静态刷新。

### 3.6 列表入场、错峰与切换动效（补丁层 `ArtFx` / `FavTabMotion`）

- **`ArtFx` 列表行错峰入场**（在推荐/收藏等列表首次出现或触发批量刷新时注入）：
  - 单行时长 `ROW_DURATION_MS = 420ms`；
  - 横向滑入位移 `ROW_SLIDE_DP = 46dp` + 纵向抬升 `ROW_LIFT_DP = 10dp` + 透明度淡入；
  - 行间错峰延迟 `ROW_STAGGER_MS = 65ms`，单轮最多 `20` 行，触发窗口 `8000ms`；
  - 缓动 **`cubic-bezier(0.4, 0.0, 0.2, 1.0)`**（标准 FastOutSlowIn）；
  - 通过反射调用 Compose `Animatable`（`fe.b`）、`tween`（`le0.t0`）与 `alpha` / `offset` 修饰符实现；尊重系统“动画缩放为 0”设置（`ValueAnimator.areAnimatorsEnabled()`）。
- **封面加载淡入 `ArtFx.FadeEnt`**：图片解码完成后用 `ValueAnimator` 对封面层做平滑淡入，缓存命中时跳过动画（`cachedInitially`）。
- **Tab 内容切换 `FavTabMotion`**：`tween` 时长规格 + `fadeIn` / `fadeOut` + `together`（同时进出无先后间隔）的转场组合。
- **骨架屏**：`HomeRecSkeleton` 首页推荐未加载完成时显示占位骨架块。

### 3.7 触控按压与弹性反馈（补丁层 `AuraUiKit` / `SpeedCapsule` / `NativeGlassView`）

- **按钮/卡片按压缩放 `AuraUiKit.press(view, scale)`**：
  - 手指按下：**90ms** 缩放到目标比例，`DecelerateInterpolator`，同时触发系统触觉震动 `performHapticFeedback(1)`（受系统动画开关约束）。
  - 手指松开/取消：**220ms** 弹回 `1.0f`，插值器 **`OvershootInterpolator(1.4f)`**（明显回弹感）。
- **`SpeedCapsule` 倍速/定时胶囊**：使用 `OvershootInterpolator` 做弹出/缩放弹性动效；点击切倍速、长按切睡眠定时（弹提示 Toast）。
- **`NativeGlassView`**：包含 `DecelerateInterpolator` 与 `OvershootInterpolator` 的缩放/透明度反馈动画。

### 3.8 液态玻璃与材质微交互

- **底部导航液态玻璃胶囊**：选中胶囊随点击/滑动平滑位移与宽度变形（Compose 侧动画驱动）；液态玻璃着色器（`assets/aura_lens.agls`，Android Runtime Shader / AGSL）基于圆角矩形 SDF（`sdRoundedRect`）计算边缘折射偏移（`circleMap` 弧形凸透镜曲线）与**色散色差**（`chromaticAberration`），支持四个角独立圆角、折射高度、折射强度、深度效果参数。
- **Liquid Glass V26 / V27**：两套不同算法版本的液态玻璃实现（对应 `xm3` 枚举 26/27），差异在折射/混合计算管线。
- **Alive 材质融合动画**：`alive_demo_fused`（融合）与 `alive_demo_separated`（分开）+ `alive_demo_gap`（演示间距），用于演示两枚胶囊靠近时的平滑粘连融合（Gooey/Metaball 类效果），以及跟手光（手指位置驱动径向高光）、触摸形变（`alive_warp`）。
- **`LiquidGlassTabs`（补丁层分段栏）**：点击切换 Tab 时，选中玻璃胶囊 `ValueAnimator` 平移到目标位置（`slideAnim`），非动画模式下直接重排测量布局。

### 3.9 下拉刷新、加载与旋转动效

- **下拉刷新状态机**：文案随手势切换 `下拉刷新 → 松开刷新 → 正在刷新… → 刷新完成`（`nm2.java`）；补丁层 `RefreshSpin` 负责刷新指示器的旋转 `ValueAnimator` 与回弹（PathInterpolator 控制加减速）。
- **听歌报告刷新动画**：`REFRESH_SPIN_MS = 420`（420ms 旋转反馈）。
- **首页首次进入加载遮罩 `AuraUiKit.showHomeLoadingOnce()`**：每次冷启动仅显示一次，时长 **900ms**。视觉为全屏半透明薄纱遮罩（浅色/深色半透明黑）+ 居中 24dp 圆角卡片容器（最小宽度 120dp），随后自动消失（`dismissHomeLoading`）。
- **保存/导出/模型下载**：进度条/百分比进度更新与状态文案过渡。

### 3.10 动画技术底层（后续改动画要知道的工厂方法）

原版 Compose 动画规格在混淆类 `defpackage.le0` 中（已由反编译与 smali 双重验证）：
- **弹簧动画** `le0.r0(float dampingRatio, float stiffness, Object visibilityThreshold, int flags) → hp6`（即 `SpringSpec`）：
  - 默认 `dampingRatio = 1.0f`（无过冲弹性）、`stiffness = 1500.0f`（中速刚度）、`visibilityThreshold = null`。
  - 代码中也存在 `dampingRatio = 0.85f`、`0.88f` 等带回弹的自定义弹簧（如 `h7.smali` 中 `0.85f` 配 `360.0f` 的弹簧规格）。
- **补间动画** `le0.t0(int durationMillis, rv1 easing, int flags) → z97`（即 `TweenSpec`）：
  - 默认 `durationMillis = 300`、默认 delay `0`（flags bit2 控制）、默认缓动 `tv1.a`（线性或标准 Easing）。
  - 补丁层通过反射调用它的签名：`le0.t0(int, Class.forName("rv1"), int)`（见 `ArtFx.ensure()`、`FavTabMotion.prepare()`）。
- **帧动画循环**：`hc5` 中通过每帧时间戳 `Long` 回调（`withFrameNanos` 类循环）手动累加角度/相位，不走 `rememberInfiniteTransition` 字符串标签。

---

## 四、原生库与材质渲染补充

| 库 / 资产 | 作用 | 与 UI/动画的关系 |
|---|---|---|
| `libtensorflowlite_jni.so` + `libtensorflowlite_gpu_jni.so` | TFLite 推理与 GPU 代理 | Aura Sing 内置人声分离模型 `assets/vocalsep/mss-model.tflite`（MSS 音乐源分离） |
| `libffmpegJNI.so` | FFmpeg 解码 | 无损/多格式音频解码、波形与静音边界分析 |
| `libaura_usb_audio.so` | USB 独占音频输出 | 独占 DAC 时音量条与挖孔光环音量显示 |
| `libkugou_server.so` | 内置酷狗概念版本地服务 | 本地 127.0.0.1 接口签名与二维码登录 |
| `assets/aura_lens.agls` | AGSL 折射着色器 | 液态玻璃边缘凸透镜折射 + 色散的核心 shader（改动液态玻璃质感直接改它） |
| `org.jaudiotagger` | 音频元数据读写 | 本地标签编辑器、封面提取与取色 |
| `androidx.media3` + `work` | 播放内核与后台任务 | 播放队列、下载 Worker |

---

## 五、后续增删功能 / 改动画的代码地图与工具链状态

### 5.1 工作区已备好的目录与工具（全部实测通过）

工作目录：`D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\`
- `apk_decoded/`：apktool 完整解码目录（含 smali、smali_classes2、res、assets、manifest），可直接修改后用 apktool 重打包。
- `jadx_out/sources/`：jadx 反编译的 Java 参考代码（阅读逻辑用，不可直接编译回去）。
  - 补丁层源码：`jadx_out/sources/aurabuyfix/*.java`（未混淆，极好读）。
  - 混淆映射辅助：`analysis/key_zh.json`（1823 个设置/文案键 → 中文默认值）、`analysis/enums.txt`（149 个枚举类及全部常量名）、`analysis/cn_strings.txt`（含中文字符串的文件索引）、`analysis/en_keys.json`（英文多语言词典）。
- `tools/`：
  - `apktool.jar`（2.9.3，Java 8 运行）——已实测 `b` 重打包成功生成 35MB APK。
  - `jadx/`（1.4.7）——用于查看反编译 Java。
  - `r8-java8.jar`（R8/D8 3.3.75，Java 8 可跑）——支持把 `javac` 编译的 `.class` 打包成 `.dex` 注入到 `smali_classes2` 对应的 dex 中，实现**用 Java 写新功能，避开混淆 Compose smali**。
  - `apksig.jar`（8.5.2，取自本机 Gradle 缓存）+ `tools/signcli/SignApk.java`（已编译好 `.class`）——已实测完成签名并通过 `ApkVerifier` 校验（v3 scheme，满足 minSdk 33 的 Android 13+ 设备）。
  - `tools/debug_pkcs12.keystore`（alias `androiddebugkey`，storepass / keypass 均为 `android`）。
- 一键签名命令（Windows bash）：
  ```bash
  java -cp "tools/apksig.jar;tools/signcli" SignApk tools/debug_pkcs12.keystore android androiddebugkey android <输入未签名.apk> <输出签名.apk>
  ```

### 5.2 关键类与 smali 速查表（按修改目标索引）

| 修改目标 | 主要位置 |
|---|---|
| 主界面皮肤 / 底栏材质 / 主题色设置 UI | `gv4`（播放器外观设置页）、`rh`（主题颜色设置）、`jx2` / `xx0`（外观设置面板）、`oh`（外观配置状态类） |
| 播放页 7 种背景主题 / 黑胶 / 封面动画分支 | `qh5`（正在播放主界面）、`dm2`（封面与背景绘制、切歌动画 `cb1` 分支）、`hc5`（旋转累加器）、`ej5`（主题枚举） |
| 歌词主题参数 / 文字特效 | `an2`（12 套 `d14` 参数）、`b14`（主题枚举）、`ty3`（特效枚举）、`ak2`（歌词设置与东京场景、主题列表 `h0()`） |
| 一镜展开速率/压暗/倾斜/60Hz 限制 | 设置项定义 `ad6` / `xx0` / `xh`；补丁层 Web 页转场 `smali_classes2/aurabuyfix/BuyAnim.smali`（常量直接可改：460、360、0.075、0.32 等） |
| 切歌封面擦除与错峰入场 | `smali_classes2/aurabuyfix/CoverOverlay.smali`（620ms 擦除 / 300ms 淡出）、`ArtFx.smali`（420ms / 65ms / 46dp / 10dp / 20 行上限） |
| 音频律动的颜色、位置与曲线 | `smali_classes2/aurabuyfix/AudioViz.smali` |
| 进度条 4 种样式 | `smali_classes2/aurabuyfix/AuraProgress.smali`（另有 `aura_qq_progress` 配置） |
| 补丁层配色 / 圆角 / 按压回弹 | `smali_classes2/aurabuyfix/AuraUiKit.smali`（色值常量、24dp/16dp、90ms/220ms、`OvershootInterpolator(1.4)`） |
| 液态玻璃折射 shader | `apk_decoded/assets/aura_lens.agls`（直接改 AGSL 参数或公式后重打包，无需编译 Java） |
| Activity 窗口动画 | `apk_decoded/res/anim/aurabuy_*.xml`、`res/values/styles.xml` |
| 桌面小组件样式与布局 | `res/layout/widget_*.xml`、`res/drawable/widget_*.xml`、小组件绘制类 `fj7` / `h05` / `jm2`（`lm1` 为配置数据类） |
| 文案与多语言 | 中文默认值在代码 `rm2.e0("key", "中文")` 调用点；英文/日文覆盖在 `assets/languages/en.json` 和 `ja.json` |

### 5.3 风险提示（改包前必须清楚）

1. **包名冲突与覆盖安装**：
   - 包名 `com.tencent.qqmusic` 与腾讯官方 QQ 音乐完全相同。若用户手机装有官方 QQ 音乐，此包无法共存（除非先卸载官方版）。
   - 我们重打包后用的是本地调试证书签名，与当前 APK 原签名（原包为 `ANDROIDD.RSA` 调试证书）**不同**。Android 不允许不同签名覆盖安装，**安装修改版前必须先卸载旧版**（应用内本地数据、歌单、缓存、设置会被清除，需提前用设置里的“设置备份”导出）。
   - 如果后续所有修改都用同一个 `tools/debug_pkcs12.keystore` 签名，则我们生成的版本之间可以互相覆盖升级。
2. **QQ 音乐官方登录**：包名和签名白名单校验可能导致官方登录 SDK 回调失败（当前包本身就是二改签名，作者提供了内置网页/酷狗本地服务登录等替代路径）。
3. **Compose 反编译局限**：jadx 对部分复杂 Compose 方法报 `Method not decompiled`，因此改 Compose 动画/布局时**必须以 `apk_decoded/smali/` 为准**，不要拿 `jadx_out` 的不完整代码去覆盖 smali。
4. **新增功能的稳妥路径**：对于“增删功能”，优先模仿 `aurabuyfix` 的做法——**用 Java 写新类，用 `javac` + `D8` 编译成新的 dex 文件（例如 `classes3.dex`）放进 APK**，再通过极少量 smali Hook 挂进现有界面或设置页。这比在 R8 合并过、字符串类名全是 `a/b/c` 的 Compose smali 里硬改要可靠得多。
