#!/usr/bin/env python3
# v100: 更新 App 内说明文案，补上 CarPlay 实时活动与混音开关提示
import pathlib

p = pathlib.Path("Sources/Shelf/CodaPluginShelf.m")
s = p.read_text(encoding="utf-8")

old_carplay = 'cell.detailTextLabel.text = @"播放时灵动岛和锁屏显示当前歌曲，点一下跳回 Coda。锁屏能继续放说明这一项正常。";'
new_carplay = 'cell.detailTextLabel.text = @"播放时锁屏、灵动岛和 CarPlay 仪表盘显示封面、三行歌词与控制，点一下回到 Coda。若原生锁屏/灵动岛/CarPlay 控件不显示，请到 Coda 设置 → 通用关闭「允许与其他应用同时播放」。";'
if old_carplay in s:
    s = s.replace(old_carplay, new_carplay, 1)
    print("更新 CarPlay 页说明")

old_summary = 'live.summary = @"锁屏与灵动岛显示当前封面、进度，可上一首 / 播放暂停 / 下一首（源自 xxbcf/Coda）";'
new_summary = 'live.summary = @"锁屏、灵动岛与 CarPlay 仪表盘显示当前封面、三行歌词、进度，可上一首 / 播放暂停 / 下一首（源自 xxbcf/Coda）";'
if old_summary in s:
    s = s.replace(old_summary, new_summary, 1)
    print("更新实时活动插件说明")

p.write_text(s, encoding="utf-8")
