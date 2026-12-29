# MelodyMusic

MelodyMusic 是一款「本地与云端一体化高解析度音乐播放器」的二次修改版本，**并非原创项目**。本项目的基础框架与绝大部分功能来源于上游开源播放器 **[Aura Player](https://github.com/ColdP/AuraPlayer)**（作者 **ColdP / btm_m**），并基于其二改分支 **[AliveSmusic](https://github.com/1989930042-pixel/AliveSmusic)** 系列版本继续深度定制，集成 QQ 音乐、网易云音乐、酷狗等多音源能力，对界面材质、动画、多音源体验、灵动岛/锁屏歌词、人声伴奏分离与检查更新等进行了大量改造。

本仓库托管项目的**定制 Java 源码模块、构建/签名/校验脚本、历史补丁脚本、设计与交接文档**，并通过 **GitHub Releases** 分发两个已签名的最新安装包。

## 二次修改说明与致谢

本项目的代码与功能来源关系如下：

- **原始上游：Aura Player**
  - 作者：**ColdP**（GitHub 显示名 `btm_m`），仓库 [`ColdP/AuraPlayer`](https://github.com/ColdP/AuraPlayer)，包名 `btm.m.auraplayer`，采用 `AGPL-3.0-or-later` 开源。
  - 贡献范围：提供项目的基础框架与绝大部分功能来源（本地媒体库、云端连接架构、MIUIX 界面体系、播放页与歌词引擎、3D Cover Flow 与体感视差、Aura Sing 人声分离等核心能力）。
- **二改基础：AliveSmusic**
  - 二改作者：GitHub [`1989930042-pixel`](https://github.com/1989930042-pixel/AliveSmusic)（酷安 `u/5232499`）。AliveSmusic 本身也是 Aura Player 的二次修改版。
  - 贡献范围：本项目直接在其系列分支（QQ 音乐 `com.tencent.qqmusic` 包名适配底包）之上继续修改；**酷狗音乐协议服务接入**与**Alive 材质**参考并沿用自 AliveSmusic 二改分支——酷狗 Rust 协议服务（`libkugou_server.so`）原始来源于 [`zzyoxml/md3Music`](https://github.com/zzyoxml/md3Music) 并由 AliveSmusic 作者集成，Alive 材质由 AliveSmusic 作者在 Aura Player 原有 HyperOS 玻璃底栏材质基础上改造新增。
- **上游关联组件**
  - 玻璃组件、导航动画、关于/捐赠页布局与空间封面视差管线参考了 ColdP 的 [HyperChanger](https://github.com/ColdP/HyperChanger) 与 [HyperChanger Depth Wallpaper](https://github.com/ColdP/HyperChanger-Depth-Wallpaper)。
  - 逐字歌词与动态封面、歌词匹配参考了 [HyperMusicCover](https://github.com/zyl6932/HyperMusicCover) 与 [HyperLyrics Enhanced](https://github.com/juren233/HyperLyrics-Enhanced)。
  - 界面与材质基于 [MIUIX](https://github.com/compose-miuix-ui/miuix)、[Backdrop / Shapes](https://github.com/Kyant0/AndroidLiquidGlass)、[Mochi Compose](https://github.com/feice11/mochi-compose)、[SoftGlass](https://github.com/ColdP/SoftGlass)、[COUI-Kit](https://github.com/ItosEO/COUI-Kit)、[OneUI_Kit](https://github.com/TGP258/OneUI_Kit) 等开源组件；首页结构与排序参考 [Retro Music](https://github.com/RetroMusicPlayer/RetroMusicPlayer)。
  - 云端接口参考 [NeteaseCloudMusicApiEnhanced](https://github.com/NeteaseCloudMusicApiEnhanced/api-enhanced) 与 [QQMusicApi](https://github.com/jsososo/QQMusicApi)；人声分离相关涉及 Demucs、UVR / MDX-Net 等开源模型生态与端侧推理运行库。
- **MelodyMusic 自身的修改部分**
  - 本仓库由 `iley127425658` 维护，自行修改和新增的代码集中在三音源切换与统计合并、浅色渐变胶囊、花体品牌视觉、一镜展开路由扩展与动画调校、冷启动人声分离无杂音保护、在线检查更新、闪退修复以及共存版构建链等方面。

完整的逐项归属、作者与许可证对照见 [`NOTICE.md`](NOTICE.md)。

## 下载与版本（V4.0.0 系列）

前往仓库右侧 **发布**（标签 `V4.0.0`）下载：

| 版本 | 安装包文件名（Release 附件） | 包名 (`applicationId`) | `versionName` | `versionCode` | 应用名（桌面图标） | 用途 |
| --- | --- | --- | --- | --- | --- | --- |
| 主版本 | `MelodyMusicV4.0.0-qq.apk` | `com.tencent.qqmusic` | `V4.0.0-qq` | `3000206` | `QQ音乐` | 覆盖安装旧版 QQ 音乐 定制版，**保留原有应用数据** |
| 共存版 | `MelodyMusicV4.0.0-coexist.apk` | `com.melodymusic` | `V4.0.0` | `3000206` | `Melody Music` | 与主版本**同时共存安装**，数据目录相互独立 |

- 两个安装包使用同一签名证书（证书 SHA1：`CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D`），`versionCode` 均为 `3000206`，可在同签名下平级覆盖更新。
- 共存版的文件级差异：Manifest 包名、3 处 Provider `authorities` 与自定义签名权限改为 `com.melodymusic`、`versionName` 改为 `V4.0.0`、界面硬编码版本串同步、`android:label="Melody Music"`、两处 `android.resource://` 资源包名替换。共存版基于主版构建树临时叠加生成，构建后自动恢复主版树。

## 应用内检查更新（GitHub Releases 驱动）

应用内「关于 MelodyMusic」卡片右侧的 **「检查更新」** 胶囊按钮由 `GhUpdater.java` + `CheckUpdateUi.java` 实现：

- 默认 GitHub 账号：`OWNER = "iley127425658"`，本仓库为 `iley127425658/melodymusic`（自动发现逻辑对名为 `melodymusic` 的公开仓库优先级最高，也兼容 `OWNER + "/MelodyMusic"` 直接候选）。
- 通过公开 GitHub REST API 拉取 Releases 列表，忽略 `draft` / `prerelease`，按数值段比较 `versionName`（如 `4.0.1 > 4.0.0`），再从 Release 附件中优先选择文件名包含 `-qq.apk` 的 `.apk`。
- 通过系统 `DownloadManager` 带进度弹窗下载，下载完成后自动拉起系统安装器。
- 原生 `f53` 更新检查接口桥接到 GitHub 结果（远端较新时返回 `localVc + 1` 的合成 code 通过原生比较，真机包 `versionCode` 始终不变）。
- **发布新版时的约定**：新建一个非草稿、非预发布的 Release，Tag 写目标版本号（例如 `V4.0.1`），上传对应主版本安装包附件并命名为 **`MelodyMusicV4.0.1-qq.apk`**（含 `-qq.apk` 后缀即可被稳定选中）。共存版附件可一并上传（如 `MelodyMusicV4.0.1-coexist.apk`）。

## 本版本（V4.0.0）近期改动摘要

- 伴听氛围声原生归位：重做为贴近原生的暖米色贴底底部面板，撤掉播放页浮动小胶囊，入口放入播放页「...」菜单「音效」行下方；名称统一为「伴听氛围声」，支持跟随播放开关与黑胶/雨夜/冬日/深海预设，USB DAC 独占等导致环境声通道初始化失败时显示提示并退避重试，避免反复重建线程。
- 音频可视化修复与停帧省电：封面态实时更新 `PlayerMode` 判定并唤醒频谱视图，封面下正常绘制；进入歌词、播放队列或列表页立即隐藏并停止帧重绘，同时移除每帧 View 树扫描与逐帧调试日志拼接。
- 播放页菜单与设置页瘦身：「批量下载歌曲」「批量补全歌曲信息」移至播放页菜单原生行，移除「混音交接保护」入口与底包未命中的占位卡片，清理 `#编号`、LRU、vkey、底包锚点等调试文案。
- 三平台登录态自检：新增原生「三平台登录状态」设置行与底部自检面板，显示 QQ 音乐、酷狗、网易云当前登录状态，支持直达官方网页登录重登（QQ/网易云）与酷狗 Cookie 保存（`LoginRelayActivity`）。
- 流量与运行内存优化：合并同一音频路径带签名参数变化的重复 Range 探测请求（`TrafficSaver`），注册内存回调在低内存时后台裁剪封面缓存（`MemGuard`），人声分离模型闲置 60 秒自动释放 native 引擎并在再次开启时懒加载恢复（`ModelIdleGuard`）。
- 双版本同步构建：主版 `MelodyMusicV4.0.0-qq.apk` 与共存版 `MelodyMusicV4.0.0-coexist.apk` 同步包含上述全部改动，均由 `scripts/build_uifix38_both.py` 从同一构建树生成（仅临时替换包名与标签，构建后恢复主版树）。

- 品牌与欢迎页：OOBE 欢迎引导页（`pz4`）蓝色大字改为 `MelodyMusic`（另一套 `tz4` 原本即为 `MelodyMusic`）。
- 三音源切换胶囊：网易云 `#FF6F82 → #FFB3BD`、QQ 音乐 `#3FD698 → #A3F0CE`、酷狗 `#55B0FF → #B3DCFF` 浅色系渐变；第 3 停靠点保留原色 RGB 并将 alpha 归零，同色系渐变到全透明，不会向黑色过渡发灰。
- 首页横幅问候区：图标 +「欢迎，/昵称」Row 增加 `16dp` 水平内边距，左边缘与下方歌曲封面、卡片左边距对齐。
- 关于页「检查更新」：替换原跳转入口，新增应用内浅色圆角检查/下载/安装弹窗与原生检查桥接。
- 闪退修复：修复 `vk0.d` 注入曲风行补全调用时覆盖 `Lbr;-\>j` 宽整型（`J`）参数寄存器对 `v14/v15` 高半导致 `Long Low / Reference High` 半对 `VerifyError` 的问题（将补全调用移至 `Lbr;-\>j` 之后、原生恢复寄存器之后），并全量审计同类注入无其他同类隐患；更早还修复了 `uu0` 注入覆盖 Compose `Unit` 返回寄存器的问题。
- 更多早期定制项（多音源听歌统计与收藏合并路由、首页用户卡隐藏、启动自动续播、心动页无限加载、设置色板、首页艺术字、ColorOS 锁屏歌词默认开启并去除入口、vivo 原子岛媒体协议桥接、无杂音分离守护等）详见 `docs/` 交接文档与 `patch_src/src/aurabuyfix/` 源码。

## 仓库目录结构

```
melodymusic/
├── README.md                      # 项目说明（本文件）
├── LICENSE                        # GNU AGPL-3.0-or-later 许可证全文
├── NOTICE.md                      # 上游来源、第三方归属与开源声明
├── .gitignore
├── patch_src/
│   ├── src/aurabuyfix/            # 自定义 Java 注入模块源码（含伴听、频谱守护、登录自检、内存与流量优化模块）
│   └── stubs/aurabuyfix/          # javac 编译期桩类（CRef、HomeRecSkeleton，不打包进 DEX）
├── analysis/
│   ├── apply_diag_hooks.py        # compile_java()：javac + D8 编译自定义 Java 为 classes3.dex 源
│   ├── build_mod.py               # apktool 重打包 + 注入 classes3.dex + apksig 签名
│   ├── verify_build.py            # 四项基线校验（3-dex、证书 SHA1、CRef 无泄漏、20 个受保护 smali）
│   ├── verify_reg_types*.py       # smali 寄存器类型一致性校验脚本
│   └── apply_*.py                 # 早期各代改动补丁脚本
├── scripts/
│   ├── build_both_v40.py          # 早期一键构建主版 + 共存版（含版本/标签断言与四项校验）
│   ├── build_uifix38_both.py      # 本轮双版本统一构建 + v3-only 签名校验 + DEX 审计
│   └── patches/                   # 后期关键补丁脚本（含 apply_uifix38_smali.py，参考与回溯用）
├── tools/
│   ├── signcli/*.java             # SignApk（基于 apksig 的 v3 签名工具）与证书检查源码
│   └── dexcheck/DexMethodCheck.java
└── docs/
    ├── BUILDING.md                # 详细环境依赖、编译与签名构建指南
    ├── HANDOVER_mod23_20.md       # 最新阶段交接文档
    ├── HANDOVER_mod23_15.md
    ├── 设计语言不统一清单.md
    └── AliveSmusic_深度解析_动画与UI清单.md
```

## 构建与验收速览

详细步骤见 [`docs/BUILDING.md`](docs/BUILDING.md)。当前在 Windows 工作机上的完整一键双包构建命令：

```powershell
python scripts/build_uifix38_both.py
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
