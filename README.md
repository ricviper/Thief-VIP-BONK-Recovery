# VIP Knockout Recovery (VKR)

You knock out a guard, hide his body in a dark corner and continue exploring. When you return, the body is gone. Somewhere nearby, the guard is back on patrol.

A standalone gameplay mod for **Thief: The Dark Project Remastered** by Ric Viper / Thief VIP Studio / Conselho dos Guardiões.

## v0.2.0 Beta — Normal and Hardcore

Eligible unconscious NPCs can recover after randomized intervals. They give a native audible warning where compatible voice samples exist, can break free from Garrett's shoulder, investigate their surroundings and resume their original behavior. Choose **only one** edition per campaign:

| Edition | Ordinary eligible blackjack knockouts | Eligible thrown-object knockouts with VIP Physical Impact |
| --- | --- | --- |
| Normal | 3–7 minutes | 30–90 seconds |
| Hardcore | 1–3 minutes | 15–45 seconds |

Warning, settling and recovery may add to the actual wake-up time. NPCs knocked out while already asleep, gas knockouts, confirmed gravity-based knockouts from dropped crates or sandbags when using Impact, pre-existing/scripted unconscious actors and dead actors do not automatically recover. Native resistance and mission-specific rules are respected. Gas mines are intended to remain permanent.

VIP Physical Impact and Recovery are independent mods. With both enabled, qualifying thrown-object knockouts are classified so they recover sooner. A physical impact is not automatically a knockout.

## Installation

1. Choose either Normal or Hardcore from the [Releases](https://github.com/ricviper/Thief-VIP-BONK-Recovery/releases) page.
2. Extract the matching `VIP_KO_Normal.kpf` or `VIP_KO_Hardcore.kpf` into the Remastered game's `mods` directory.
3. Enable only one edition using Extras > Mods or [VIP Mod Manager](https://github.com/ricviper/Thief-VIP-Mod-Manager) (normal priority). Disable previous Recovery test builds, the TTmurda Edition and any other concurrent edition.
4. Keep a backup of older saves and start a fresh mission. Existing scheduled recovery times in saves may retain their prior timing.

To uninstall, disable Recovery and start a fresh mission.

## Public beta — compatibility

Development was tested on Windows/Steam in the original campaign, The Black Parade and Endless Rain. Human guards, civilians, Hammerites, mages, ApeBeasts and BugBeasts have demonstrated recovery in development tests. Not every NPC, creature, mission, platform or scripted encounter has been tested; the initial short-timer development tests should not be read as exhaustive duration-mode validation.

Grouped voice banks use a stable compatible sample; the exact engine-selected individual voice is not always known. Unknown custom voices can remain silent. Native knockout resistance, including resistant creatures, is preserved. Other AI/KO mods may conflict. Other distributions and Linux/Steam Deck are not certified.

## Source and downloads

- [Normal source](editions/normal/) and [Hardcore source](editions/hardcore/): exact contents of the publicly released KPF files, including their original installation notes.
- The root-level source files retain the original public v0.1.0 development version for reference. Use the edition-specific source folders for v0.2.0.
- [SHA-256 checksums](SHA256SUMS-v0.2.0-beta.txt) for the two ZIP downloads.
- [Nexus Mods](https://www.nexusmods.com/thiefthedarkprojectremastered/mods/39) · [ModDB](https://www.moddb.com/mods/vip-knockout-recovery).
- For classic Thief Gold/NewDark, use the separate [Gold releases](https://github.com/ricviper/Thief-VIP-Gold-Mods/releases). Those packages and installation steps differ from the Remastered KPFs.

## Report a bug

Feedback from players and FM authors in English or Portuguese is welcome. Please open an [issue](https://github.com/ricviper/Thief-VIP-BONK-Recovery/issues/new/choose) with the game/mod version, campaign and mission, actor type, whether it was awake, knockout method, whether the body was carried, behavior and reproduction steps. Relevant `[VBR062]` log excerpts in `kexengine.log` are helpful; remove personal details and unrelated logs. On Windows the log is under Saved Games/Nightdive Studios/Thief Remastered.

## Português (Brasil)

O Blackjack deixa de ser uma solução permanente. NPCs elegíveis podem recuperar a consciência, avisar com vozes originais e investigar antes de retornar ao comportamento nativo.

- Normal: 3–7 minutos para nocautes comuns elegíveis, 30–90 segundos para nocautes por objetos arremessados elegíveis com o Impact.
- Hardcore: 1–3 minutos para nocautes comuns elegíveis, 15–45 segundos com o Impact.
- Nocautes por gás, vítimas já adormecidas e nocautes confirmados por gravidade de caixotes ou sacos de areia continuam sem recuperação automática; também são excluídos personagens já inconscientes, mortos e casos roteirizados.

Instale somente UM KPF na pasta mods do Remastered, ative em Extras > Mods ou VMM, mantenha backups dos saves e prefira iniciar uma missão nova. Não combine edições ou builds anteriores.

Esta é uma beta pública. Relate falhas em [Issues](https://github.com/ricviper/Thief-VIP-BONK-Recovery/issues).

## Development and AI disclosure

Ric Viper directed gameplay design, functionality, hands-on testing, validation and release decisions. ChatGPT generated/refined Squirrel code and assisted documentation and listings. Original game mechanics and voice samples are used; no AI-generated voices.

Ric Viper — Thief VIP Studio / [Conselho dos Guardiões](https://conselhodosguardioes.com.br/)
