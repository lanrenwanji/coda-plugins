# Coda 插件合集 v2.66（v100）

本次同步更新资产命名、编译目标与系统版本说明：

## 最低 iOS 版本

| 组件 | 最低系统 |
| --- | --- |
| Coda 本体（0.1.7 / 0.1.8-beta1） | iOS / iPadOS 16.0+ |
| CodaPluginShelf.dylib（插件收纳） | iOS / iPadOS 16.0+ |
| CodaAutoPlay.dylib（车机播放） | iOS / iPadOS 16.0+ |
| CodaLiveActivity.dylib（灵动岛实时活动宿主） | iOS / iPadOS 16.2+ |
| CodaArtRound.dylib（底栏圆形封面） | iOS / iPadOS 16.0+ |
| CodaIntents.dylib（快捷指令宿主桥，仅 0.1.7 包） | iOS / iPadOS 16.0+ |
| CodaTweak.dylib（CodaTweak v2.0） | iOS / iPadOS 16.0+ |
| CodaLyrics.dylib（歌词增强 1.76+） | iOS / iPadOS 16.0+ |
| CodaLiveActivity.appex（锁屏 / 灵动岛 / CarPlay 扩展） | iOS / iPadOS 18.0+ |
| CodaWidget-v2.0.appex（CodaTweak 小组件） | iOS / iPadOS 17.0+ |
| 整包 IPA（含实时活动扩展） | 建议 iOS / iPadOS 18.0+ |

> 普通 dylib 插件已按 iOS 16.0 编译；仅 CodaLiveActivity.dylib 使用 iOS 16.2 的 ActivityKit 接口。低于 iOS 18.0 时实时活动 / CarPlay 小卡片不保证可用；低于 iOS 17.0 时 CodaWidget 小组件不可用。

## 本次更新

- 编译目标拆分：CodaPluginShelf、CodaAutoPlay、CodaArtRound、CodaIntents 改为按 iOS 16.0 编译；CodaLiveActivity.dylib 及其宿主桥保持 iOS 16.2。
- README 与 Release 说明同步更新最低系统表：普通 dylib 标注 iOS 16.0+，灵动岛实时活动宿主标注 iOS 16.2+。
- 新增 `CodaWidget-v2.0.appex.zip`（CodaTweak v2.0 小组件扩展包），与 `CodaTweak.dylib` 配套放在 CodaTweak 下。
- 灵动岛扩展资产由 `CodaPluginsLiveActivity.appex.zip` 改名为 `CodaLiveActivity.appex.zip`，与 `CodaLiveActivity.dylib` 相邻。
- README 与 Release 说明已同步更新：插件版本、CarPlay 小卡片、零散资产说明、检测更新逐行说明，以及「设置 → 通用 → 允许与其他应用同时播放」必须关闭的提醒。
- App 内「灵动岛 / 锁屏实时活动」与实时活动插件说明已补充 CarPlay 仪表盘卡片与上述设置注意事项。
- 沿用 v99 的全部内容：CarPlay 小尺寸活动族（三行歌词 / 封面 / 歌名歌手 / 声纹）、CodaTweak v2.0、Now Playing 看门狗与 v96 全部修复。

> 重要：Coda「设置 → 通用 → 允许与其他应用同时播放」默认为关闭，请保持关闭；开启后 iOS 会把 Coda 当作混音 App，系统原生锁屏控件、灵动岛和 CarPlay 播放器都不会显示或变灰。

安装包：`Coda-0.1.7-Plugins-v100.ipa`（推荐）与 `Coda-0.1.8-beta1-Plugins-v100.ipa`。

零散资产：灵动岛用 `CodaLiveActivity.dylib` + `CodaLiveActivity.appex.zip`；CodaTweak 用 `CodaTweak.dylib` + `CodaWidget-v2.0.appex.zip`。
