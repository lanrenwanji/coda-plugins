# Coda 插件合集 v2.67（v101）

本次将所有第三方插件同步到当前最新上游版本并重新构建：

## 最低 iOS 版本

| 组件 | 最低系统 |
| --- | --- |
| Coda 本体（0.1.7 / 0.1.8-beta1） | iOS / iPadOS 16.0+ |
| CodaPluginShelf.dylib（插件收纳） | iOS / iPadOS 16.0+ |
| CodaAutoPlay.dylib（车机播放） | iOS / iPadOS 16.0+ |
| CodaLiveActivity.dylib（灵动岛实时活动宿主） | iOS / iPadOS 16.2+ |
| CodaArtRound.dylib（底栏圆形封面） | iOS / iPadOS 16.0+ |
| CodaIntents.dylib（快捷指令宿主桥，仅 0.1.7 包） | iOS / iPadOS 16.0+ |
| CodaTweak.dylib（CodaTweak v2.2） | iOS / iPadOS 16.0+ |
| CodaLyrics.dylib（歌词增强 1.92+，仅 0.1.7 及以下使用） | iOS / iPadOS 16.0+ |
| CodaLiveActivity.appex（锁屏 / 灵动岛 / CarPlay 扩展） | iOS / iPadOS 18.0+ |
| CodaWidget-v2.2.appex（CodaTweak 小组件） | iOS / iPadOS 17.0+ |
| 整包 IPA（含实时活动扩展） | 建议 iOS / iPadOS 18.0+ |

> 普通 dylib 插件已按 iOS 16.0 编译；仅 CodaLiveActivity.dylib 使用 iOS 16.2 的 ActivityKit 接口。低于 iOS 18.0 时实时活动 / CarPlay 小卡片不保证可用；低于 iOS 17.0 时 CodaWidget 小组件不可用。

## 本次更新

- **CodaTweak 升级到 v2.2**（自编译，保留底栏封面正圆与直接调用播放补丁）：
  - 新增「小组件歌词显示」开关，默认关闭；开启后小组件显示当前歌词行，并随整首歌词时间线滚动。
  - 优化点按播放 / 暂停的动画。
  - 播放转动档位改为「关闭 / 常规 / 稍快」三档，默认常规（中号 48 秒、小号 58 秒一圈；稍快为原速度 24 / 29 秒一圈）。
  - 修复播放时插件设置页和长列表滚动每秒顿一下的问题。
  - 继承 v2.1 的证书 / 设备 ID 签名兼容。
- **CodaWidget 小组件扩展包升级到 v2.2**，以 `CodaWidget-v2.2.appex.zip` 提供，放在 CodaTweak 下方与 `CodaTweak.dylib` 配套；构建与发布流水线已改为拉取 v2.2。
- **歌词增强升级到上游 v1.92（当前最新、最终版）**：同步上游 main 源码重新编译，仅适用于 Coda 0.1.7 及以下（0.1.8 已支持系统播放器歌词显示）。README 与发布说明中的版本号已更新为 1.92+。
- **构建号递增**：Coda 0.1.7 包构建号 111，0.1.8-beta1 包构建号 110（方便覆盖旧版本）。
- 其余插件（CodaPluginShelf、CodaAutoPlay、CodaLiveActivity、CodaArtRound、CodaIntents）与宿主流程沿用 v2.66；动态封面 coda-dynamic-cover v1.0.5 仍仅作存档参考，不注入。
- README 已同步更新插件版本、构建号、小组件文件名与最低系统表。

> 重要：Coda「设置 → 通用 → 允许与其他应用同时播放」默认为关闭，请保持关闭；开启后 iOS 会把 Coda 当作混音 App，系统原生锁屏控件、灵动岛和 CarPlay 播放器都不会显示或变灰。

安装包：`Coda-0.1.7-Plugins-v101.ipa`（推荐）与 `Coda-0.1.8-beta1-Plugins-v101.ipa`。

零散资产：灵动岛用 `CodaLiveActivity.dylib` + `CodaLiveActivity.appex.zip`；CodaTweak 用 `CodaTweak.dylib` + `CodaWidget-v2.2.appex.zip`。
