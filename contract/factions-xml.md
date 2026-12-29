---
title: "Factions_Mod.xml"
description: "Every field of Factions_Mod.xml that OCC reads - its place, what it takes, what happens without it, how several mods merge, and what the log says of a mistake."
tags: [OCC, contract, Factions_Mod.xml, LooksLike, Tooltip, SFXMap, ScoreBarSet, RadarOnSheet, GUIFileNames, FACTIONS.XML]
holds_for: OCC a0da2e33
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Factions_Mod.xml

## When you need this
You write a `Data/XML/Factions_Mod.xml` and need every field. An example to copy and what each looks like are on [Your
factions, text and art in data](../for-mod-authors/faction-data.md).

## The form
```xml
<ObjectTypeList>
    <ObjectTypeClass Name="Faction3">
        <EncyclopediaComponent>
            <ObjectNameTextID>TEXT_MY_FACTION</ObjectNameTextID>
            <DefaultIcons>
                <LargeIconName>MY_CREST.tga</LargeIconName>
                <SmallIconName>MY_ICON.tga</SmallIconName>
            </DefaultIcons>
        </EncyclopediaComponent>
        <FactionComponent>
            <TopLevelGUIListAlt>
                <entry><SceneName>Art/GUI/MY_Tactical.bui</SceneName><PrimaryScene>True</PrimaryScene></entry>
            </TopLevelGUIListAlt>
            <GUIFileNames>
                <Entry><Key>DialogBox</Key><Value>MyMod/MyBox</Value></Entry>
            </GUIFileNames>
            <SFXMap>
                <entry><key>BCT1</key><value>MY_SFX_BYE</value></entry>
            </SFXMap>
            <ScoreBarSet>ScoreProgressBar_Red</ScoreBarSet>
            <RadarOnSheet>MY_RADAR_ON.tga</RadarOnSheet>
            <RadarStaticSheet>MY_RADAR_STATIC.tga</RadarStaticSheet>
            <Tooltip>TEXT_MY_FACTION_TIP</Tooltip>
        </FactionComponent>
    </ObjectTypeClass>
</ObjectTypeList>
```

Names of elements count in any case, and so do `Faction3` and each `Key`.

## The fields
`Name` is `Faction3` (Spain), `4` Greece, `5` Russia, `6` England, `7` Ukraine, `8` Germany, `9` France or `10` Turkey,
or the name of [a faction your DLL adds](../for-mod-authors/own-factions.md). A `Faction` element in the
`FactionComponent` comes before it.

| Field | Type | Left out |
|---|---|---|
| `ObjectNameTextID` | A text ID or plain words. One with `TEXT_` in it, no space and no text falls back to the country's name. Prefer an ID: [`--check`](../for-mod-authors/check-your-mod.md) calls plain words here a missing text | The country's name |
| `LargeIconName`, `SmallIconName` | A texture or a UI atlas region | The scene's logo; the country's flag |
| `TopLevelGUIListAlt` | The `entry` with `PrimaryScene` `True` is the match scene. The others are searched for the scene that draws the match's messages | The country's |
| `GUIFileNames` | `Key` is one of [these](#scenes-by-key). `Value` is a scene under `Data/ART/GUI`: bare, as `MyMod/MyBox`, or whole, as `Art/GUI/MyMod/MyBox.bui`. The extension can be left out | [Below](#scenes-by-key) |
| `SFXMap` | `key` is one of the nine codes below, in any case. `value` is a sound event, whole or without `RAR_SFX_`; empty is silence | The game's line |
| `ScoreBarSet` | A `Progress_Bar` set in `GUITEXTURESETS.XML` with a `Filled_Middle` | Red for Russia and Ukraine, yellow for the rest |
| `RadarOnSheet`, `RadarStaticSheet` | A texture with its pictures in a grid | The scene's own |
| `Tooltip` | A text ID or plain words, for its row in the lobby where [the lobby's list](pages-xml.md#factions-and-colours) gives none | The country's, `TEXT_FACTION_BONUS_…` |
| `LooksLike` | Only for a faction your DLL adds, where the DLL names no country: `Faction3` to `Faction10` | The country with its number, or England |

The codes of `SFXMap`: `MISNWON1`, `MISNLST1`, `BCT1`, `SLCTTGT1`, `NODEPLY1`, `REPAIR1`, `NOPOWR1`, `SAVE1`, `LOAD1`.
EA's names for four of them work too: `FACTION_EVENT_GUI_SFX_MISSION_COMPLETE`, `…_MISSION_FAILED`, `…_REPAIRING` and
`…_NOPOWER`.

## Scenes by key
| `Key` | Whose entry counts |
|---|---|
| `TacticalPauseMenu`, `UI_GameOptionsConsolidated`, `RevertDialog` | In a match, the player's country's; then `Faction5`'s; then the game's own scene |
| `UI_LoadingScreen` | The same for a skirmish. For any mission `Faction5`'s, whoever plays it; then the game's own scene |
| `DialogBox` | In a match, the country's; then `Data/ART/GUI/DialogBox.BUI`. If that has no usable box, and in the menus, `Faction5`'s |
| `UI_Skirmish_GameLobby`, `RA/RA_MissionSelect`, `RA/RA_Campaign_Select`, `CNC/CNC_MapSelect`, `UI_Retry`, `RA/RA_UI_SaveGamePopup`, `RA/RA_UI_LoadGame` | `Faction5`'s, for every player |

`Faction5` is Russia. **The game's own entry for a country comes before your `Faction5` one,** so to change a scene in
every match, give it for all eight.

## Merging
For each field and faction, the first of these that gives one counts:
1. for the match scene alone, a [settings page's](pages-xml.md) `SidebarScene`;
2. your DLL's [`OCC_Get_Faction_Data`](occ-exports.md#occ_get_faction_data), for the match scene, `LargeIconName`,
   `SmallIconName`, `ObjectNameTextID`, `Tooltip`, `ScoreBarSet`, `RadarOnSheet`, `RadarStaticSheet`, the scene
   `DialogBox` and each line of `SFXMap`;
3. the file of the winning mod, [the lowest in the player's list](../for-mod-authors/how-mods-load.md#the-order), then
   the next mods';
4. the game's `FACTIONS.XML`.

**For a faction your DLL adds** all of these come first under its own name, and then again under that of the country it
looks like. One with a country's number goes by both names.

`SFXMap` and `GUIFileNames` go entry by entry, so a mod that names one sound leaves the others as they were. The match
scenes are tried in turn until one can be used. An empty field counts as left out, except a `value` in `SFXMap`.

## In the log
| Line | Means |
|---|---|
| `factions: … is left out:` | The file can't be read, or its outer element isn't `ObjectTypeList` |
| `factions: … the game has no faction …` | A `Name` that is no country's, nor one your DLL lists |
| `factions: … line 12: a DefaultIcons has no LargeIconNmae` | A name spelt wrong, often with `did you mean` after it |
| `launcher lines:` | How many of the faction's own lines are used, and codes that are none |

A name that the game's own `FACTIONS.XML` has is never called wrong, even where OCC doesn't use it.

## How it was verified
Read from OCC's code at a0da2e33, whose tests cover the fields, the order and the codes.
