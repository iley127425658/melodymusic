# V4.0.0 伴听面板与频谱/内存流量优化同步说明（uifix38）

本文档对应 `main` 分支本轮新增的 Java 模块与宿主 smali 补丁脚本，便于核对安装包改动来源与重放构建。

## 新增与更新的自定义 Java 模块（`patch_src/src/aurabuyfix/`）

- `AmbientSheet.java`：原生暖米色底部面板「伴听氛围声」，含自绘不裁切滑块、跟随音乐开关、黑胶/雨夜/冬日/深海预设、USB 独占提示；`renderAmbientRow` 用于在播放页「...」面板「音效」行后插入「伴听氛围声」「批量下载歌曲」「批量补全歌曲信息」三个原生行。
- `PlayerMode.java`：记录播放器歌词/队列状态与 `v50` 实例，仅封面态允许频谱绘制，切回封面时唤醒重绘，并幂等启动内存与模型闲置守护。
- `AmbientBlockHelper.java`：环境声 `AudioTrack` 初始化失败标记与 2 秒退避保护，避免独占通道不可用时无限重建渲染线程。
- `ModelIdleGuard.java`：人声分离模型闲置 60 秒在 `MssSingBridge` 类监视器锁内摘除引擎/模型引用、锁外关闭释放，重新开启时冷却懒加载。
- `MemGuard.java`：注册 `ComponentCallbacks2` 在低内存/后台时后台裁剪封面缓存，并提供周期内存压力检测。
- `TrafficSaver.java`：包装原 `StreamHeadProbe.onStreamUri`，对同一路径仅签名参数变化（15 分钟内）去重 Range 探测，限制去重表与缓存表规模。
- `LoginGuard.java` / `LoginRelayActivity.java`：三平台登录状态读取与自检面板；QQ/网易云跳转宿主官方 `OfficialLoginActivity`（`q14.A`）并在回调中用 `v50.x0`/`v50.w0` 写回 Cookie，酷狗使用 `AuraApplication.E` 保存。
- `UpstreamHubClean.java`：设置页精简原生行集合，含伴听氛围声与三平台登录状态入口。
- `HubDialogs.java`：批量下载/标签补全等弹窗，伴听弹窗转发至 `AmbientSheet.showDialog`。

## 宿主 smali 挂钩点（核心插桩脚本见 `scripts/patches/apply_uifix38_smali.py`，完整挂钩点与本清单逐项对应）

1. `xx0.d`：删除对 `Laurabuyfix/AmbientPlayerEntry;` 调用 `render` 的位置，并移除 `AmbientPlayerEntry*.smali`。
2. `yl2.smali` 方法 `j`：在标题为「音效」的 `yl2.h` 行调用后插入 `invoke-static/range {v0 .. v14}` 调用 `AmbientSheet.renderAmbientRow`（参数槽位与 `yl2.h` 完全一致）。
3. `qh5.g` 方法入口：以低寄存器 `v0..v2` 调用 `PlayerMode.update(p17, p18, p1)`（其中 `p17` 为歌词态、`p18` 为队列态、`p1` 为 `Lv50`）与 `MemGuard.tickMemoryPressure()`。
4. `AuraViz$VizView.onDraw`：在开关检查通过后加入 `PlayerMode.isCover()` 与 `isShown()` 检查（不满足时跳至已有直接 `return-void` 出口 `:cond_5`，不再 `postInvalidateOnAnimation`），移除旧 `LyricsPageGuard`/`isAllowed` 门控与每帧 `dumpDebugThrottled` 调用，直接绘制 `bandA`。
5. `AmbientSynth.renderLoop`：在 `AudioTrack.getState()` 失败分支插入 `AmbientBlockHelper.onChannelInitFailed()`，`:cond_0` 成功入口插入 `onChannelInitOk()`。
6. `MssSingBridge.onMasterToggle(Z)V`：入口调用 `ModelIdleGuard.onTargetChanged(p0)`。
7. `uu.smali`：将唯一的 `StreamHeadProbe.onStreamUri` 调用替换为 `TrafficSaver.onStreamUri`。
8. `AndroidManifest.xml`：注册非导出透明 `aurabuyfix.LoginRelayActivity`（`@android:style/Theme.Translucent.NoTitleBar`）。
9. 设置页精简：宿主设置项方法 `hv4.d` 渲染自定义区域经由 `UpstreamHub.renderSettings`（`UpstreamHub$1` 分组内）调用 `UpstreamHubClean.render(composer)`，只画 5 个原生开关行与「伴听氛围声」「三平台登录状态」两个原生点击行。
10. 文案清理：移除底包未命中占位行、清理编号与调试术语，统一「伴听氛围声」名称。

## 双包构建

`python scripts/build_uifix38_both.py` 依次完成 apktool 重打包、zipalign 4 字节对齐、keystore v3-only 签名（证书 SHA-256 固定校验）与 `aapt dump badging` 包名/版本/应用名断言；共存版在主版构建后临时替换 `com.tencent.qqmusic` → `com.melodymusic`、`QQ音乐` → `Melody Music`、`V4.0.0-qq` → `V4.0.0` 及相关版本资源串，打包后在 `finally` 中恢复主版构建树。
