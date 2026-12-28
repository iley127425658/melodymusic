# NOTICE — 上游来源、版权归属与开源声明

本文件说明 **MelodyMusic** 项目的真实来源、二次修改关系、第三方组件归属及开源许可证义务。

## 1. 项目二次修改与来源声明

**MelodyMusic 是 Aura Player 的二次修改版本，并非原创项目。本项目的基础框架与绝大部分功能来源于 Aura Player。**

### 原始上游：Aura Player

- 项目名：Aura Player（AuraPlayer）
- 作者：**ColdP**（GitHub 显示名：**btm_m**）
- 上游仓库：https://github.com/ColdP/AuraPlayer
- 上游包名：`btm.m.auraplayer`
- 上游首次公开时间：2026-11-10（GitHub 仓库创建并完成初始化提交）
- 上游许可证：**GNU AGPL-3.0-or-later**
- 版权归属：Aura Player 原始代码的版权归 ColdP (btm_m) 及 Aura Player 各贡献者所有。

### 直接二改基础：AliveSmusic

- 项目名：AliveSmusic（本项目基于其包含 QQ 音乐 `com.tencent.qqmusic` 包名适配的分支底包）
- 二改作者：GitHub 用户 [`1989930042-pixel`](https://github.com/1989930042-pixel/AliveSmusic)（酷安 ID：`5232499`，主页：https://www.coolapk.com/u/5232499 ）
- AliveSmusic 仓库：https://github.com/1989930042-pixel/AliveSmusic
- 许可证：**AGPL-3.0-or-later**
- AliveSmusic 自身为 Aura Player 的二次修改版本；本项目的中间底包来源于 AliveSmusic 分支，而非直接取自 Aura Player 原版源码树。

### 当前项目：MelodyMusic

- 维护者：GitHub [`iley127425658`](https://github.com/iley127425658)
- 仓库：https://github.com/iley127425658/melodymusic
- 版权主张范围：本项目维护者仅对自身新增的 Java 注入模块（`patch_src/`）、补丁脚本、构建/校验脚本及文档中属于自行创作的部分主张版权，并统一以 AGPL-3.0-or-later 许可发布。上游原有代码版权归原上游作者及贡献者所有。
- 本仓库不托管完整宿主原始 APK 反编译目录，原始 APK 中未修改部分的权利归原权利方所有。

## 2. 重点继承功能的具体归属

下列核心能力来自上游及其生态，特此逐项说明：

1. **基础框架与绝大部分功能**：本地音乐库、云端登录与缓存架构、MIUIX 页面体系、播放页与歌词引擎、方形 / 3D Cover Flow / 平铺封面墙及陀螺仪体感视差、Aura Sing 人声分离框架等均来源于 **Aura Player**（ColdP / btm_m）。
2. **酷狗音乐协议服务**：酷狗音源接入与内置协议服务（`libkugou_server.so`）参考并沿用自 **AliveSmusic 二改分支**；该 Rust 酷狗 API 协议服务的原始开源项目为 **[md3Music](https://github.com/zzyoxml/md3Music)**（`AGPL-3.0`），由 AliveSmusic 作者集成进播放器。
3. **Alive 材质**：Alive 材质（内晕光、跟手光、触摸形变、平滑融合、静息呼吸等）由 **AliveSmusic 二改作者**在 Aura Player 原有 HyperOS 玻璃底栏材质基础上改造新增，本项目沿用并做了细节调整。
4. **玻璃组件、导航动画与页面布局**：参考并沿用 ColdP 的 [HyperChanger](https://github.com/ColdP/HyperChanger) 与 [HyperChanger Depth Wallpaper](https://github.com/ColdP/HyperChanger-Depth-Wallpaper)（均 `AGPL-3.0-or-later`）。
5. **人声与伴奏分离模型生态**：端侧人声消除使用本地模型推理（上游涉及 TFLite / ONNX 运行库与 Demucs、UVR / MDX-Net 等开源分离模型生态），非本项目自研训练的闭源模型。

## 3. 第三方开源组件归属表

| 组件 / 项目 | 作者或组织 | 来源地址 | 许可证 |
| --- | --- | --- | --- |
| Aura Player | ColdP (btm_m) | https://github.com/ColdP/AuraPlayer | AGPL-3.0-or-later |
| AliveSmusic | 1989930042-pixel | https://github.com/1989930042-pixel/AliveSmusic | AGPL-3.0-or-later |
| HyperChanger / Depth Wallpaper | ColdP (btm_m) | https://github.com/ColdP/HyperChanger | AGPL-3.0-or-later |
| md3Music | zzyoxml | https://github.com/zzyoxml/md3Music | AGPL-3.0 |
| HyperMusicCover | zyl6932 | https://github.com/zyl6932/HyperMusicCover | AGPL-3.0 |
| HyperLyrics Enhanced | juren233 | https://github.com/juren233/HyperLyrics-Enhanced | GPL-3.0 / Apache-2.0 |
| Retro Music | RetroMusicPlayer | https://github.com/RetroMusicPlayer/RetroMusicPlayer | GPL-3.0-or-later |
| MIUIX | compose-miuix-ui | https://github.com/compose-miuix-ui/miuix | Apache-2.0 |
| Backdrop / Shapes | Kyant0 | https://github.com/Kyant0/AndroidLiquidGlass | Apache-2.0 |
| Mochi Compose | feice11 | https://github.com/feice11/mochi-compose | Apache-2.0 |
| SoftGlass | ColdP | https://github.com/ColdP/SoftGlass | 见上游仓库声明（MIT / Apache-2.0） |
| COUI-Kit | ItosEO | https://github.com/ItosEO/COUI-Kit | MPL-2.0 |
| OneUI_Kit | TGP258 | https://github.com/TGP258/OneUI_Kit | MIT |
| NeteaseCloudMusicApiEnhanced | NeteaseCloudMusicApiEnhanced | https://github.com/NeteaseCloudMusicApiEnhanced/api-enhanced | MIT |
| QQMusicApi | jsososo | https://github.com/jsososo/QQMusicApi | GPL-3.0 |
| Demucs / UVR | facebookresearch / Anjok07 | https://github.com/facebookresearch/demucs | MIT |

各组件的完整许可证文本与附加条款以其原始仓库及上游 Aura Player / AliveSmusic 自带的 `NOTICE` 文件为准。

## 4. 开源许可证与再分发要求（AGPL-3.0-or-later）

MelodyMusic 作为上述 AGPL 项目的衍生作品，按 **GNU Affero General Public License v3.0 or later（AGPL-3.0-or-later）** 发布（许可证全文见本仓库 `LICENSE` 文件）。

依据 AGPL-3.0-or-later 条款，任何修改、分发或重新打包本项目的个人或组织均须遵守：

1. 保留本文件及原上游（Aura Player、AliveSmusic）的版权声明、来源链接和许可证声明；
2. 修改后的衍生版本必须以 **AGPL-3.0-or-later** 相同许可证开源；
3. 向安装包接收者提供获取对应完整源代码的途径（例如公开对应的源码仓库链接）；
4. 不得去除或篡改上游作者署名，不得以任何形式暗示修改版获得了原上游作者的官方背书。

## 5. 非官方与免责说明

MelodyMusic 属于个人兴趣制作的社区二次修改作品，不是腾讯 QQ 音乐、网易云音乐、酷狗音乐或上游作者的官方产品，与各商业平台不存在任何隶属、授权、赞助或合作关系。相关商标与名称归各自权利人所有。本项目不破解平台会员付费机制，不保证第三方云端接口的永久可用性；使用者因安装、覆盖安装或使用修改软件产生的数据与账号风险由本人自行承担。
