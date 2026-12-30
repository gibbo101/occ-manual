---
title: How mods load and merge
description: Which of the loaded mods supplies the game DLL, the order OCC searches mods in, which files merge entry by entry and which come whole from one mod, and where art and sound are looked for.
tags: [OCC, mod authors, load order, load_order, merge, override, CCDATA, Factions_Mod.xml, ModText.csv, MEG, winning mod]
holds_for: OCC b37ce1ff
status: working
unproven: [every kind of file with two mods in a run]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# How mods load and merge

## When you need this
Your mod shares a file with another, or adds to a bigger mod, and you want to know whose copy counts.

## The order
**The bottom mod in the player's list wins.** This manual calls it the winning mod.

Until the player moves one, the order comes from `load_order` in each `ccmod.json`: **the lowest number is at the bottom
and wins**, equal numbers by name, the first in the alphabet winning. A missing `load_order`, or one in quotes, counts
as 0.

So an add-on to a mod with `"load_order": 5` takes 0 to 4. A negative number counts as a very high one. OCC itself has
1000.

## The game DLL
The winning mod **that has a `Data/RedAlert.dll`** supplies the game; with none, the stock DLL plays. Any other mod with
a DLL is left out whole, as its files were made for its own.

Your DLL gets each remaining mod's `CCDATA` through `CNC_Add_Mod_Path`, the winning mod's first.

## Who has the last word
Where several say the same thing, the first of these counts:
1. what the player picked, on the Bindings page or a mod's settings page;
2. the DLL that plays, through [a call of OCC's](../contract/occ-exports.md);
3. the data files, the winning mod's first.

One thing goes the other way: the [`TeamColours`](campaign-mod.md#look) of a campaign's look come before the DLL's, as
they are for that campaign's missions alone.

## What merges
| File | How |
|---|---|
| Any `.csv` under `Data` | Row by row. For one text ID the winning mod's row counts, unless EA's client [would lose it](faction-data.md#text-any-csv-under-data) and another mod's is good |
| `Data/XML/Factions_Mod.xml` | Field by field, by faction; sounds and scenes entry by entry |
| `Data/XML/Campaigns_Mod.xml` | All are read, and each mod's groups are added. [More on two mods](#two-mods-with-campaigns) |
| `Data/XML/Tilesets_Mod.xml` | The lists are joined, the winning mod's first |
| `Data/XML/MapFades_Mod.xml`, `WeaponPointers_Mod.xml` | The lists are joined, the winning mod's first |
| `Data/XML/Pages_Mod.xml` | Each mod has its own [settings](settings-page.md) and [add-ons](add-ons.md). The lobby's [factions, colours](lobby-lists.md#several-mods-with-lists) and [tabs of maps](skirmish-maps.md#tabs-and-headings) are joined by name. Each mod's [news](mod-news.md) shows. The winning mod's `MenuSlot` counts |
| `changelog.txt` | Each mod's [changelog](mod-changelog.md) is read, and stays its own |
| Files of objects and sound events named in a mod's own [lists](../contract/data-files.md#lists-of-more-files) | Every mod's are read, entry by entry. Where two have one entry, the winning mod's counts |
| `MOUSEPOINTERS.XML`, `MOUSEPOINTERSX2.XML` | Pointer by pointer |
| `TEXTURELIBRARY.GTL` | Picture by picture |
| Maps in `Data/Maps` | All are listed |

### Two mods with campaigns
- **Two mods that change the game's own group**, `RedAlert`: field by field, the winning mod's counting.
- **Two groups with one `ID` in two mods**: both stay, as each belongs to its mod.
- **Two files with one `ModCampaigns` ID**: the losing mod's is left out whole.

## What comes from one mod
**For any other file, the winning mod that has it is read and the rest aren't.** How it is used differs:

| File | The winning mod's copy |
|---|---|
| Tilesets in `Data/XML/TILESETS` | Is laid over the game's, tile by tile. It needs only your own tiles. A file named in `Tilesets_Mod.xml` is used whole instead |
| `SFXEVENTS….XML`, `MUSICEVENTS.XML`, `AMBIENTSFXAUDIO.XML` | Is laid over the game's, event by event |
| `CNCRATEAMCOLORS.XML`, `RABUILDABLES.XML` | Is laid over the game's, colour by colour and item by item |
| `FONTLIBRARY.BFD` | Is laid over the game's, style by style |
| `GameConstants_Mod.xml` | Is laid over the game's, value by value |
| `FACTIONS.XML`, `INSTANCES.XML`, scenes (`.BUI`), `GUITEXTURESETS.XML`, `INPUTTRANSLATORCONFIGURATIONS.XML` | **Replaces the game's whole.** It needs everything the game's has |
| `Data/CONFIG.MEG` | **Replaces the game's whole**, and with it the game's data files, texts and screens. Avoid it |

**All of this is OCC's.** EA's client takes any of the game's own files that a mod has [in place of the
game's](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/overriding-launcher-data), and merges
only `GameConstants_Mod.xml`. For a mod played in both, ship full copies.

Prefer the files that merge: put new sounds and build icons in files of your own, and list them. A whole copy of
`FACTIONS.XML` or `INSTANCES.XML` takes away every other mod's.

## Art and sound
A texture or a sample is looked for by name in each mod, the winning one first, and then in the game. So two mods can
each replace some units.

- Loose textures: `Data/ART/TEXTURES/SRGB`. A mod can also pack them: [More art](more-art.md#pack-your-art).
- Samples: `Data/AUDIO`. Music: `Data/AUDIO/MUSIC`. Films: `Data/ART/MOVIES`.

The window has the icon of the winning mod that has [one](menu-logo-and-icon.md#the-windows-icon).

## See what happened
`occ_client.log` says at the start which mod was left out for its DLL, and names the others in order once a match has
started. On the Mods page, a mod's tooltip says with which others it shares files and whose are used. Files that merge
through a list aren't counted.

## How it was verified
Read from OCC's code at b37ce1ff, whose tests cover the order, the rule for the DLL, and each merged file with two mods
or more. OCC's test notes have Tiberian Factions run with an art mod over it.
