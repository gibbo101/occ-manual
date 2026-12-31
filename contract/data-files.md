---
title: "Data files"
description: "Every data file that OCC reads from a mod, whose format it has, and an exact reference for the two short ones that only OCC reads, and GameConstants_Mod.xml."
tags: [OCC, contract, XML, Tilesets_Mod.xml, MapFades_Mod.xml, WeaponPointers_Mod.xml, GameConstants_Mod.xml, GameObjectFiles.xml, SFXEventFiles.xml, data files]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Data files

## When you need this
You write a data file for OCC and need its exact form, or want to know whether OCC reads one at all.

OCC reads a file as it starts, leaves out what it can't use, and says so in `occ_client.log`. [Check your
mod](../for-mod-authors/check-your-mod.md) lists the same without a start.

## The files only OCC reads
All go in `Data/XML`. EA's client passes over them. A game DLL can [give the text of any of
them](../for-mod-authors/data-from-your-dll.md) in place of its mod's file.

| File | What it is for |
|---|---|
| `Campaigns_Mod.xml` | [Campaigns](campaigns-xml.md) |
| `Factions_Mod.xml` | [A faction's look and sound](factions-xml.md) |
| `Pages_Mod.xml` | [A settings page, a list of add-ons, a mod's news, the main menu's slot and words, and the lobby's factions, colours and tabs of maps](pages-xml.md) |
| `Tilesets_Mod.xml` | [More tileset files](#tilesets_modxml) |
| `MapFades_Mod.xml` | [Fades of the map](#mapfades_modxml) |
| `WeaponPointers_Mod.xml` | [The pointer each superweapon is aimed with](#weaponpointers_modxml) |

**[`changelog.txt`](../for-mod-authors/mod-changelog.md) is OCC's too.** It is plain text and stands beside
`ccmod.json`, not in `Data/XML`. What follows here is for the six.

**Until OCC's public release their entries [may still change](rules.md).**

### Version and Game
Two attributes of the outer element of each of the six, both optional:
- **`Version="1"`:** the [contract](rules.md) the file was written for, 1 if left out. A file for a later one is still
  read, and the log says that this OCC is older.
- **`Game="RA"` or `"TD"`:** the game it is for. OCC passes over one for Tiberian Dawn, and the log says so.

### What the log says of a mistake
**Each name that OCC doesn't know is left out, with its line:** `Factions_Mod.xml, line 12: a DefaultIcons has no
LargeIconNmae: did you mean LargeIconName?` At most 20 lines come for a file, then how many more there are. Inside EA's
own elements of `Campaigns_Mod.xml` only [`--check`](../for-mod-authors/check-your-mod.md) names them.

## Rules for every XML file
- **UTF-8,** with or without a byte order mark, whatever `encoding` the file names. No CDATA and no DTD.
- **Only `&amp;`, `&lt;`, `&gt;`, `&quot;` and `&apos;`** are turned into their characters. Type any other as itself.
- **Element and attribute names** count in any case in the six files that only OCC reads. In EA's, write them as the
  game's own file does.
- **Write a name exactly as it stands where it is defined.** Case counts for mouse pointers (but not in
  `WeaponPointers_Mod.xml`), team colours, `RedAlert` in `ExternalGameID` and the widgets of a scene, and for a name
  your DLL returns. It doesn't for files, textures, sound events, factions, campaigns, missions, instances, pages and
  `true`.
- **Write a scene as `Art/GUI/MyMod/Page.bui`,** with the extension. Without `Art/GUI/` its folders are dropped, and OCC
  looks for `Data/ART/GUI/Page.bui`. Only a `Value` in `GUIFileNames` may leave out both.
- In the files only OCC reads, a text is a text ID or plain words, except where a page says otherwise.

## The game's files that OCC reads from a mod
Their formats are EA's. **"Laid over"** means that OCC reads the game's and then one mod's copy alone: that of [the
lowest mod in the player's list](../for-mod-authors/how-mods-load.md#the-order) that has the file. It needs only what
you add or change.

| Under `Data/XML` | How a mod's copy is used |
|---|---|
| `GameConstants_Mod.xml` | [Laid over the game's](#gameconstants_modxml) |
| `OBJECTS/UNITS/RABUILDABLES.XML`, `CNCRATEAMCOLORS.XML` | Laid over the game's |
| A file of player colours, under a name of your own | Laid over the colours above it while the player has [picked it](../for-mod-authors/player-colours.md) |
| `TILESETS/`: `RA_UNITS`, `RA_STRUCTURES`, `RA_VFX`, `RA_TERRAIN_TEMPERATE`, `RA_TERRAIN_SNOW`, `RA_TERRAIN_INTERIOR`, `RA_TERRAIN_SHROUD`, `RA_RADARMAP`, `COMMON_UI`, `COMMON_VFX`, `COMMON_MISC`, all `.XML` | Laid over the game's. A file of any other name needs [`Tilesets_Mod.xml`](#tilesets_modxml), except a theatre's of your own, which has its tileset's name |
| `AUDIO/SFXEVENTSLOCALIZED.XML`, `AUDIO/SFXEVENTSNONLOCALIZED.XML`, `AUDIO/MUSICEVENTS.XML`, `AUDIO/AMBIENTSFXAUDIO.XML` | Laid over the game's |
| `GameObjectFiles.xml`, `AUDIO/SFXEventFiles.xml` | [Lists of more files](#lists-of-more-files) for the two rows above: every mod's |
| `MOUSEPOINTERS.XML`, `MOUSEPOINTERSX2.XML` | Every mod's, laid over the game's |
| `CNCModGameCommands.xml` | [Build keys](../for-mod-authors/build-keys.md): the winning mod's is read; the game has none for this |
| `OBJECTS/MISC/FACTIONS.XML`, `INSTANCES.XML`, `CNCMAPPREVIEWDATA.XML`, `INPUTTRANSLATORCONFIGURATIONS.XML`, `GAMECONSTANTS.XML`, `CNCRABONUSCONTENT.XML` | Replaces the game's whole |
| `GUITEXTURESETS.XML`, which goes in `Data/ART/GUI` and not here | Replaces the game's whole. To add sets alone, use `TextureSet` in [`Campaigns_Mod.xml`](campaigns-xml.md#the-outer-element) |
| `AUDIO/AUDIO_SYSTEM_CONSTANTS.XML`, `AUDIO/AUDIO_CONSTANTS.XML` | Volumes, limits and the jukebox's tracks: laid over the game's |
| `AUDIO/AUDIO_GUI.XML` | The interface's sounds: replaces the game's whole |
| `AUDIO/MOVIEAUDIOEVENTFILES_ENGLISH.XML`, `_GERMAN` and `_FRENCH`, and the files they name | Subtitles of films, [by the voice heard](../for-mod-authors/languages.md#your-films): each replaces the game's of that name |
| `PROGRESSIVECAMPAIGNFILES.XML`, `PROGRESSIVECAMPAIGNMISSIONFILES.XML`, and the files they name | Each replaces the game's of that name |
| `TILEPATCHES/MAPS/RA/…`, `TILEPATCHES/PATCHES/…` | Each replaces the game's of that name |

If a file isn't in this list, don't count on it.

`INSTANCES.XML` also makes the lobby's official maps: [Skirmish
maps](../for-mod-authors/skirmish-maps.md#on-the-official-list).

## Lists of more files
A mod can keep its objects and sound events in files of its own, so that two mods can each add some. It names them in
two lists, in the format of the game's:

```xml
<Game_Object_Files>
    <File>Objects\Units\MyBuildables.xml</File>
</Game_Object_Files>
```

```xml
<SFXEvent_Files>
    <File>MySounds.xml</File>
</SFXEvent_Files>
```

| | `GameObjectFiles.xml` | `AUDIO/SFXEventFiles.xml` |
|---|---|---|
| In | `Data/XML` | `Data/XML/AUDIO` |
| A `File` counts from | `Data/XML` | `Data/XML/AUDIO` |
| The file is like | `RABUILDABLES.XML`: OCC takes icons, names and descriptions | `SFXEVENTSNONLOCALIZED.XML`; it may hold `SFXEvent` and `LocalizedSFXEvent` together |
| Two mods with one entry | The winning mod's counts, and what it leaves out comes from the next | The winning mod's counts, whole |

- **Every loaded mod's lists are read.** The copy of a listed file is the listing mod's own, else the winning mod's that
  has it, else the game's.
- **`RABUILDABLES.XML`, `SFXEVENTSNONLOCALIZED.XML` and `SFXEVENTSLOCALIZED.XML`** still come from the winning mod
  alone, listed or not.
- **At most 64 files** in each of the two, over all the mods, the winning mod's first.
- **For EA's client too, start from the game's own list**, in `CONFIG.MEG`, and add to it: a mod's copy [takes its
  place](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/overriding-launcher-data). OCC needs
  only your lines.

## Tilesets_Mod.xml
```xml
<TilesetFiles>
    <File Prefix="TD">Tilesets\TD_Units.xml</File>
    <FullSize>MYBEAM</FullSize>
</TilesetFiles>
```

| | |
|---|---|
| `File`, its text | A tileset file, from `Data/XML`: a mod's, else the game's. `..` and `:` aren't allowed |
| `Prefix` | Put before each tile's name. None if left out |
| `FullSize`, its text | An asset name as the DLL gives it, in any case, without a `~` before it. It is drawn at its whole size [from 256 pixels up](../for-mod-authors/drawing.md#how-big). All the mods' names count |
| At most | 64 `File`s, over all the mods |
| Merging | The lists are joined, the winning mod's first. Red Alert's own tiles, with the mods' copies, win over listed ones. Of two listed tiles with one name the first counts, and the log says whose |

## MapFades_Mod.xml
```xml
<MapFades>
    <MapFade Sound="CHRONO2" Out="0.5" Hold="1" Back="2" Tint="190,210,255"/>
</MapFades>
```

| Attribute | Type | Left out |
|---|---|---|
| `Sound` | A sound's name as the DLL sends it, without `RAR_SFX_`, in any case | Any name, if there is a `Number` |
| `Number` | Whole number | Any number, if there is a `Sound` |
| `Out`, `Hold`, `Back` | Seconds, 0 to 60 | 1, 0, 1 |
| `Tint` | Red, green and blue, 0 to 255, commas between | The game's grey |
| `Off` | `true` or `false` | `false` |

An entry needs a `Sound` or a `Number`; with both, both must fit. The lists are joined, the winning mod's first, and the
first entry that fits counts. One with a mistake is left out whole, and the log says `map fades:` with its line in the
file. With `Off="true"` the times and the tint aren't looked at.

## WeaponPointers_Mod.xml
```xml
<WeaponPointers>
    <Aim Weapon="9" Pointer="POINTER_PLAYER_SUPERWEAPON_AIRSTRIKE"/>
</WeaponPointers>
```

| Attribute | Type | Left out |
|---|---|---|
| `Weapon` | Whole number from 2: [the superweapon](../for-mod-authors/mouse-pointers.md#a-pointer-for-each-superweapon) | The entry is left out |
| `Pointer` | A name in the game's `MOUSEPOINTERS.XML` or a mod's, in any case | The entry is left out |

The lists are joined, the winning mod's first, and the first entry for a weapon counts. **From 13 on, only the mod whose
DLL plays can name a weapon.** An entry that can't be used is left out, and the log says `weapon pointers:` with its
line; the next entry for that weapon then counts.

## GameConstants_Mod.xml
The format is EA's. Only the winning mod's file is read.

```xml
<GameConstants>
    <GameConstantsClass>
        <CNCZoomFactors overwrite="true"><ZoomFactor>1.0</ZoomFactor><ZoomFactor>2.0</ZoomFactor></CNCZoomFactors>
        <CNCGameSpeedDefault>3</CNCGameSpeedDefault>
    </GameConstantsClass>
</GameConstants>
```

`GameConstantsClass` must be inside another element. A list adds to the game's; with an `overwrite` attribute, whatever
its value, it takes its place. An item of a list is an `Entry`, except where the table names another. OCC uses these and
no others:

| Name | Limits |
|---|---|
| `CNCGameSpeedMods`, `CNCGameSpeedDefault`, `CNCGameSpeedTextIDs` | Factors 0.05 to 16, 16 of them |
| `CNCZoomFactors` | Items are `ZoomFactor`: 0.05 to 16, 64 of them, in any order |
| `CNCStartingUnits`, `CNCRATechLevels`, `CNCStartingCredits`, `CNCOreRegrowth`, with `CNCUnitCountDefault`, `CNCRATechLevelDefault`, `CNCCreditsDefault`, `CNCTiberiumRegrowth2Default` | Whole numbers; a default is a place in its list, from 0 |
| `CNCCratesDefault`, `CNCBasesDefault`, `CNCDestroyStructuresDefault`, `CNCProductionQueueDefault` | `true` or `false` |
| `CNCRATheaterTilesets` | Items are `Tileset`: one for each theatre, from 0, by [its name, not a path](../for-mod-authors/more-art.md#theatres); up to 64 besides Red Alert's own |
| `CNCDisableLegacyGraphicsOption` | `true` or `false` |
| `CNCEnableModHotKeyGameCommands` | `true` turns on the [four commands of your DLL's own](../for-mod-authors/build-keys.md#a-key-for-a-command-of-your-own) |
| `CNCPingHistorySize`, `CNCPingTimeoutSeconds`, `ChatFadeTime` | Numbers |
| `TacticalScrollSpeeds`, `MinimumDragSelectDistance` | Numbers |
| `DragSelectFillColor`, `DragSelectOutlineColor` | The selection box: `R`, `G`, `B` and `A` inside, each 0 to 1 |
| `DragSelectOutlinePixelWidth` | Whole pixels, of the screen's own |
| `BasicTooltipDisplaySpeedMaxSeconds`, `BasicTooltipDisplaySpeedIncrementSeconds` | Seconds, for the tooltip's slider |
| `GraphicsSwapHelperDelaySeconds`, `GraphicsSwapHelperShowSeconds` | Seconds, for the prompt that names the classic graphics key; 10 and 60 if no file has them |
| `LoadingScreenHintTextIDs` | Items are `entry`, small, each with a `TextID` and a `BaseFaction`: `Unspecified` or `Faction5`, in that case. With any other, or none, it never shows |
| `BattleLoadHintCycleSeconds` | Seconds |
| `RadarMapResolution` | Pixels each way of the radar's picture of the ground, 1024 in the game. Over 2048 it is halved until it isn't |

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the limits, the merging, the lists of files and broken files. What a
DLL can give, `changelog.txt` and what `Pages_Mod.xml` holds were read at b37ce1ff, and the rules of
`CNCRATheaterTilesets` at 752602dc with their tests.
