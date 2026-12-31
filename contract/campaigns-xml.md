---
title: "Campaigns_Mod.xml"
description: "Every element of Campaigns_Mod.xml and the parts of EA's campaign data that OCC reads - types, defaults, limits, how mods merge, the widgets of a picker page and what the log says."
tags: [OCC, contract, Campaigns_Mod.xml, Group, Tab, PlayerMissions, Look, Picker, Instance, CampaignMapSelectMapClass]
holds_for: OCC d40584d7
status: working
unproven: [two mods that both change the game's own group]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Campaigns_Mod.xml

## When you need this
You write a `Data/XML/Campaigns_Mod.xml` and need every element. To make a first campaign, start at [Add a
campaign](../for-mod-authors/campaign-mod.md).

## The outer element
`<ModCampaigns ID="MyMod">`. The `ID` is required, has no `/`, `=` or line break, and must never change, as players'
progress is kept under it. It may hold:

| Element | How many |
|---|---|
| [`Group`](#group) | Any |
| [`Look`](#look) | Any |
| [`Picker`](#picker) | One |
| `TextureSet` | Any, as in `GUITEXTURESETS.XML` |
| [`ProgressiveCampaignTypeClass`, `ProgressiveCampaignMissionTypeClass`, `CampaignMapSelectMapClass`, `Instance`](#eas-elements) | Any |

## Group
| | Type | Left out |
|---|---|---|
| `ID` (attribute) | Required. `RedAlert` is the game's campaigns; any other adds a group | The group is left out |
| `Name` | Text, on its row in the picker | A row without words |
| `Title` | Text, the heading of Mission Select | The game's heading |
| `Logo` | Texture | None |
| `Description` | `Entry` elements, one a line | None |
| `Credit`, `StateText` | Text | None |
| `State` | `Open`, `ComingSoon`, `Hidden` | `Open` |
| `Order` | Whole number, lowest first. Groups with the same one stand as they are read | 0 |
| `Tabs` | `Tab` elements. Given to `RedAlert`, they replace the game's six, and with them [the player's own missions](../for-mod-authors/campaign-mod.md#keep-the-players-own-missions) | None; the game's six for `RedAlert` |

## Tab
| | Type | Left out |
|---|---|---|
| `Name` | Text over the list | None |
| `Caption` | Text over the tab, in a scene with `CampaignTab_SampleName` | `Name` |
| `Icon` | An `Icon_Button` set: `Background`, `Toggled_On`, `Mouse_Over`, `Mouse_Down`. [Yours](../for-mod-authors/campaign-mod.md#group-and-tab), or [one of the game's](#the-games-tab-buttons) | None |
| `Campaigns` | `Entry` elements: names of `ProgressiveCampaignTypeClass`es | None |
| `Expansion` | `CounterStrike`, `Aftermath` or any other `ExpansionType`: only those missions | All |
| `PlayerMissions` | `true`: the tab lists [the player's own missions](../playing/own-missions.md). `Campaigns` and the other keys for campaigns then do nothing, and `Name` and `Icon` are the game's if left out | `false` |
| `MissionLabel` | Text before a mission's [number](#a-missions-label), here, on the Load and Save screens and in the pause menu | [The game's label](#a-missions-label) |
| `RowCrest` | An `Icon_Button` set | The mission's side's |
| `State` | As a group's. `ComingSoon` lists nothing | `Open` |
| `Notice` | Text over an empty list | None |

### The game's tab buttons
Red Alert's six are `RA_Mission_Select_Allied_Button`, `RA_Mission_Select_Soviet_Button`,
`RA_Mission_Select_CS_Button` for Counterstrike, `RA_Mission_Select_Aftermath_Button`, `RA_Mission_Select_Ant_Button`
and `RA_Mission_Select_Custom_Button`. Tiberian Dawn's are there too: `Mission_Select_GDI_Button`,
`Mission_Select_NOD_Button`, `Mission_Select_Covert_Button`, `Mission_Select_Dino_Button` and
`Mission_Select_Custom_Button`.

### A mission's label
The first of these that fits:
1. its mission type's own `MissionLabel`, as it is;
2. the tab's `MissionLabel` and a number: its `Mission`, counted from the lowest in its campaign, and on from the
   campaigns before it in the tab. Missions with the same `Mission` share a number;
3. `Counterstrike` or `Aftermath`, by its `ExpansionType`, or `Ant` with its number;
4. its house's word (`Allies`, `Soviet`, `GDI`, `Nod` or `Jurassic`, else `Map`), its `Mission` number, the variant's
   letter, and `W` for a western one.

## Look
For missions of the campaigns it names. The first look to name a campaign counts.

| | Type |
|---|---|
| `Campaigns` | `Entry` elements. Without any the look does nothing |
| `BriefingBackdrop`, `ScoreBackdrop` | Textures |
| `FirstSideName`, `SecondSideName` | Text, on the score screen |
| `TeamColours` | [First of a mission's colours](../for-mod-authors/drawing.md#colours). `<House Name="USSR"><Units>…</Units><Structures>…</Structures></House>`, with names from `CNCRATEAMCOLORS.XML`. The houses are `Spain`, `Greece`, `USSR`, `England`, `Ukraine`, `Germany`, `France`, `Turkey`, `Good`, `Bad`, `Neutral` and `JP`. EA's DLL calls `Good`, `Bad` and `JP` `GoodGuy`, `BadGuy` and `Special`; those names don't work here |
| `UnitsInStructureColour`, inside `TeamColours` | `Entry` elements, each a vehicle's type name in any case, such as `<Entry>HARV</Entry>`. These vehicles take the colour of their house's structures, on the map and the radar. Aircraft, ships and infantry don't |
| `MapBackdrop` | The campaign map's background and exit button: `Allied` or `Soviet`, which have their map painted in, or `Plain`, Tiberian Dawn's, which shows [a picture of yours](#eas-elements). Left out, `Allied` for a campaign of yours |
| `MapMusic` | A music event, whole or without `RAR_` |
| `CreditsAfter` | `true` or `false` |
| `CreditsMusic` | A music event, whole or without `RAR_`, for the credits after the last win. Left out, or with no event of that name, the game's `RED_ALERT_CREDITS_MUSIC` |

Everything left out is the game's. The player's own missions belong to no campaign, so no look counts for them.

## Picker
`<Picker Scene="Art/GUI/MY_CAMPAIGNS.BUI"/>`. The first mod whose scene has what is needed gives the page. `<n>` counts
from 0.

| Widget | |
|---|---|
| `Campaigns_Open`, `Campaigns_Back`, `Campaigns_Row<n>` | Buttons or icon buttons. **The first two and `Campaigns_Row0` must be there**, not inside a hidden group or another `Campaigns_` widget. Rows count from 0 without a gap |
| `Campaigns_RowText<n>`, `Campaigns_RowOn<n>` | The group's name; its name while picked |
| `Campaigns_RowGlow<n>`, `Campaigns_RowLogo<n>` | Art on the picked row; the logo |
| `Campaigns_RowState<n>`, `Campaigns_RowWaiting<n>` | `StateText`; the same for a group coming soon |
| `Campaigns_Name`, `Campaigns_Logo`, `Campaigns_Credit`, `Campaigns_State`, `Campaigns_Waiting` | The picked group's |
| `Campaigns_About<n>` | A line of its `Description`; the last takes the rest |
| `Campaigns_Up`, `Campaigns_Down` | Buttons that move the rows by one, each shown while there are more that way. The mouse wheel moves them too |
| `Campaigns_OpenText`, `Campaigns_BackText` | Keep the scene's words |

OCC shows and hides everything that starts with `Campaigns_`. A text button takes the group's name itself, and an icon
button keeps its art. A picked row with neither an `On` nor a `Glow` is drawn with its set's `Toggled_On`. Open is
hidden for a group coming soon that has no tabs. **Without a usable picker,** Mission Select shows the tabs of every
group in one row.

## EA's elements
They have EA's form, as in the game's campaign files and `INSTANCES.XML`. An element whose name the game or an earlier
mod has is left out. OCC reads these parts:

**`ProgressiveCampaignTypeClass`:** `Name` (attribute), and `CampaignMissions` with an `Entry` for each mission type.
Its `IntroMovie` plays only for the game's two campaigns in Start New Game, so in yours it does nothing. An `Entry` may
name an instance instead, which then has none of a mission type's fields.

**`ProgressiveCampaignMissionTypeClass`:**

| | |
|---|---|
| `Instance` | The mission's instance |
| `MapStageUnlock` | The stage a win opens, from 1. **Left out, 0 or `-1`: a win ends the campaign** |
| `RestoreAllUnits` | An earlier mission's **instance**, whose units come along |
| `RestoreMissionTimer`, `DefaultMissionTimer` | An earlier **mission type**, whose timer comes along; the timer without one, in game ticks, 900 to a minute as EA's code counts |
| `MissionLabel` | OCC's own: the whole label, with no number after it |

**`CampaignMapSelectMapClass`,** the stages and the campaign map:

```xml
<CampaignMapSelectMapClass Name="MY_CAMPAIGN" GuiLayer="RA_ALLIES">
    <DefaultSelectedMapBackground Group="My_Maps" Image="My_Map_1"/>
    <SkipScoreScreen>false</SkipScoreScreen>
    <SkipMapSelectScreen>false</SkipMapSelectScreen>
    <IntroMovie>
        <IntroMovie>MY_MAP_FILM</IntroMovie>
        <SFXEvents><MovieSFXEvent Frame="0" SFXEvent="MY_SOUND"/></SFXEvents>
    </IntroMovie>
    <DefaultTerritoryMovieSFXEvents><MovieSFXEvent Frame="0" SFXEvent="MY_SOUND"/></DefaultTerritoryMovieSFXEvents>
    <Stages>
        <CampaignMapSelectStageClass>
            <Maps><Entry>MY_MISSION_1</Entry></Maps>
            <SkipMapSelect>true</SkipMapSelect>
        </CampaignMapSelectStageClass>
        <CampaignMapSelectStageClass>
            <Maps><Entry>MY_MISSION_2A</Entry><Entry>MY_MISSION_2B</Entry></Maps>
            <TerritorySelectMovie>MY_STAGE_FILM</TerritorySelectMovie>
            <SelectedMapBackground Group="My_Maps" Image="My_Map_2"/>
        </CampaignMapSelectStageClass>
    </Stages>
</CampaignMapSelectMapClass>
```

- **`Name` ties it to its campaign:** the campaign's name, or that without `_CAMPAIGN` at its end, in any case.
- An `Entry` in `Maps` is a mission type or an instance.
- **Without this element a win opens nothing** and the menu comes back, unless `JumpToMissionOnComplete` names the next
  mission. `CreditsAfter` then takes the mission with the highest `Mission` as the last.
- **Stage 1 never shows the map:** its first `Entry` starts. Put a choice in a later stage.
- **`SkipScoreScreen` and `SkipMapSelectScreen` both `true`:** each win starts the next mission at once, and
  the last one opens Mission Select. The Ant missions do this.
- **The next mission's difficulty,** wherever it starts at once, is that of the mission just won, also when it was won
  from a loaded save. Mission Select's slider stays as it was. After an earlier mission won again, which leaves the
  campaign where it stood, it is the campaign's own.
- **The territories** are the widgets `Button_…` in `Stage_<n>`, in the `GuiLayer`'s group of the scene
  `CNC/CNC_MapSelect`. For a stage without any, its first mission starts.
- **The two backgrounds** show only when the look's `MapBackdrop` is `Plain`. `Group` and `Image` are widgets of that
  scene, inside the `GuiLayer`'s group, and not textures. In a stage with a film, the film's last picture is the map
  until a territory is picked, and then the named one shows.
- `Frame` counts a film's pictures from 0. `SFXEvent` is a sound event's whole name, with its `RAR_`.
- `IntroMovie` is an element inside another of the same name here.

The names of films, sounds and pictures above are made up.

**`Instance`.** `Name` and `Variant` are attributes. A field it lacks comes from the instance that `Variant` names, and
so on, 16 at most. An `Instance` here is for missions; official skirmish maps come from
[`INSTANCES.XML`](../for-mod-authors/skirmish-maps.md#on-the-official-list) alone.

| | |
|---|---|
| `OverrideMapName` | The map's file in `CCDATA`: letters, digits, `_`, `-` and dots, 64 at most, with no dot first and no two together. A wrong name leaves the mission out |
| `Mission`, `ScenarioVariant`, `ScenarioDirection` | The game's numbering: a number, `A` to `D`, and `West` or left out. They pick the map where there is no `OverrideMapName`. **Always give `Mission`**, as [the label](#a-missions-label) counts by it |
| `House` | The player's, by the DLL's name for it. If the DLL refuses it, the mission starts as Greece |
| `CDLocation` | The game's data folder for the map: letters, digits, `_` and `-`, 32 at most. A wrong name leaves the mission out. `CD1` if left out |
| `ShowOnMissionSelect`, `IsUnlockedAtStart` | `true` lists it, and lists it from the start. Without the first it is never listed |
| `LocationNameTextID`, `MissionBriefingTextID`, `MissionSelectMapTexture` | Its name, briefing and picture |
| `IntroMovieName`, `BriefMovieName`, `ActionMovieName` | Films of the Introduction button on Mission Select and the Load screen, which shows it only for a mission with any. **The mission itself plays those your DLL asks for** |
| `WinMovieName`, `Win2MovieName` to `Win4MovieName` | Films of the Completion button on Mission Select, once the mission is won. Without the first there is no button |
| `ShowBriefingScreen`, `StartPaused` | [Films and briefings](../playing/campaigns.md#films-and-briefings) |
| `AmbientMusicEventName`, `AmbientSFXEnvironmentName` | Music, without `RAR_`, and ambience |
| `DefaultToLegacyGraphics` | `true` opens it in classic graphics, until the player first uses the switch |
| `ExpansionType` | For a tab's `Expansion`, and the label |
| `OriginalPlatform` | `PSX` or `N64` puts a word before the label, where that is made of the side and the number |
| `ExternalGameID` | `RedAlert`. Without it a `ScheduledText` never says that the timer started |
| `DefaultCampaignName` | The campaign it belongs to. If that campaign lists it, a tab of a mod's shows it under that one alone |
| `JumpToMissionOnComplete` | **The name of the mission** that a win starts at once, a mission type or instance of the same campaign. `true` does nothing |
| `ScheduledText` | [Lines at set times](../playing/campaigns.md#lines-at-set-times) |

## Merging
| | Two mods |
|---|---|
| The same `ModCampaigns` `ID` | The losing mod's file is left out |
| Both change the group `RedAlert` | Field by field, the winning mod's counting. A field that is empty says nothing. `Tabs` and `Description` go whole |
| Any other group with the same `ID` | Both are there |
| Looks | Those of [the lowest mod in the player's list](../for-mod-authors/how-mods-load.md#the-order) that has a `Look` for the campaign |
| Texture sets of the same `Name` and `GUIType`, and EA's elements of the same name | The game's, then the winning mod's, and the log says whose. So none of the game's can be changed here |

## In the log
Lines start with `campaigns:`. They name an element or attribute that a `Group`, `Tab`, `Look` or the outer element
can't have, with its line, a state that isn't one, a campaign or a button's art that no file has, and what was left out.
**They don't name a wrong spelling inside `TextureSet` or EA's elements;**
[`--check`](../for-mod-authors/check-your-mod.md) does. **A mod that leaves no way to the player's own missions** gets
"takes the game's Custom Maps tab away, so nothing lists the player's own missions", with the tab that would. Two more:
`team colours:` for a house that isn't one, and `front end:` for a territory without a mission, a map picture that isn't
in the scene, or a `CreditsMusic` that no event is named.

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the groups, tabs, looks, the picker's widgets and two mods' files.
`PlayerMissions` and the group's `ID` were read with their tests, `CreditsMusic` at 6fc7c0f5 and
`UnitsInStructureColour` at 81415aa7, each with its own. The names of the game's tab buttons are from its own
`GUITEXTURESETS.XML`.
