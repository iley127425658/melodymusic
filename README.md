# MelodyMusic

MelodyMusic 是一款「本地与云端一体化高解析度音乐播放器」的深度定制版（基于 AliveSmusic 定制改包演进而来），集成 QQ 音乐、网易云音乐、酷狗等多音源能力，并针对界面材质、动效、多音源体验、灵动岛/锁屏歌词、听歌报告、检查更新等做了大量定制。

本仓库托管项目的**定制 Java 源码模块、构建/签名/校验脚本、历史补丁脚本、设计与交接文档**，并通过 **GitHub Releases** 分发两个已签名的最新安装包。

## 下载与版本（V4.0.0 系列）

前往仓库右侧 **Releases**（标签 `V4.0.0`）下载：

| 版本 | 安装包文件名（Release 附件） | 包名 (`applicationId`) | `versionName` | `versionCode` | 应用名（桌面图标） | 用途 |
| --- | --- | --- | --- | --- | --- | --- |
| 主版本 | `MelodyMusicV4.0.0-qq.apk` | `com.tencent.qqmusic` | `V4.0.0-qq` | `3000206` | `QQ音乐` | 覆盖安装旧版 QQ 音乐/AliveSmusic 定制版，**保留原有应用数据** |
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

- 品牌与欢迎页：OOBE 欢迎引导页（`pz4`）蓝色大字改为 `MelodyMusic`（另一套 `tz4` 原本即为 `MelodyMusic`）。
- 三音源切换胶囊：网易云 `#FF6F82 → #FFB3BD`、QQ 音乐 `#3FD698 → #A3F0CE`、酷狗 `#55B0FF → #B3DCFF` 浅色系渐变；第 3 停靠点保留原色 RGB 并将 alpha 归零，同色系渐变到全透明，不会向黑色过渡发灰。
- 首页横幅问候区：图标 +「欢迎，/昵称」Row 增加 `16dp` 水平内边距，左边缘与下方歌曲封面、卡片左边距对齐。
- 关于页「检查更新」：替换原跳转入口，新增应用内浅色圆角检查/下载/安装弹窗与原生检查桥接。
- 闪退修复：修复 `vk0.d` 注入曲风行补全调用时覆盖 `Lbr;->j` 宽整型（`J`）参数寄存器对 `v14/v15` 高半导致 `Long Low / Reference High` 半对 `VerifyError` 的问题（将补全调用移至 `Lbr;->j` 之后、原生恢复寄存器之后），并全量审计同类注入无其他同类隐患；更早还修复了 `uu0` 注入覆盖 Compose `Unit` 返回寄存器的问题。
- 更多早期定制项（多音源听歌统计与收藏合并路由、首页用户卡隐藏、启动自动续播、心动页无限加载、设置色板、首页艺术字、ColorOS 锁屏歌词默认开启并去除入口、vivo 原子岛媒体协议桥接、无杂音分离守护等）详见 `docs/` 交接文档与 `patch_src/src/aurabuyfix/` 源码。

## 仓库目录结构

```
melodymusic/
├── README.md                      # 项目说明（本文件）
├── .gitignore
├── patch_src/
│   ├── src/aurabuyfix/            # 全部 46 个自定义 Java 注入模块源码
│   └── stubs/aurabuyfix/          # javac 编译期桩类（CRef、HomeRecSkeleton，不打包进 DEX）
├── analysis/
│   ├── apply_diag_hooks.py        # compile_java()：javac + D8 编译自定义 Java 为 classes3.dex 源
│   ├── build_mod.py               # apktool 重打包 + 注入 classes3.dex + apksig 签名
│   ├── verify_build.py            # 四项基线校验（3-dex、证书 SHA1、CRef 无泄漏、20 个受保护 smali）
│   ├── verify_reg_types*.py       # smali 寄存器类型一致性校验脚本
│   └── apply_*.py                 # 早期各代改动补丁脚本
├── scripts/
│   ├── build_both_v40.py          # 一键构建主版 + 共存版（含版本/标签断言与四项校验）
│   └── patches/                   # mod23_36~42 等后期关键补丁脚本（参考与回溯用）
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
python scripts/build_both_v40.py
```

构建完成后自动执行 `analysis/verify_build.py` 四项校验，并通过 androguard 断言包名、`versionName`、`versionCode` 与应用标签文本。

## 不纳入仓库的内容与安全说明

- **不包含**完整反编译产物 `apk_decoded/`（体量大且属于原始宿主 APK 的反编译内容，本仓库托管的是自研注入源码与补丁/构建链）、第三方工具二进制 jar/zip、`.class` 编译产物、临时解包校验目录（`analysis_tmp` 下的解包副本）。
- **不提交 keystore 签名文件**（如 `tools/AliveSmusic_debug.keystore` 等）与任何账号令牌；签名私钥请在本机 `tools/` 目录自行保管。当前构建使用的是 Android 调试证书（alias `androiddebugkey`），用于保证同签名覆盖安装兼容。
- **手机操作边界**：真机调试阶段只通过 ADB 执行 `adb install -r` 覆盖安装，界面点击、启动、截图验收由本人操作。

## 版权与用途说明

本项目为个人学习与深度定制用途的改包工程，仅包含自研修改代码与工具脚本。宿主应用及相关商标归其原权利方所有。请勿用于商业分发或侵犯原软件权益的用途。
