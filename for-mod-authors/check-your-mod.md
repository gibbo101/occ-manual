---
title: "Check your mod"
description: "Have OCC read your mod without starting the game and list what is wrong - misspelt names with their line, pictures, scenes, sounds and texts that aren't there, and what your DLL lacks."
tags: [OCC, mod authors, agents, --check, occ_check.log, validate, misspelt, missing texture, exit code]
holds_for: OCC 3c5e01a5f
status: working
unproven: ["`--with` in a run"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Check your mod

## When you need this
You changed something in your mod and want to know whether OCC can read it all, before you play or publish. A script or
an agent can ask the same.

## Run it
From a command prompt in the folder of `occ_client.exe`, with your mod's folder, the one that holds `ccmod.json`:

```bat
occ_client.exe --check "C:\MyMods\My-Mod"
```

It opens no window, changes no setting and never runs the mod's DLL. So it is safe for a mod you have just downloaded.

```
occ version 0.1.3, build 3c5e01a5, 64-bit
My-Mod 1.2, for RA, load_order 1
Factions_Mod.xml: 2 factions
  line 12: a DefaultIcons has no LargeIconNmae: did you mean LargeIconName?
Pages_Mod.xml: 1 settings page, 9 settings
  line 20: there is no scene Art/GUI/MY_SIDEBAR.BUI
RedAlert.dll: 32-bit, contract calls OCC_Contract, OCC_Get_Marks; all of EA's calls
2 problems
```

**The first line is OCC's own version and build.** Give it along when you pass the answer on.

**The answer is also in `occ_check.log`,** beside `occ_client.exe`, as the command prompt doesn't always show it.

| It ends with | |
|---|---|
| 0 | No problems |
| 1 | Some |
| 2 | It couldn't check: no such mod folder, or no game in the folder given |

## The game's folder, and other mods
- **The game's install** is found from OCC's own place or your mod's, in Steam's library. If it isn't, give it as the
  second folder. Without it the pictures, sounds and scenes your files name aren't looked for, and your mod's line says
  so.
- **If your mod needs others,** name their folders after `--with`, or what comes from them counts as missing. What is
  wrong in them isn't counted.

```bat
occ_client.exe --check "C:\MyMods\My-Mod" "D:\Games\CnCRemastered" --with "C:\MyMods\Big-Mod"
```

## What it looks at
- **`ccmod.json`,** OCC's own six data files, and all else in the mod that OCC loads: texts, tilesets, sounds, music,
  pointers, and copies of the game's files.
- **Names in the six files** that OCC doesn't know, with their line and the name you may have meant.
- **What the six files name:** pictures, scenes, sounds, ambience, music, films, maps, texture sets, houses, team
  colours, superweapons' pointers, [files of player colours](player-colours.md) and what is in them, and text IDs. In a
  match a missing one shows only when it is wanted, but for a superweapon's pointer, which the log names as the match
  starts.
- **A settings page's scene,** against [the widgets the page needs](../contract/pages-xml.md#the-widgets), and [a news
  scene](mod-news.md#in-a-scene-of-your-own) against its own.
- **The buttons of a settings page's scene:** it names those that [look the same picked or
  not](settings-page.md#a-scene-of-your-own), such as `nothing shows that Settings_Choice0_0 is picked, nor 5 more`, and
  their texture set. A menu's buttons aren't checked for it.
- **Each [changelog](mod-changelog.md):** a version or date that isn't one, a release without a word, and a file for a
  language that is never read. A `changelog.txt` in another form is a note and no problem.
- **[The menu's pictures and the window's icon](menu-logo-and-icon.md):** whether they can be read.
- **The DLL,** read as a file: whether it is 32-bit, which of [OCC's calls](../contract/occ-exports.md) it has, any
  under an old name, and which of EA's it lacks. With [`OCC_Get_Factions`](own-factions.md) among them, any name that
  could be one of its factions' passes, as only running the DLL would tell. What it gives with
  [`OCC_Get_Data`](data-from-your-dll.md) isn't checked either, and a note says so. Nor is the number that
  `OCC_Contract` returns.

A field of EA's own in `Campaigns_Mod.xml` that OCC doesn't use is a note and no problem, as EA's client may use it.

**No problems doesn't mean that it plays well.** The check can't see what your DLL does, or whether a picture looks
right.

## How it was verified
Read from OCC's code at 3c5e01a5f, whose tests run it on whole and broken mods. For this page it was run on the example
mod with a DLL, which had no problems, on a file with a misspelt name, which it gave with its line and the right name,
and on a folder that isn't there. The three ended with 0, 1 and 2. It was also run on this manual's own examples of data
files. The lines above are the example in OCC's notes. The check of a settings page's buttons was
read with its test at 820eb45d.
