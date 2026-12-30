# V4.2.0 增量补丁与构建脚本

本目录保留 V4.2.0 各轮改动（b2 ~ b10）最终使用的 Java 生成 / 编译、smali 注入与整树构建脚本，按阶段编号命名；`scripts/build_v420_both.py` 为最终双版本构建脚本。

- 脚本沿用当时工作机的绝对路径约定（解包树位于 `D:\melody_final_work\singfix_v3\dec_clean`，工具链位于 `D:\melody_final_work\tools`），在其他机器重放前需先改路径常量。
- 各阶段脚本按编号顺序执行；同一阶段内编号仅表示先后关系，不代表可脱离对应中间目录单独运行。
- `patch_src/smali_overrides/` 是 V4.2.0 定稿后的精确 smali 快照（`aurabuyfix/` 全量自研类 + 根目录与宿主包级覆盖文件），可直接覆盖到解包树对应的 `smali*/` 目录，再执行 `scripts/build_v420_both.py` 重出双版本包。
- `patch_src/src/aurabuyfix/` 为对应的自研 Java 源码；`patch_src/icon_dark_res/`、`patch_src/radio_res/` 为桌面深色图标与私人电台资源的生成素材。
