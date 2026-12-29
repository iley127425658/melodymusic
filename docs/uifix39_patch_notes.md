# uifix39 修改说明（在 uifix38 之上）

本轮共 3 项改动，版本号与签名保持不变（主版 `V4.0.0-qq` / 共存版 `V4.0.0`，`versionCode=3000206`，v3 原签名覆盖安装保留数据）。

## 1. 播放页「…」菜单精简（诉求 1）
- 修改 `AmbientSheet.renderAmbientRow`：删除 `0x5a10c02`（批量下载歌曲）与 `0x5a10c03`（批量补全歌曲信息）两个 `CRef.group` 块，只保留 `0x5a10c01` 的「伴听氛围声」一行，位置仍在原生「音效」行之后（挂钩点 `yl2.j` 不变）。
- `HubDialogs.showQqDownloadDialog()` 与 `HubDialogs.showTagScanDialog()` 功能代码保留，仅不再在该菜单显示。

## 2. 「伴听氛围声」独立图标（诉求 2）
- 新增 `AmbientSheet.getAmbientIcon(Object fallback)`：不再复用「音效」的 VolumeUp 喇叭图标，改为通过 `ge7` 构造器 `(String, iv6, String, int, int)` 构造宿主矢量图标 **SoundWave**（声波线条，`style` 取 `iv6.j` 静态实例，构造参数 `0` 与 `4088`），再用宿主 `jv6` 的 `(ge7)->xy2` 转换方法转成行图标传入 `yl2.h`。
- 为避免手抄长路径常量出错，源码中的 `"__SW_NAME_TOKEN__"` 与 `"__SW_ENC_TOKEN__"` 在编译前由脚本从宿主 `smali/tc6.smali` 的 `SoundWave` 构造块（`const-string v16, "SoundWave"` 后的 `const-string v18`）精确提取并替换（JSON 字符串字面量转义）。失败时回退原行图标，保证菜单行正常显示。

## 3. 设置 → 音效 新增「声音与氛围」原生分组（诉求 3）
- 新增 `SfxSettingsPage.java`，通过 `scripts/patches/patch_rp_uifix39.py` 在 `rp.smali` 的 `audio_effects` LazyListScope case 0（`:pswitch_4` 块）末尾占位项 `Lv45;->a` 之前插入对 `SfxSettingsPage.appendItems(scope, dx1)` 的调用。
- 使用宿主原生分组组件 `h21.c("声音与氛围", content, composer, 0)`（标题 + 圆角原生卡容器 `t56.a`/`sn7.i` ColumnScope），内部调用宿主原生行组件：
  - `h21.d` 伴听氛围声原生点击行：副标题实时显示「已开启 · 主音量 xx%」或「环境声与背景音」，点击打开暖米色原生伴听底部面板（`AmbientSheet.showDialog`），面板关闭后副标题自动刷新。
  - `h21.f` 三行原生开关（共享宿主 `Ldx1`/`Lax1` 设置数据源与 `Leo` 原生回调，不写自有 SharedPreferences，因此与「设置—音频」原开关状态天然一致、互不冲突）：
    - 音频淡入淡出：`Lax1.g`，`Leo` tag 11。
    - 歌曲响度统一：`Lax1.i`，`Leo` tag 0。
    - 防爆音削波保护：`Lax1.k`，`Leo` tag 1。
- 所有反射与回调均做 try/catch 并上报 `StartupGuard.logHookError`，不影响设置页正常打开。

## 4. 本轮产物哈希
- 主版 `MelodyMusicV4.0.0-qq.apk`：36043949 字节，SHA256 `cf93ebd8f09438ce365e7c9568e1f5e8c5147b13ebd12851e239560e7d739ada`
- 共存版 `MelodyMusicV4.0.0-coexist.apk`：36043949 字节，SHA256 `3fc3930b1536e01727651429ca7819d868c7b0028597e5cd1b7e90bcc8ee9905`

> 说明：由于当前 GitHub MCP 工具集不支持上传 Release 二进制附件，Release `V4.0.0` 的两个 APK 仍需手动上传覆盖同名文件；为避免线上官网展示的新 SHA256 与 Release 现有附件不一致，`gh-pages` 哈希更新待附件覆盖后再上线（本地 `website/index.html` 已更新好新哈希）。
