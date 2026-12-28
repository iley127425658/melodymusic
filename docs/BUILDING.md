# 构建指南（Windows）

## 1. 环境依赖

1. **Java**：
   - 编译自定义注入类与运行 D8：JDK 8（原工作机路径 `C:\Program Files\Java\jdk1.8.0_321\bin`，见 `analysis/apply_diag_hooks.py` 中的 `JAVA8` 常量，迁移机器时请改为本机 JDK 路径）。
   - 运行 apktool：`java` 命令（Java 8 或更高版本均可用，apktool 2.9.3 在 JDK 8/17 下已验证）。
2. **Android SDK Platform**：`android.jar`（原工作机使用 `android-35`，修改 `analysis/apply_diag_hooks.py` 中 `ANDROID_JAR` 为本机 SDK 路径）。
3. **本地 `tools/` 目录需放置的文件**（仓库只提交了 Java 源码，不提交二进制 jar 与 keystore）：
   - `tools/apktool.jar`（Apktool 2.9.3）
   - `tools/apksig.jar`（用于 `SignApk` 进行 v1=false, v2=false, v3=true 签名）
   - `tools/r8-java8.jar`（支持 `-source/-target 1.8` 输入的 R8/D8 工具，`compile_java()` 中通过 `java -cp tools/r8-java8.jar com.android.tools.r8.D8` 调用）
   - 签名文件 `tools/AliveSmusic_debug.keystore`（调试证书，alias `androiddebugkey`，store pass / key pass 均为 `android`）。如需与线上包覆盖安装且数据不丢，必须使用与线上包相同证书（证书 SHA1 `CD:AE:98:3B:A2:F9:41:5B:D5:16:E0:14:29:21:D0:2C:72:CD:A0:8D`）。
4. **编译签名辅助类**（首次克隆后执行一次，生成 `tools/signcli` 下的 `.class`）：
   ```powershell
   javac -encoding utf-8 -cp tools/apksig.jar -d tools/signcli tools/signcli/SignApk.java tools/signcli/CertCheck.java tools/signcli/VerifyInfo.java
   ```
5. **Python 包**：`androguard`（`build_both_v40.py` 用它做包名/版本/标签断言），`loguru`（androguard 依赖）。安装：`pip install androguard`。
6. **反编译宿主树 `apk_decoded/`**：
   - 默认假设仓库根目录下存在已按 `apktool d` 解码好的 `apk_decoded/`，且已完成基线补丁与布局修改（主版应为 `apktool.yml` `versionName: V4.0.0-qq`、`versionCode: 3000206`，`AndroidManifest.xml` `package="com.tencent.qqmusic"`）。
   - `analysis/verify_build.py` 中的第 4 项检查（20 个受保护 smali 与 mod13 基线逐字节一致）默认从 `analysis_tmp/mod13_dec` 读取基线——若在新机器重建，请确保 `analysis_tmp/mod13_dec` 存有对应基线副本，或按 `verify_build.py` 内路径配置调整。

## 2. 脚本路径说明

- `analysis/build_mod.py`、`analysis/apply_diag_hooks.py`、`scripts/build_both_v40.py` 中的 `ROOT` 默认按脚本所在位置自动推导为仓库根目录（已做相对化适配）；`analysis/apply_diag_hooks.py` 中 `JAVA8`、`ANDROID_JAR` 是绝对路径常量，请按本机环境修改。
- `scripts/patches/` 下的历史 `patch_mod23_*.py` 保存了迭代过程中原始机器路径 `D:\iyaee\...`，作为改动溯源参考，重跑前请先将 `ROOT` 改为本机路径，并注意**部分旧补丁脚本（如 36/37/38）会从旧快照还原覆盖新改动，切勿在当前树上乱序重跑**（详见 `HANDOVER_mod23_20.md` 与补丁脚本内注释）。
- `scripts/build_both_v40.py` 默认将产物输出到仓库根的 `out/` 目录（同时保留在仓库根目录下）。

