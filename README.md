# MelodyMusic

MelodyMusic 是一款「本地与云端一体化高解析度音乐播放器」的二次修改版本，**并非原创项目**。本项目的基础框架与绝大部分功能来源于上游开源播放器 **[Aura Player](https://github.com/ColdP/AuraPlayer)**（作者 **ColdP / btm_m**），并借鉴二改分支 **[AliveSmusic](https://github.com/1989930042-pixel/AliveSmusic)** 的材质与酷狗音乐协议接入继续深度定制，集成 QQ 音乐、网易云音乐、酷狗等多音源能力，对界面材质、动画、多音源体验、灵动岛/锁屏歌词、人声伴奏分离与检查更新等进行了大量改造。

本仓库托管项目的**定制 Java 源码模块、构建/签名/校验脚本、历史补丁脚本、设计与交接文档**，并通过 **GitHub Releases** 分发两个已签名的最新安装包。

## 二次修改说明与致谢

本项目的代码与功能来源关系如下：

- **原始上游：Aura Player**
  - 作者：**ColdP**（GitHub 显示名 `btm_m`），仓库 [`ColdP/AuraPlayer`](https://github.com/ColdP/AuraPlayer)，包名 `btm.m.auraplayer`，采用 `AGPL-3.0-or-later` 开源。
  - 贡献范围：提供项目的基础框架与绝大部分功能来源（本地媒体库、云端连接架构、MIUIX 界面体系、播放页与歌词引擎与3D Cover Flow等核心能力）。
- **二改基础：AliveSmusic3.9.6.1**
  - 二改作者：GitHub [`1989930042-pixel`](https://github.com/1989930042-pixel/AliveSmusic)（酷安 `u/5232499`）。AliveSmusic 本身也是 Aura Player 的二次修改版。
  - 贡献范围：本项目参考其**酷狗音乐协议服务接入**与**Alive 材质**（`libkugou_server.so`）原始来源于 [`zzyoxml/md3Music`](https://github.com/zzyoxml/md3Music) 
- **上游关联组件**
  - 玻璃组件、导航动画、关于/捐赠页布局与空间封面视差管线参考了 ColdP 的 [HyperChanger](https://github.com/ColdP/HyperChanger) 与 [HyperChanger Depth Wallpaper](https://github.com/ColdP/HyperChanger-Depth-Wallpaper)。
  - 逐字歌词与动态封面、歌词匹配参考了 [HyperMusicCover](https://github.com/zyl6932/HyperMusicCover) 与 [HyperLyrics Enhanced](https://github.com/juren233/HyperLyrics-Enhanced)。
  - 界面与材质基于 [MIUIX](https://github.com/compose-miuix-ui/miuix)、[Backdrop / Shapes](https://github.com/Kyant0/AndroidLiquidGlass)、[Mochi Compose](https://github.com/feice11/mochi-compose)、[SoftGlass](https://github.com/ColdP/SoftGlass)、[COUI-Kit](https://github.com/ItosEO/COUI-Kit)、[OneUI_Kit](https://github.com/TGP258/OneUI_Kit) 等开源组件；首页结构与排序参考 [Retro Music](https://github.com/RetroMusicPlayer/RetroMusicPlayer)。
  - 云端接口参考 [NeteaseCloudMusicApiEnhanced](https://github.com/NeteaseCloudMusicApiEnhanced/api-enhanced) 与 [QQMusicApi](https://github.com/jsososo/QQMusicApi)；人声分离相关涉及 Demucs、UVR / MDX-Net 等开源模型生态与端侧推理运行库。
- **MelodyMusic 自身的修改部分**
  - 本仓库由 `iley127425658` 维护，自行修改和新增的代码集中在三音源切换与统计合并、浅色渐变胶囊、花体品牌视觉、一镜展开路由扩展与动画调校、冷启动人声分离无杂音保护、在线检查更新、闪退修复以及共存版构建链等方面。

完整的逐项归属、作者与许可证对照见 [`NOTICE.md`](NOTICE.md)。

## 下载与版本（V5.0）

前往仓库右侧 **发布**（标签 `V5.0`）下载（官网：https://iley127425658.github.io/melodymusic/）。Releases 同步保留 `V4.2.1`、`V4.2.2`、`V4.3.1`、`V4.3.2`、`V4.3.5`、`V4.4`、`V4.5` 与 `V5.0` 各版本双包（V4.5 之后的人声分离、氛围声与播放修复统一收录于 V5.0）：

| 版本 | 安装包文件名（Release 附件） | 包名 (`applicationId`) | `versionName` | `versionCode` | 应用名（桌面图标） | 用途 |
| --- | --- | --- | --- | --- | --- | --- |
| 独立版 | `MelodyMusicV5.0-coexist.apk` | `com.melodymusic` | `V5.0` | `3000212` | `Melody Music` | 独立包名与图标，可与官方App同时安装，数据目录相互独立 |
| 同名版 | `MelodyMusicV5.0-qq.apk` | `com.tencent.qqmusic` | `V5.0-qq` | `3000212` | `QQ音乐` | 针对**ColorOS系统锁屏歌词**优化 |

- 两个安装包使用同一签名证书（证书 SHA1：`CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D`，纯 v3 签名），V5.0 的 `versionCode` 均为 `3000212`，可在同签名下平级覆盖更新且不丢失数据（早期 V4.2.1 / V4.2.2 的 `versionCode` 为 `3000206`）。
- 独立版的文件级差异：Manifest 包名、自定义 Provider `authorities` 改为 `com.melodymusic`、`versionName` 改为 `V5.0`、`android:label="Melody Music"`、界面与 smali 中硬编码版本串同步为 `V5.0`。独立版基于同名版构建树临时叠加生成，构建后自动恢复同名版树。
- 压缩打包差异：`AndroidManifest.xml` 设 `android:extractNativeLibs="true"`，`classes*.dex`、`lib/**/*.so`、`assets/vocalsep/mss-model.tflite` 改为 deflate 压缩存储（安装时由系统解压到应用 lib 目录），功能与版本号不变。
- V5.0 安装包已重新压缩至 18.34 MiB（19,227,539 字节，原 34.32 MiB），以便通过 jsDelivr CDN（单文件上限 20 MB）分发；SHA256：
  - 独立版 `MelodyMusicV5.0-coexist.apk`：`c380a5525b5a06689d4a961ec5134b82e9e8fccdeccf443ac73b0558826a6699`
  - 同名版 `MelodyMusicV5.0-qq.apk`：`90ce9b1361b96b1b08a931c316127aa71591654a15626a91ab9b46a9b0af93e7`

## 应用内检查更新（GitHub Releases 驱动）

应用内「关于 MelodyMusic」卡片右侧的 **「检查更新」** 胶囊按钮由 `GhUpdater.java` + `CheckUpdateUi.java` + `UpdateDownloader.java` 实现：

- 默认 GitHub 账号：`OWNER = "iley127425658"`，本仓库为 `iley127425658/melodymusic`（自动发现逻辑对名为 `melodymusic` 的公开仓库优先级最高，也兼容 `OWNER + "/MelodyMusic"` 直接候选）。
- 通过公开 GitHub REST API 拉取 Releases 列表，忽略 `draft` / `prerelease`，按数值段比较 `versionName`（如 `5.0 > 4.5`）；直接请求失败或遇到 API 频率限制（HTTP 403/429）时自动改走 `https://gh-proxy.com/` 备用通道重试；按当前包名自动匹配附件：同名版选 `-qq.apk`，独立版选 `-coexist.apk`。
- 通过内置应用下载器 `UpdateDownloader` 下载：优先走 `cdn.jsdelivr.net` 的 `downloads-v50` 分支 CDN 加速直链（`https://cdn.jsdelivr.net/gh/iley127425658/melodymusic@downloads-v50/<文件名>`，安装包已压缩至 18.34 MiB 以满足 jsDelivr 单文件 20 MB 上限），依次回退 `raw.githubusercontent.com` 的 `downloads` 分支、GitHub Release 直链与 `gh-proxy.com` 镜像，并并发测速排序、4 路 HTTP Range 分块并行与断点续传、SHA-256 与文件大小校验、前台通知栏进度（完成后通知点击拉起安装）、设置页下载进度卡片；远端 `update_mirrors.json` 镜像配置也改由 jsDelivr 拉取；失败或超时支持一键「用浏览器打开发布页」兜底，缺少「安装未知应用」权限时跳转系统设置引导，安装通过内置 `UpdateFileProvider` 授权临时读取 APK。
- 原生 `f53` 更新检查接口桥接到 GitHub 结果（远端较新时返回 `localVc + 1` 的合成 code 通过原生比较，真机包 `versionCode` 始终不变）。
- **发布新版时的约定**：新建一个非草稿、非预发布的 Release，Tag 写目标版本号（例如 `V5.0`），同时上传同名版附件 `MelodyMusicV5.0-qq.apk` 与独立版附件 `MelodyMusicV5.0-coexist.apk`（后缀供两端各自稳定选包），并把两个 APK 同时推送到 `downloads` 与 `downloads-v50` 分支（`downloads-v50` 固定供本版应用内更新与官网 jsDelivr CDN 直链下载使用，单文件需小于 20 MB；更新该分支后需调用 purge.jsdelivr.net 刷新缓存）。

## 本版本（V5.0）近期改动摘要

- 应用内检查更新容错：GitHub REST API 请求失败、超时或触发频率限制（HTTP 403/429）时自动切换 `gh-proxy.com` 备用通道重试，不再出现「检查更新没反应 / 更新不出来」。
- 下载线路提速：APK 重新压缩分发（约 18.3 MB，原 34.3 MB），应用内更新与官网下载优先使用 `cdn.jsdelivr.net` CDN 加速直链（`@downloads-v50` 分支，实测约 3 MB/s），依次回退 raw 直链、GitHub Release 直链与 `gh-proxy.com` 镜像；远端 `update_mirrors.json` 也改为经 jsDelivr 获取；移除已失效的 ghfast.top / ghproxy.net / mirror.ghproxy.com 镜像配置，避免测速等待与连接失败。
- 人声伴奏分离修复：修正总开关开启但强度处于 0.5 中性值导致完全不处理音频的问题（首次启动一次性迁移到有效强度）；并在 `nn5` 音频旁路分支补上人声分离处理调用，使绕行音效路径的曲目也能正常分离。
- 播放稳定性修复：修正 V4.8 分离处理使用 `ByteBuffer.duplicate()` 导致下游缓冲区位置未消费、每首歌一播就切歌的问题，改为原地处理并保留 position/limit；同时修复 V4.6 启动迁移寄存器错误导致的启动页卡死。
- 伴听氛围声默认关闭：`AmbientSynth` 增加一次性迁移，老用户升级后默认关闭伴听氛围声（跟随播放偏好保留，需要时可在播放页菜单手动开启）。
- 版本与升级：版本名升级为 `V5.0` / `V5.0-qq`，`versionCode` 保持 `3000212`，同签名覆盖安装不丢数据。

## 历史版本（V4.4）改动摘要

- 智能换源修复：修复智能换源打分阶段原曲引用在协程恢复路径被重置为空、导致候选全部被判无效的问题；修复后 QQ 音乐受限或收藏曲目可自动换源至酷狗 / 网易云音乐正常播放。
- 智能换源匹配与容错：搜索匹配结果剥离 HTML 高亮标签并提高精确标题权重，放宽歌手与时长筛选边界；智能换源搜索超时调整为 6s / 6s / 8s，新增换源评分诊断日志与外部诊断文件自动导出。
- QQ 音乐播放鉴权增强：QQ vkey 解析改由改包侧 `QqVkeyBridge` 直接复用 WebView 登录态 Cookie，减少收藏曲与受限曲目出现 `UNAVAILABLE_SONG` 的情况。
- 酷狗登录与换源健康：完善酷狗登录态修复与保活（`KugouLoginFix` / `KugouSessionKeeper` / `KugouHeal`），登录态失效时自动修复，换源前清理试听缓存与负缓存，提高换源成功率。
- 高级设置页顶栏动画：进入设置 → 高级页时大标题随滚动手势平滑折叠为小标题与磨砂顶栏，划回顶部恢复展开状态，过渡与其它设置二级页保持一致。
- 版本与升级：版本名正式升级为 `V4.4` / `V4.4-qq`，`versionCode` 保持 `3000212`，同签名覆盖安装不丢数据。

## 历史版本（V4.3.5）改动摘要

- 顶部模糊补齐：所有界面顶部状态栏区域补上一块与顶栏毛玻璃观感一致的渐变模糊条，覆盖状态栏高度并在下方平滑渐隐融入原生玻璃，修复最上方一条区域清晰无模糊的缺口。
- 搜索分类栏整理：分类标签等宽铺满整行，显示「综合 / 单曲 / 专辑 / 艺术家 / 歌词」，移除「歌词」被裁出屏幕的问题，并隐藏多余的「声音」「博客」。
- 搜索页毛玻璃与搜索框：保持约 80% 通透度、底色与底栏统一为 `#F3F3F7`，消除底部色差、接缝与右侧残影圆环；搜索框左右边距对称。
- 酷狗登录稳定性：修复酷狗音乐登录态频繁失效，登录信息保存与应用启动时自动修复登录态。

## 历史版本（V4.3.2）改动摘要

- 搜索弹层重做：改为约 2/3 屏底部弹层，顶部 24dp 圆角与居中拖拽短横线，支持下滑把手、点击遮罩与返回键关闭；保留标题、返回箭头、一镜展开与遮罩模糊 / 变暗 / 透明度设置，删除本地 / 云端分段行并强制三平台云端聚合。
- 新增「按歌词搜」：搜索框常驻 32dp 图标按钮，开启后隐藏分类 Chips，并发请求网易云与 QQ 音乐歌词接口并去重合并，结果行展示歌名 + 歌手与命中歌词片段，不画平台胶囊；空结果使用歌词专属心跳空态。
- 聚合结果与渐进加载：首屏只展示 5 条，滑到底部每次追加 10 条，缓冲用完后继续走原生加载更多；切词、切分类、切歌词模式均重置回 5 条；首屏前 6 行轻量上移淡入错峰，加载中使用 5 行中性骨架，加载更多时保留已有列表不闪骨架；结果行副标题改为行首半透明胶囊 + 平台色小圆点。
- 搜索结果排序：按版本等级「原创 > Live 现场 / 演唱会 / 不插电 > 其他版本（翻唱、翻奏、伴奏、纯音乐、DJ、Remix、加速降速等）」排序；同一等级内平台顺序固定为 QQ 音乐 > 网易云音乐 > 酷狗音乐，并保持各平台内部原有顺序；结果按顺序拼接而非轮询穿插。
- 搜索弹层毛玻璃与底部衔接：保持约 80% 通透度的浅毛玻璃底色 `#F3F3F7`，底部约 14% 弹层高度内由模糊平滑过渡到统一底色再纯色收尾，消除底部色带与割裂感。
- 搜索动画统一：打开进入、拖动回弹、取消与输入法升降统一使用 240ms / 200ms 时长与 ease-out 曲线；入场缩放 0.95 → 1、上浮 22dp、前 40% 渐显；拖动超过阈值先下滑 200ms 再关闭。
- 稳定性与视觉修复：修复顶部模糊在状态栏区域露白 / 露原图的问题；修正音频可视化封面态绘制门控；心动页骨架加载内边距与骨架样式微调；整合微信 / QQ 外部「分享到 App」分享直达与电台卡光斑去色柔光化。

## 历史版本（V4.2.2）改动摘要

- 搜索页基础优化：2/3 屏底部弹层、按歌词搜入口、首屏 5 条渐进加载、骨架屏与心跳空态。
- 分享直达与光斑优化：微信 / QQ 分享链接直达与跨源救援，电台卡紫粉光斑去色柔光化。
- 顶部模糊重做：去掉临时叠加方案，改为纯软件模糊 / PixelCopy 采样路线并加深模糊过渡。

## 历史版本（V4.2.1）改动摘要

- 音频可视化封面态绘制门控修正。
- 心动页骨架加载内边距与骨架视图微调。
- 顶部模糊过渡与状态栏区域连续模糊修复。

## 历史版本（V4.1.0）改动摘要

- 定位当前播放悬浮按钮：歌单内新增「定位当前播放」悬浮入口，点击平滑滚动至当前播放行并播放内缩圆角细框强调动画；按钮采用更通透的浅色半透明材质，支持外部点击与列表滑动自动收起。
- 收藏页合并与「我喜欢」横幅：QQ 音乐「我喜欢的音乐」置顶为顶部横幅主入口，仅本地「喜欢」歌单使用专属粉色爱心封面；三平台收藏专辑合并展示、按专辑与歌手去重且不展示平台角标；点击卡片统一走原生一镜展开覆盖转场。
- 心动页飞入动画：心动页歌曲加载补齐与首页一致的封面飞入过渡效果。
- 界面整体缩放覆盖原生自研视图：新增自研界面字号缩放（2dp–64dp），自研原生页面与弹窗文字实时跟随「界面整体缩放」设置变化，间距、圆角与图标尺寸保持不变。
- 内置多镜像断点续传下载器：更新下载迁移为应用内自研下载器，支持多镜像并发测速与手动镜像配置、分块断点续传、SHA-256 与大小双重校验、通知栏与设置页进度展示、未知来源安装权限引导与浏览器兜底。
- 云端搜索三平台聚合：云端搜索固定为网易云、QQ 音乐、酷狗三源并发聚合结果，按歌曲唯一标识合并去重并交错排序，单源异常不影响其余平台；设置页隐藏「云端搜索源」选项行，搜索前自动持久化「全部」配置。

## 历史版本（V4.0.0）改动摘要

- 伴听氛围声原生归位：重做为贴近原生的暖米色贴底底部面板，撤掉播放页浮动小胶囊，入口放入播放页「...」菜单「音效」行下方；名称统一为「伴听氛围声」，支持跟随播放开关与黑胶/雨夜/冬日/深海预设，USB DAC 独占等导致环境声通道初始化失败时显示提示并退避重试，避免反复重建线程。
- 音频可视化修复与停帧省电：封面态实时更新 `PlayerMode` 判定并唤醒频谱视图，封面下正常绘制；进入歌词、播放队列或列表页立即隐藏并停止帧重绘，同时移除每帧 View 树扫描与逐帧调试日志拼接。
- 播放页菜单与设置页瘦身：「批量下载歌曲」「批量补全歌曲信息」移至播放页菜单原生行，移除「混音交接保护」入口与底包未命中的占位卡片，清理 `#编号`、LRU、vkey、底包锚点等调试文案。
- 三平台登录态自检：新增原生「三平台登录状态」设置行与底部自检面板，显示 QQ 音乐、酷狗、网易云当前登录状态，支持直达官方网页登录重登（QQ/网易云）与酷狗 Cookie 保存（`LoginRelayActivity`）。
- 流量与运行内存优化：合并同一音频路径带签名参数变化的重复 Range 探测请求（`TrafficSaver`），注册内存回调在低内存时后台裁剪封面缓存（`MemGuard`），人声分离模型闲置 60 秒自动释放 native 引擎并在再次开启时懒加载恢复（`ModelIdleGuard`）。
- 双版本同步构建：同名版 `MelodyMusicV4.0.0-qq.apk` 与独立版 `MelodyMusicV4.0.0-coexist.apk` 同步包含上述全部改动，均由 `scripts/build_uifix38_both.py` 从同一构建树生成（仅临时替换包名与标签，构建后恢复同名版树）。

- 品牌与欢迎页：OOBE 欢迎引导页（`pz4`）蓝色大字改为 `MelodyMusic`（另一套 `tz4` 原本即为 `MelodyMusic`）。
- 三音源切换胶囊：网易云 `#FF6F82 → #FFB3BD`、QQ 音乐 `#3FD698 → #A3F0CE`、酷狗 `#55B0FF → #B3DCFF` 浅色系渐变；第 3 停靠点保留原色 RGB 并将 alpha 归零，同色系渐变到全透明，不会向黑色过渡发灰。
- 首页横幅问候区：图标 +「欢迎，/昵称」Row 增加 `16dp` 水平内边距，左边缘与下方歌曲封面、卡片左边距对齐。
- 关于页「检查更新」：替换原跳转入口，新增应用内浅色圆角检查/下载/安装弹窗与原生检查桥接。
- 闪退修复：修复 `vk0.d` 注入曲风行补全调用时覆盖 `Lbr` 类 `j` 方法的宽整型（`J`）参数寄存器对 `v14/v15` 高半导致 `Long Low / Reference High` 半对 `VerifyError` 的问题（将补全调用移至原方法调用之后、原生恢复寄存器之后），并全量审计同类注入无其他同类隐患；更早还修复了 `uu0` 注入覆盖 Compose `Unit` 返回寄存器的问题。
- 更多早期定制项（多音源听歌统计与收藏合并路由、首页用户卡隐藏、启动自动续播、心动页无限加载、设置色板、首页艺术字、ColorOS 锁屏歌词默认开启并去除入口、vivo 原子岛媒体协议桥接、无杂音分离守护等）详见 `docs/` 交接文档与 `patch_src/src/aurabuyfix/` 源码。

## 仓库目录结构

```
melodymusic/
├── README.md                      # 项目说明（本文件）
├── LICENSE                        # GNU AGPL-3.0-or-later 许可证全文
├── NOTICE.md                      # 上游来源、第三方归属与开源声明
├── .gitignore
├── patch_src/
│   ├── src/aurabuyfix/            # 自研注入模块 Java 源码（V4.3.2 定稿：搜索弹层与聚合排序、私人电台、听歌统计与海报分享、音频可视化、桌面图标切换、引导流程、设置 / 歌词页 / 进度条动效等）
│   ├── src_root/                  # 根包自研源码（PrRadioLambda）
│   ├── stubs/                     # javac 编译期桩类（CRef、HomeRecSkeleton、cd2，不打包进 DEX）
│   ├── icon_dark_res/             # 桌面深色款图标资源（图标切换功能素材）
│   ├── radio_res/                 # 私人电台卡片素材（黑胶唱片、唱片光效、播放 / 暂停图标）
│   ├── apply_b4_smali_overrides.py# 纯 smali 层补丁记录（ReportData 统计分流包装、i66 搜索闪退修复）
│   └── smali_overrides/           # V4.2.0 定稿精确 smali 快照：aurabuyfix/ 全量自研类 + SearchLock*、PrRadioLambda、rp、qr0、v50、vb3、btm/m/auraplayer/AuraApplication
├── analysis/
│   ├── apply_diag_hooks.py        # compile_java()：javac + D8 编译自定义 Java 为 classes3.dex 源
│   ├── build_mod.py               # apktool 重打包 + 注入 classes3.dex + apksig 签名
│   ├── verify_build.py            # 四项基线校验（3-dex、证书 SHA1、CRef 无泄漏、20 个受保护 smali）
│   ├── verify_reg_types*.py       # smali 寄存器类型一致性校验脚本
│   └── apply_*.py                 # 早期各代改动补丁脚本
├── scripts/
│   ├── build_both_v40.py          # 早期一键构建同名版 + 独立版（含版本/标签断言与四项校验）
│   ├── build_uifix38_both.py      # 早期双版本统一构建 + v3-only 签名校验 + DEX 审计
│   ├── build_v402_both.py         # 早期 V4.0.2 同名版 + 独立版构建
│   ├── build_v410_both.py         # V4.1.0 同名版 + 独立版正式构建（纯 v3 签名、包名/版本断言与 DEX 审计）
│   ├── build_v420_both.py         # V4.2.0 同名版 + 独立版正式构建（纯 v3 签名、包名/版本断言）
│   ├── v420/                      # V4.2.0 各阶段（b2~b10）最终补丁 / 编译 / 注入脚本，按编号顺序执行（内含说明 README）
│   ├── gen_dark_icons.py          # 桌面深色款图标生成脚本（输出到 patch_src/icon_dark_res）
│   ├── gen_radio_assets.py        # 私人电台卡片素材生成脚本（输出到 patch_src/radio_res）
│   ├── slim_resources.py          # 包体瘦身脚本（语言资源裁剪、PNG 无损转 WebP 统计）
│   └── patches/                   # 后期关键补丁脚本（含 patch_v410_tree.py、apply_b4_smali_overrides.py 等）
├── update_mirrors.json            # 应用内更新下载器远端镜像列表配置
├── tools/
│   ├── signcli/*.java             # SignApk（基于 apksig 的 v3 签名工具）与证书检查源码
│   └── dexcheck/DexMethodCheck.java
└── docs/                          # 构建指南、各轮方案与审计报告：
    ├── AliveSmusic_深度解析_动画与UI清单.md
    ├── BUILDING.md
    ├── HANDOVER_V4.0.2.md
    ├── HANDOVER_mod23_15.md
    ├── HANDOVER_mod23_20.md
    ├── MelodyMusic_V4.1.0第二批性能审计报告.md
    ├── V4.0.3三项改动方案.md
    ├── V4.0.3第二批改动方案_图标切换_包体瘦身_性能审计.md
    ├── uifix38_patch_notes.md
    ├── uifix39_patch_notes.md
    ├── 动效优化方案.md
    ├── 播放页进度条优化方案.md
    ├── 收藏页三平台歌单合并方案.md
    ├── 歌单定位当前播放悬浮按钮方案.md
    ├── 流量与运存优化方案.md
    ├── 私人电台优化方案.md
    ├── 私人电台方案.md
    ├── 设置优化方案.md
    ├── 搜索页优化方案.md
    ├── 歌单搜索框随滚动吸顶与按压缩放方案.md
    ├── 设计语言不统一清单.md
    ├── 音频可视化优化方案.md
    └── 首次欢迎流程优化方案.md
```

## 构建与验收速览

详细步骤见 [`docs/BUILDING.md`](docs/BUILDING.md)。V4.1.0 及更早版本的完整重放链保留在 `scripts/patches/`；V4.2.0 在已解包主树（`singfix_v3/dec_clean`）上按阶段增量补丁，最终由 `scripts/build_v420_both.py` 出双版本包：

```powershell
# 方式一：直接从 V4.2.0 定稿 smali 快照构建（自研类 + 宿主级覆盖整包覆盖到解包树）
#   将 patch_src/smali_overrides/ 下文件按相对路径覆盖到解包树的 smali*/ 目录
python scripts/build_v420_both.py

# 方式二：从补丁脚本按阶段重放（需先按 scripts/v420/README.md 改好本机路径常量）
python scripts/v420/b2_01_apply_icon_switch.py
...
python scripts/v420/b10_01_compile.py
python scripts/build_v420_both.py
```

构建完成后自动执行 `analysis/verify_build.py` 四项校验，并通过 androguard 断言包名、`versionName`、`versionCode` 与应用标签文本。

## 不纳入仓库的内容与安全说明

- **不包含**完整反编译产物 `apk_decoded/`（体量大且属于原始宿主 APK 的反编译内容，本仓库托管的是自研注入源码与补丁/构建链）、第三方工具二进制 jar/zip、`.class` 编译产物、临时解包校验目录（`analysis_tmp` 下的解包副本）。
- **不提交 keystore 签名文件**（如 `tools/AliveSmusic_debug.keystore` 等）与任何账号令牌；签名私钥请在本机 `tools/` 目录自行保管。当前构建使用的是 Android 调试证书（alias `androiddebugkey`），用于保证同签名覆盖安装兼容。

## 许可证与免责声明

本项目是 **Aura Player**（作者 ColdP / btm_m）及其二改版本 **AliveSmusic** 的衍生修改作品，整体沿用 **GNU Affero General Public License v3.0 or later（AGPL-3.0-or-later）** 许可证开源，全文见 [`LICENSE`](LICENSE)，第三方组件归属见 [`NOTICE.md`](NOTICE.md)。

- 上游 Aura Player 代码版权归 ColdP 及各贡献者所有；AliveSmusic 二改部分版权归 AliveSmusic 作者所有；其余第三方开源组件版权归各自作者所有。本项目仅对自身新增与修改的部分在 AGPL-3.0-or-later 许可下主张权利。
- 依据 AGPL-3.0-or-later，任何再分发本项目修改版 APK 或衍生版本的行为都必须保留许可证与上游署名、开放对应源代码并注明修改来源。本仓库公开的自研源码、补丁与构建脚本同样按 AGPL-3.0-or-later 提供。
- 本软件为个人兴趣制作的**非官方修改版**，与腾讯 QQ 音乐、网易云音乐、酷狗音乐及相关公司无任何隶属、授权或合作关系，也未经上游作者官方背书。「QQ 音乐」「网易云音乐」「酷狗音乐」等名称与商标归原权利方所有。
- 本项目不破解 VIP、付费曲库或其他会员权益，云端音源可用性取决于各平台接口与用户自身账号权限。仅限学习、研究与个人交流使用，请勿用于商业售卖、打包倒卖或其他侵权用途；使用者需自行承担使用第三方修改包的风险。
