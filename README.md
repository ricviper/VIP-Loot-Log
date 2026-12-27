# VIP Loot Log (VLL)

**Know what you picked up, without changing what you have equipped.**

A free standalone quality-of-life mod for Thief: The Dark Project Remastered by Ric Viper / Thief VIP Studio / Conselho dos Guardiões.

## Features
- Temporary pickup notifications for actual inventory items, using the game's localized item names.
- White inventory notifications and golden loot notifications (gold, gems and goods).
- Separate wealth summary on the right side, below the center of the screen: latest collected loot category and value plus accumulated total.
- Pickup notifications last five seconds; the wealth summary lasts eight seconds.
- The custom wealth summary hides when the native loot item is selected.
- Works without auto-equip, external DLLs, VIP priority, VIP Bridge or VIP Mod Manager.
- No original game files or gameplay rules are changed.

## Installation
1. Download `VIP_Loot_Log-v0.1.1.zip` from Releases and extract `VIP_Loot_Log.kpf` (or download the KPF directly).
2. Place it in the game's `mods` directory.
3. Enable it in Extras > Mods and apply changes, or use VIP Mod Manager with normal priority.
4. Restart the game. Disable any older VLL test versions.
5. Turn off auto-equip in the game options if desired.

## v0.1.1 changelog
- Fixed repeated false Water Arrow pickup notifications during the Holy Water countdown.
- The wealth summary now displays the latest loot category/value plus accumulated total.
- Inventory changes are tracked by item identity and count, not by mutable display names.

## Compatibility / limitations
Version 0.1.1 matches the published Nexus release and is based on tested prototype 013. Tested on the Steam edition; other editions and fan missions may need further validation. Loot is reported by category rather than individual treasure name. Item names use the engine localization; wealth labels currently support English and Brazilian Portuguese (other languages may show English). Map/objectives totals, configurable placement/timing and fade effects are not included yet. Inventory changes are sampled, so very rapid additions/removals may not be individually reported.

## Português (Brasil)
Veja o que Garrett acabou de pegar sem trocar o item equipado. Notificações brancas para itens e douradas para ouro, joias e mercadorias. O resumo de riquezas possui duração independente e não duplica o painel original quando a bolsa está selecionada.

Baixe o KPF em Releases, coloque na pasta `mods`, ative em Extras > Mods (ou no VMM em prioridade normal) e reinicie. Desative protótipos anteriores. Não exige DLL, Bridge ou VMM.

**v0.1.1:** corrige as falsas notificações de flechas de água durante a contagem regressiva da água benta. O painel mostra a última riqueza coletada e o total acumulado.

## Downloads and feedback
- [Nexus Mods (Remastered)](https://www.nexusmods.com/thiefthedarkprojectremastered/mods/35)
- [ModDB (Remastered)](https://www.moddb.com/mods/vip-loot-log-vll)
- [Thief Gold / NewDark edition](https://github.com/ricviper/Thief-VIP-Gold-Mods/releases)

Report issues with the campaign, game version and steps to reproduce.

AI disclosure: ChatGPT generated and refined the Squirrel script and assisted with documentation under Ric Viper's direction. Ric led design, gameplay testing, validation and release decisions.