## 3. 双包一键构建流程（`scripts/build_both_v40.py`）

执行：
```powershell
python scripts/build_both_v40.py
```

内部步骤：
1. `apply_diag_hooks.compile_java()`：先将 `patch_src/stubs/aurabuyfix` 编译为桩类 classpath，再编译 `patch_src/src/aurabuyfix/*.java`，然后用 D8 `--min-api 33` 输出到 `patch_build/dex/classes.dex`。
2. 构建**主版本** `MelodyMusicV4.0.0-qq.apk`：
   - `build_mod.py` 调用 `java -jar tools/apktool.jar b` 打包 `apk_decoded/`，将 `patch_build/dex/classes.dex` 作为 `classes3.dex` 注入 zip（避免与 classes/classes2 重复定义），再用 `tools/apksig.jar` + `tools/signcli/SignApk` 做 v3 签名。
   - 运行 `analysis/verify_build.py` 四项校验；用 androguard 断言 `com.tencent.qqmusic` / `V4.0.0-qq` / `3000206` / 标签 `QQ音乐`。
3. **共存版**临时叠加（在 `try/finally` 中，结束时必定恢复快照）：
   - `AndroidManifest.xml` 中所有 `com.tencent.qqmusic`（共 7 处）替换为 `com.melodymusic`，`<application android:label="QQ音乐">` 改为 `android:label="Melody Music"`。
   - `apktool.yml` `versionName` 改为 `V4.0.0`，`renameManifestPackage: com.melodymusic`。
   - `qm2`、`jx2`、`gk6`、`pb6`、`qo`、`f53` 共 6 处显示/UA 版本串改回 `V4.0.0`；`le0.smali`、`LikePl.smali` 中 `android.resource://com.tencent.qqmusic/...` 改为 `android.resource://com.melodymusic/...`。
   - 构建 `MelodyMusicV4.0.0-coexist.apk`，通过四项校验并断言 `com.melodymusic` / `V4.0.0` / `3000206` / 标签 `Melody Music`。
4. 恢复快照后在 `finally` 之后再次断言主版产物版本未变。

## 4. 红线与禁忌

- **严禁**执行 `analysis/apply_diag_hooks.py` 的主流程或 `apply_diag_smali()`（会注入诊断 `PLDiag` 引发 `NoClassDefFoundError`）；只复用其中的 `compile_java()`。
- **严禁**改动 20 个受保护 smali（`qqbuy`、`ut2`、`wm3`、`zy` 及 `smali_classes2/aurabuyfix/` 下 `AuraUiKit`、`AuraUiKit$ShimmerView`、`BackArrowView`、`BuyGlassNativeHeader$HeaderCtl`、`BuyOverlay`、`FavLibView` 系列、`LikePlView` 系列、`LiquidGlassTabs`、`NativeGlassView`、`ReportUi` 系列、`TopBlur`），`verify_build.py` 会逐字节核对。
- **Compose smali 注入寄存器安全**：
  - Compose 返回 `Unit` 的寄存器（如 `uu0.b` 中的特定局部寄存器）绝不能覆盖。
  - 在 `invoke-*/range {vA .. vB}` 之前注入代码时，**严禁写入 `[vA..vB]` 区间内任何寄存器**，尤其不能把 `J`/`D` 宽整型参数对应的 `(vX, vX+1)` 只写一半（例如 `move-object` 覆盖 `vX+1`），否则 ART 校验器直接报 `VerifyError: wide register vX has type Long (Low Half)/Reference`（smali 汇编器不会报错，运行到对应页面才崩）。
  - 注入应尽量放在原生调用之后、使用原生代码刚赋予明确类型的寄存器；非 `/range` 的 `invoke-*` 参数寄存器须 `≤15`，`move`/`const/4` 操作数须 `≤15`。
  - 写 smali 统一 UTF-8 无 BOM + LF 换行，中文常量使用小写 `\uXXXX` 转义。
