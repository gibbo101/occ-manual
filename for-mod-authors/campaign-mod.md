---
title: Add a campaign
description: Give a mod campaigns of its own on Mission Select with one file, Campaigns_Mod.xml - start from OCC's example mod, then groups, tabs, looks, several missions, choices on the campaign map and a picker page.
tags: [OCC, mod authors, campaign, Campaigns_Mod.xml, Mission Select, ModCampaigns, Group, Tab, PlayerMissions, Look, Picker, Instance, MapStageUnlock, ShowOnMissionSelect]
holds_for: OCC e3eba797
status: working
unproven: [the example mission won and lost, a campaign with a choice on the campaign map from a mod]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Add a campaign

## When you need this
You have made missions, and want them on Mission Select beside the game's, without replacing any of the game's files and
without a game DLL of your own.

## Start from the example
[OCC's source](building-occ.md#get-the-source) has a whole mod with one campaign of one mission:
`examples/campaign/Example_Campaign`.

1. Copy the folder to `Documents\CnCRemastered\Mods\Red_Alert`, load it on [Options > Mods](../playing/mods.md) and
   restart. Mission Select has one more tab, with a hut on it.
2. Rename the folder, and the mod in `ccmod.json`.
3. In `Data/XML/Campaigns_Mod.xml` change the `ID`, and give everything called `EXAMPLE_…` a name that starts with
   something of yours. Names are shared with the game and with other mods.
4. Put your map in `CCDATA`, and its file name in `OverrideMapName`: letters, digits and `_`, ending in `.INI`.
5. Change the words and the pictures. Pictures are `.DDS` or `.TGA` in `Data/ART/TEXTURES/SRGB`, and are named without
   a path, with `.tga` or no ending.

The map can come from any Red Alert map editor. It needs `Player=` in `[Basic]`, triggers that win and lose, and
waypoint 98, where the view starts. In a trigger the house that wins, loses or hunts is the action's own value, by its
number: 0 Spain, 1 Greece, 2 the USSR. If your player has another side than the example's, change it there too.

**The house** in the mission's `Instance` must be the map's `Player=`. Without a DLL of your own only `Spain`, `Greece`
and `USSR` can be played; for any other, OCC starts the mission as Greece instead and says so in its log.

## The file
```xml
<ModCampaigns ID="MyMod">
    <Group ID="Desert">
        <Name>Desert War</Name>
        <Title>DESERT CAMPAIGNS</Title>
        <Tabs>
            <Tab>
                <Name>Desert War</Name>
                <Icon>MY_DESERT_TAB</Icon>
                <MissionLabel>Desert</MissionLabel>
                <Campaigns><Entry>MY_DESERT</Entry></Campaigns>
            </Tab>
        </Tabs>
    </Group>
    <TextureSet GUIType="Icon_Button" Name="MY_DESERT_TAB">…</TextureSet>
    <Look>…</Look>
    <ProgressiveCampaignTypeClass Name="MY_DESERT">…</ProgressiveCampaignTypeClass>
    <ProgressiveCampaignMissionTypeClass Name="MY_DESERT_1">…</ProgressiveCampaignMissionTypeClass>
    <Instance Name="MY_DESERT_1_MAP" Variant="Mobius_Allied_Campaign_Base">…</Instance>
</ModCampaigns>
```

**The `ID` files your players' progress, so never change it.** Words are plain text or a text ID. The last three
elements are EA's own, as in its campaign files and `INSTANCES.XML`.

### Group and tab
| Group | |
|---|---|
| `ID` | `RedAlert` is the game's own group, which you can change; any other adds one. Give `RedAlert` a `Tabs` and yours **replace** the game's six |
| `Title` | The page's heading while one of its tabs is picked |
| `Name`, `Logo`, `Description`, `Credit` | For a picker, below |
| `State`, `StateText` | `Open`, `ComingSoon` or `Hidden` |
| `Order` | Lowest first. The game's is 0 |

| Tab | |
|---|---|
| `Name` | Heads the list |
| `Icon` | Its button: a `TextureSet` of yours with four pictures, or [one of the game's](../contract/campaigns-xml.md#the-games-tab-buttons) |
| `Campaigns` | The campaigns it lists |
| `MissionLabel` | The word before a mission's number |
| `RowCrest` | The texture set of its rows |
| `Expansion` | Lists only that expansion's missions |
| `State`, `Notice` | `ComingSoon` or `Hidden`, and the words over an empty list |

A tab's button is a `TextureSet` with four pictures, for the button as it is, picked, under the pointer and held down:

```xml
<TextureSet GUIType="Icon_Button" Name="MY_DESERT_TAB">
    <Texture Quad="Background">MY_DESERT_TAB_OFF.tga</Texture>
    <Texture Quad="Toggled_On">MY_DESERT_TAB_ON.tga</Texture>
    <Texture Quad="Mouse_Over">MY_DESERT_TAB_HOVER.tga</Texture>
    <Texture Quad="Mouse_Down">MY_DESERT_TAB_PRESSED.tga</Texture>
</TextureSet>
```

On the game's page a button is about 94 by 38 pixels at 1920x1080, so pictures of twice that stay sharp at 3840x2160.
More than five tabs get narrower to fit the row. A set for `RowCrest` is written the same way.

**Without a [picker page](#a-picker-page) your campaigns are on Mission Select alone.** Start New Game stays the game's
choice of side.

To show your campaigns alone, hide the game's: `<Group ID="RedAlert"><State>Hidden</State></Group>`.

### Keep the player's own missions
The last of the game's six tabs, Custom Maps, lists [the missions the player made or subscribed
to](../playing/own-missions.md). **If you give `RedAlert` tabs of your own, or hide it, that tab goes too,** and OCC's
log warns of it. Give them a way with a tab in any group:

```xml
<Tab>
    <PlayerMissions>true</PlayerMissions>
</Tab>
```

It has the game's name and button, unless you give it a `Name` and an `Icon`. The player sees the same list and folders,
and comes back to this tab after a mission started there.

**For a row of its own in a picker,** make it the only tab of a group. The row takes the group's `Name` and `Logo`:

```xml
<Group ID="MyOwnMissions">
    <Name>MY MISSIONS</Name>
    <Tabs>
        <Tab><PlayerMissions>true</PlayerMissions></Tab>
    </Tabs>
</Group>
```

To check it, put a mission in the player's folder, open Mission Select with your mod on and pick the tab.

### Look
What a campaign's missions wear. Leave out what should stay the game's.

| Look | |
|---|---|
| `Campaigns` | The campaigns it is for |
| `BriefingBackdrop`, `ScoreBackdrop` | Pictures behind the two screens |
| `FirstSideName`, `SecondSideName` | The two sides on the score screen |
| `TeamColours` | Each `House`, with colours for its `Units` and `Structures`; and [the vehicles that take the structures' colour](#vehicles-in-the-structures-colour) |
| `MapBackdrop`, `MapMusic` | The campaign map: `Allied`, `Soviet` or `Plain`, and its music |
| `CreditsAfter`, `CreditsMusic` | `true` rolls the credits after the last win; the music they play, such as the game's own `TIBERIAN_DAWN_CREDITS_MUSIC` |

#### Vehicles in the structures' colour
In Tiberian Dawn a house can have one colour for its units and another for its buildings, and the harvester and the MCV
wear the buildings'. List such vehicles inside the look's `TeamColours`, by the type names your DLL gives them:

```xml
<TeamColours>
    <House Name="Bad"><Units>MY_GREY</Units><Structures>MY_RED</Structures></House>
    <UnitsInStructureColour>
        <Entry>HARV</Entry>
        <Entry>MCV</Entry>
    </UnitsInStructureColour>
</TeamColours>
```

The list goes for every house in the campaign's missions, and for vehicles alone. A name that no vehicle has does
nothing, and no line in the log says so.

### The mission
Two lines in the `Instance` put it on Mission Select. **Without the first it is never listed.**

```xml
<ShowOnMissionSelect>true</ShowOnMissionSelect>
<IsUnlockedAtStart>true</IsUnlockedAtStart>
```

Give the second to each campaign's first mission only; a win opens the others. A mission without the first still plays
in its campaign and loads from a save.

**Write both in the mission's own `Instance`.** They can come from the one in `Variant` too, but of the game's bases
only `Mobius_Allied_Campaign_Base` shows its missions, and another loaded mod may bring one of that name that hides
them.

## More than one mission
Add a `CampaignMapSelectMapClass` with the campaign's name. Each stage is what a win leads to, and `MapStageUnlock` in a
mission's type is the stage its win opens, counted from 1. `-1` ends the campaign.

```xml
<CampaignMapSelectMapClass Name="MY_DESERT">
    <SkipMapSelectScreen>true</SkipMapSelectScreen>
    <Stages>
        <CampaignMapSelectStageClass><Maps><Entry>MY_DESERT_1</Entry></Maps></CampaignMapSelectStageClass>
        <CampaignMapSelectStageClass><Maps><Entry>MY_DESERT_2</Entry></Maps></CampaignMapSelectStageClass>
    </Stages>
</CampaignMapSelectMapClass>
```

For a choice, put several missions in a stage after the first, leave out `SkipMapSelectScreen` and name a `GuiLayer`:
the group in the scene `CNC/CNC_MapSelect` with the stage's territories. `RA_ALLIES` uses the game's own. For others you
need a copy of that scene.

## A picker page
A mod with several campaigns can bring a page to choose from: `<Picker Scene="Art/GUI/MY_CAMPAIGNS.BUI"/>`. Start New
Game and Mission Select then open it, with every mod's groups on it, on the group picked last. Open on the game's own
group goes on to what the button leads to without a picker, and on any other to Mission Select with that group's tabs
alone. The scene must have the buttons `Campaigns_Open`,
`Campaigns_Back` and `Campaigns_Row0`, then `Campaigns_Row1` and on. The other widgets it fills are on
[Campaigns_Mod.xml](../contract/campaigns-xml.md#picker). To make the scene, see [Make a scene file](scene-files.md).

## When something doesn't show
Lines that start with `campaigns:` in `occ_client.log` name what was left out and why. **A wrong spelling inside EA's
own elements isn't noticed there:** `OverideMapName` would start one of the game's missions instead of yours. [Check
your mod](check-your-mod.md) names it.

## If the mod must also work in EA's client
EA's client doesn't read this file. Such a mod keeps its missions in copies of EA's files, which come whole from one
mod, and can use `Campaigns_Mod.xml` for its tabs and looks in OCC.

If its missions are also listed in the game's campaigns, so that EA's client shows them, give each `Instance` a
`DefaultCampaignName` with your own campaign that lists it. OCC then keeps it off your tabs of the game's campaigns. The
game's own six tabs list everything their campaigns hold.

## How it was verified
Read from OCC's code and its example at e3eba797, whose tests read the example's own files. Where the picker leads and
`DefaultCampaignName` were read at da54e0bdc. It hasn't been checked for this page that the example mission can be won
and lost. The tab for the player's own missions was read with its tests, and hasn't been tried in a mod. `CreditsMusic`
was read at 6fc7c0f5 with its tests, and hasn't been heard. `UnitsInStructureColour` was read at 81415aa7 with its
tests, and in a Nod mission a red harvester and MCV were seen beside grey buggies. The example's colours are made up.
