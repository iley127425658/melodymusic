# MelodyMusic V4.0.2 同步说明与构建交接

## 版本规格

- 主版：包名 `com.tencent.qqmusic`，应用名 `QQ音乐`，`versionName=V4.0.2-qq`，安装包 `MelodyMusicV4.0.2-qq.apk`。
- 共存版：包名 `com.melodymusic`，应用名 `Melody Music`，`versionName=V4.0.2`，安装包 `MelodyMusicV4.0.2-coexist.apk`。
- 两版 `versionCode` 固定 `3000206`，同一证书纯 v3 签名（v1/v2 关闭），支持同签名覆盖安装保留数据。

## 本次源码同步内容

- `patch_src/src/aurabuyfix/`：更新 `UpstreamHubClean.java`、`GhUpdater.java`、`CheckUpdateUi.java`、`AutoResume.java`（改为委托 `PlaySession` 的薄委托）、`AppVer.java`（版本串 `V4.0.2-qq`）；新增 `AuraMixV3.java`、`AuraToggles.java`（仅人声分离开关）、`CoverOverlay.java`（纯封面位图缓存，无遮罩渲染）、`CutSpeed.java`（仅封面预取与弱网判断，无耗时统计面板）、`LoginHealth.java`、`MetaSync.java`、`NativeUi.java`、`PlaySession.java`。
- `patch_src/smali_overrides/aurabuyfix/`：上述 12 个定稿模块（含内部类）以及 `RandomMode` 的精确编译 smali，由 `apply_v402_smali.py` 按类整体替换，避免旧内部类或不同 javac 版本差异造成不一致。
- `scripts/patches/apply_v402_smali.py` + `v402_host_methods.json`：13 个宿主 smali 文件的目标方法完整方法体替换（`ia6`、`lb2`、`ab4`、`v50`、`la0`、`pv`、`z22`、`i70`、`am6`、`gd5`、`hv4`、`zn`、`fd7`），并把主树版本串升到 `V4.0.2-qq`。脚本按 `.method` 头精确匹配并替换到 `.end method`，重复执行结果幂等。
- `scripts/build_v402_both.py`：一键构建正式双包，断言纯 v3 签名与证书指纹、包名/应用名/`versionCode`/`versionName`，并对 DEX 做类与方法/文案存在性与已删项零残留审计。共存版在临时叠加后于 `finally` 恢复主版 `V4.0.2-qq` 构建树。

## 使用顺序

```bash
python scripts/patches/apply_v402_smali.py --dec <apktool 反编译主树目录>
python scripts/build_v402_both.py
```
