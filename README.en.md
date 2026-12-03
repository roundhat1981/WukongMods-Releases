# Black Myth: Wukong C# Mods

[简体中文](README.md)

| Mod | Feature | Download |
| --- | --- | --- |
| [PlayerInfo](docs/PlayerInfo.md) | Shows live player stats in the battle HUD | [v0.1.8](https://github.com/roundhat1981/WukongMods-Releases/releases/tag/PlayerInfo-v0.1.8) |
| [ChangeBuild](docs/ChangeBuild.md) | Saves and switches builds for each save file | [v0.12.4](https://github.com/roundhat1981/WukongMods-Releases/releases/tag/ChangeBuild-v0.12.4) |

## Install, update, and uninstall

1. Install [B1CSharpLoader](https://github.com/czastack/B1CSharpLoader) using its upstream instructions.
2. Download the mod-named ZIP from the release's Assets. Close the game and extract it into the game's `b1/Binaries/Win64/CSharpLoader` directory. The DLL should be at `Mods/<ModName>/<ModName>.dll`.
3. To update, replace the DLL. For PlayerInfo, back up and keep your existing `PlayerInfo.ini`.
4. To uninstall, close the game and remove the matching `Mods/<ModName>` directory.

Run `Get-FileHash -Algorithm SHA256 <zip-path>` and compare it with the attached checksum. See the [terms of use](TERMS.md).
