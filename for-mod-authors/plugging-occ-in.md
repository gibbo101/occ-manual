---
title: How OCC and your mod fit together
description: OCC is a mod of its own and yours ships nothing of it; the files in OCC's folder, what happens between Steam and OCC's menu, which mods and which game DLL OCC takes, occ_settings.txt, how a player skips OCC, and the hand-over's log.
tags: [OCC, mods, hand-off, RedAlertI.dll, occ_client.exe, occ_game.exe, load_order, occ_settings.txt, occ_handoff.log, Workshop]
holds_for: OCC 3c5e01a5f
status: working
unproven: [a version of EA's client other than 1.153]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# How OCC and your mod fit together

## When you need this
You want your mod's players to use OCC, or your mod doesn't load in OCC, or OCC doesn't start with your mod ticked.

## Your mod ships nothing of OCC's
OCC is a mod of its own. Your mod keeps its normal `Data/RedAlert.dll` and `ccmod.json`. A player with OCC plays it
there, and one without plays it in EA's client as before.

| File in OCC's folder | What it is |
|---|---|
| `ccmod.json` | The name `OCC`, version 0.1, and `load_order` 1000, so it loads after other mods. That version stays as it is from release to release |
| `Data/RedAlertI.dll` | The DLL that EA's client loads and that starts OCC |
| `Data/occ_client.exe` | OCC, a 64-bit program |
| `Data/occ_game.exe` | The 32-bit helper that [your DLL runs in](../contract/how-occ-calls-your-dll.md#where-your-dll-runs) |
| `changelog.txt` | [OCC's changelog](mod-changelog.md), which What's New after an update comes from too. Its newest release is the version OCC gives on the main menu and in its log |
| `LICENSE.txt`, `NOTICES.txt`, `licences/` | OCC's licence and those of what is built into it |
| `source/` | In the Workshop's copy: the [source](building-occ.md#get-the-source) it was built from |

**`RedAlertI.dll`, `occ_client.exe` and `occ_game.exe` belong together.** Each holds the commit it was built from, and
OCC starts only if all three name the same one. Never swap one alone.

## Asking your players for OCC
**Neither client tells a player that a mod wants OCC.** OCC isn't public on the Workshop yet. Once it is, add it to your
item's required items: Steam then offers it to whoever subscribes to your mod. Subscribing isn't enough, as the player
must also tick OCC, so link them to [Installing OCC](../getting-started/installing.md).

| Your player has | What they see |
|---|---|
| OCC, ticked and never started before | Your mod in OCC, if it is ticked in EA's list too |
| OCC, used before | OCC without your mod, until they load it on [Options > Mods](../playing/mods.md) |
| OCC, not ticked | Your mod in EA's client, without a word about OCC |
| No OCC | The same |

So a mod for OCC alone should say so in its description. One that also works in EA's client loses there only what
[OCC adds](what-occ-adds.md).

## What happens

1. EA's client loads the ticked mods in their load order. It has room for one game DLL. A DLL whose name starts with
   `RedAlertI` takes that place whatever its mod's `load_order`, so OCC's gets it even with your mod first.
2. EA's client asks each DLL that takes the place for its version, `CNC_Version`. Your DLL is asked first. **If yours
   fails that check, EA's client tries no other DLL**: OCC doesn't start, and the player sees EA's own message naming
   your DLL.
3. OCC's DLL lets EA's client finish loading the mods, copies its list of their folders and starts `occ_client.exe`.
   EA's client waits behind its splash picture. It is closed once OCC is up and has had an answer from `occ_game.exe`.
4. The first time, the mods in that list become OCC's own ticks, with any ticked mod that is only a `CCDATA` folder.
   From then on OCC's own Mods page decides, and EA's list no longer matters.

The list can only be read in EA's client 1.153, the version current as this was written. In any other, OCC still starts,
but at a first start it has no mods until the player loads some on OCC's Mods page. `occ_handoff.log` says so.

`occ_game.exe` then loads your DLL, straight from your mod's folder. If that takes over a second, OCC shows the game's
loading screen meanwhile. A DLL that can't be loaded, or crashes as it loads, doesn't bring EA's client back: the player
is on OCC's menu, and [a message names your
mod](../playing/reporting-problems.md#a-match-doesnt-start-or-ends-by-itself).

Every export it has reaches OCC, the optional ones in
[The calls OCC adds](../contract/occ-exports.md) included. Which DLL plays when several mods have one is in
[How mods load and merge](how-mods-load.md).

## Settings: `occ_settings.txt`
An optional file beside `RedAlertI.dll` holds one `NAME=value` line for each setting in
[Running OCC by hand](running-occ.md). It is for tests; players use OCC's Options.
- A setting already in the environment wins over the file. Lines that start with `#`, and names that don't start with
  `OCC_`, are skipped.
- Without an `OCC_MENU` line, OCC opens on its main menu. `OCC_MENU=0` starts a skirmish at once, on the map that
  `OCC_MAP` names, `SCM105EA.INI` by default.
- `OCC_MODS`, `OCC_GAME_DLL`, `OCC_TICKS` and `OCC_PLAYER_NAME` come from the hand-over, so the file can't set them.

## Starting EA's client instead
- **The left Shift key**: held from the click on Red Alert until EA's menu shows, it skips OCC for that start. OCC can
  then be unticked in EA's Options > Mods.
- **A file** named `occ_turned_off_once.txt` in `Documents\CnCRemastered` skips one start, and is deleted by it. It is
  for scripts.
- **By itself, when OCC can't start.** EA's client carries on as if OCC weren't ticked, and `occ_handoff.log` says why:

| Why | In `occ_handoff.log` |
|---|---|
| A program is missing | `no occ_game.exe beside this DLL`, or the other's name |
| One is damaged | `… doesn't say which build it is from` |
| They are of different builds | Both builds, such as `occ_client.exe is build … and occ_game.exe …` |
| Windows won't start OCC | `could not start occ_client.exe`, with Windows' error number |
| OCC ends before it is up | `occ_client.exe ended before it was up`, with its code |
| OCC can't use its helper | `occ_client.exe can't use occ_game.exe`. The rest is in `occ_client.log` |
| OCC isn't up after 90 seconds | `occ_client.exe wasn't up after 90 s and was ended` |

When OCC is skipped, your mod still plays in EA's client. OCC's DLL loads the `Data\RedAlert.dll` of the first ticked
mod that has one, or the install's, and passes every call on to it. An export your DLL lacks answers 0. Each match gets
a freshly loaded copy of your DLL, as it does without OCC. Whether a mod with a DLL but no `CCDATA` folder is found this
way hasn't been tried.

## Logs
- `Documents\CnCRemastered\occ_handoff.log`: the hand-over. The settings it read, the mods it passed on, and why it
  couldn't read a list, load a DLL or start OCC.
- `occ_client.log`, beside `occ_client.exe`: everything after that, [your DLL's crashes
  included](integrating-a-mod.md#if-your-dll-crashes). `occ_game.exe` has no log of its own.

## How it was verified
Read from OCC's code at ff126229 (`tools/handoff_probe`). OCC's test notes, all with EA's client 1.153, have the stock
game, Tiberian Factions and CFE Patch Redux played after the hand-over, each from its own DLL. In those runs OCC's DLL
lay inside a mod; OCC has since been started as a mod of its own. With Shift held EA's client stayed, and two matches in
a row there loaded all their ore and map objects. No other version of EA's client has been tried.

The files, the one build and when EA's client carries on were read at 922f2634, whose tests cover each row of that
table. The changelog and the version were read at 3c5e01a5f.
