# 黑神话：悟空 C# MOD

[English](README.en.md)

| MOD | 功能 | 下载 |
| --- | --- | --- |
| [PlayerInfo](docs/PlayerInfo.md) | 在战斗 HUD 中显示实时玩家属性 | [v0.1.8](https://github.com/roundhat1981/WukongMods-Releases/releases/tag/PlayerInfo-v0.1.8) |
| [ChangeBuild](docs/ChangeBuild.md) | 保存和切换每个存档的配装 | [v0.12.4](https://github.com/roundhat1981/WukongMods-Releases/releases/tag/ChangeBuild-v0.12.4) |

## 安装、升级与卸载

1. 按上游说明安装 [B1CSharpLoader](https://github.com/czastack/B1CSharpLoader)。
2. 从对应 Release 的 Assets 下载带 MOD 名称的 ZIP，退出游戏，将 ZIP 解压到游戏的 `b1/Binaries/Win64/CSharpLoader`。确认 DLL 位于 `Mods/<MOD名>/<MOD名>.dll`。
3. 升级时替换 DLL。PlayerInfo 已有配置时，先备份并保留现有 `PlayerInfo.ini`。
4. 卸载时退出游戏并移除对应的 `Mods/<MOD名>` 目录。

可用 `Get-FileHash -Algorithm SHA256 <ZIP路径>` 核对附件中的校验值。参见[使用条款](TERMS.md)。
