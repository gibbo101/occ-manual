---
title: Your own match scene
description: The widget names OCC looks for in a match's scene - the sidebar, its tabs, cameos and power meter, the top bar, the mission timer, the player list and the messages - and what happens when one is missing.
tags: [OCC, mod authors, BUI, match scene, sidebar, RA_TACTICAL_UI, Side_Bar_Group, SidebarTab, cameo, ReadyOverlay, power meter, mission timer, player list, List_Box_Chat]
holds_for: OCC da54e0bdc
status: working
unproven: [a mod's own tab, player list, tooltip and message scenes in a match, a mod's own timer art in a match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Your own match scene

## When you need this
You give a faction [a match scene of its own](faction-data.md#a-factions-look-dataxmlfactions_modxml), or change the
game's, and want to know which names have to stay.

The Field Manual has [the format of `.BUI`
files](https://gibbo101.github.io/remastered-modding-field-manual/front-end/bui-screens) and how to change one. Start
from the game's own scene, `RA_TACTICAL_UI.BUI`: OCC finds each part by its widget's name, takes its place, picture and
font from the scene, and does the rest itself. So you can move, resize and repaint a part, and add images. Renaming one
takes it away.

## What a scene must have
Without one of these OCC passes your scene over for the next: the game's `RA_TACTICAL_UI.BUI`, and last a plain panel of
its own. The `sidebar:` line in `occ_client.log` says what was missing.

| Widget | What it is |
|---|---|
| `Side_Bar_Group` | The panel. All the others here are in it |
| `RadarMap` | The radar's place |
| `BtnRepair_Icon_Button`, `BtnSell_Icon_Button`, `BtnMap_Icon_Button` | The three buttons. [Others like them](sidebar-buttons.md) are your DLL's |
| `Structures_Tab_Button`, `Infantry_Tab_Button`, `Vehicle_Tab_Button`, `Super_Tab_Button` | The four tabs |
| `Structures_Group`, and in it `Column1_0` and `Column1_1` | The cameos' place, and its first two rows |
| `PowerBar` | The power meter's place |

## The panel
- **Images straight in `Side_Bar_Group`** are drawn in the file's order. Those before `RadarMap` lie under the radar.
- **The crest** goes where the scene has its logo, an image whose name starts with `SideBar_FactionLogo_`. Of several,
  the one that ends in the side's name shows, such as `SideBar_FactionLogo_Allies`.
- **A blue twin:** for an Allied look, the image `My_Back_BLUE` shows in place of `My_Back` beside it.
- **`Text_FactionSelected`** takes the faction's name, in a skirmish. It has to come before `RadarMap`.
- **`Credits_Text`** takes the credits.
- **`StructureButtonListBox`** gives a cameo row's height. There are always three columns.
- **`SlideIn` and `SlideOut`** are the panel's animations as it comes and goes.
- **`RadarMap_Border` and `RadarMap_Screen`** show only with the map. `RadarMapAnimate_Quad` and `RadarMapStatic_Quad`
  are where [the radar's pictures](faction-data.md) play.

## A tab
The scene that `Structures_Tab_Button` names serves all four tabs:

| Widget | What OCC does with it |
|---|---|
| `SidebarTab_Button` | Its texture set gives the tab as it is, `Background`, and open, `Toggled_On` |
| `SidebarTab_Disabled_Quad` | The tab with nothing to build |
| `SidebarTabQueueFinished_Quad` | The pulse when something is ready |
| `SidebarTabQueueProgress` | The place of the progress bar |
| `SidebarTabButtonIcon_Quad` | The icon. Its picture's name has to end in `STRUCTURE_ON` |

**The icons are twelve pictures** with one start to their names, taken from that one: `STRUCTURE`, `INFANTRY`,
`VEHICLES` and `SUPERS`, each with `_ON`, `_BRIGHT` and `_OFF`. For `MY_TAB_STRUCTURE_ON` you need `MY_TAB_SUPERS_OFF`
and so on.

## A cameo
The scene that `Column1_0` names is drawn once for each cameo:

| Widget | What OCC does with it |
|---|---|
| `Icon_00` | The place of the cameo's picture |
| `IconFraming_Quad` | The frame round it |
| `Button_Icon` | The `Clock` of its texture set sweeps round the rim while it builds |
| `ReadyOverlay`, `Structure_Ready_Text` | Shown once it is finished |
| `Structure_Hold_Text` | Shown while it is on hold |
| `ObjectTitleText` | The name |
| `ObjectTitleBG`, `ObjectTitleBG_2Line` | The place of the dark band behind a name of one line and of two |
| `Production_Text` | How many are waiting |
| `Unavailable_Quad` | The place of the shade while its factory is busy with something else |
| `FakeLoc_Quad` | The place of the word FAKE. The picture is the game's `BUILDICON_RA_FAKETEXT_`, with the language's code after it |
| `Hotkey_Text` | The key that builds it. The game's scene hides it; it shows in one that doesn't |

**Its tooltip** is a scene of its own, `RA_TOOLTIP_SIDEBAR_OBJECT.BUI`. In a copy of yours keep the group
`Group_VerticalAlignment`, or OCC takes the game's.

## The power meter
The scene that `PowerBar` names. `ProgressBar_Green`, `ProgressBar_Yellow` and `ProgressBar_Red` give the pictures of
its three fills, `PowerBarLevel` isn't drawn, and the tooltip comes up over `Tooltip_Bounds`. A bar with a `Middle`
picture is tiled up the meter piece by piece, as Tiberian Dawn's; one without is stretched, as Red Alert's.

## The top bar
In the group `SidebarButtonGroup`:

| Widget | What it is |
|---|---|
| `Sidebar_Button` | The plate behind the buttons |
| `Menu_Button`, `Player_Button` | The two buttons. The second is there in a skirmish |
| `MissionTimerGroup` | The mission timer's frame and pictures |
| `Mission_Timer_Text` | In that group. The time takes its place, font and tint. It must not be hidden |

A scene without the last two, such as Tiberian Dawn's own, shows no timer. The time is your DLL's `mission_timer`, and
it shows for as long as that is 0 or more.

**Over the map** are `Mission_Accomplished_Text` and `Mission_Failed_Text`, the words at a match's end, and
`Action_Confirmation_Text`, the word that a game was saved. The first two are red unless you give them a tint. White
counts as none, so write 254, 254, 254 for it.

## The player list
The scene that `SuperWeaponTimers` names:

| Widget | What it is |
|---|---|
| `BG_Frame` | The frame |
| `Header_Group`, `PlayerHeader`, `TeamHeader` | The headings, and the group that lays them in a row |
| `ResizingGroup` | The rows' place |
| `Player_Group_0`, `Player_Group_1` and on | One row each, from 0 without a gap |

A row has its own number after each of these names: `PlayerFactionQuad_` for the faction's icon, `PlayerName`,
`TeamNumber_`, `Eliminated_Icon` for the mark of a player who is out, and `Mute_Button_`.

## The messages
They are drawn from another scene, the first of the faction's others in `TopLevelGUIListAlt` that has a `List_Box_Chat`.
Without one it is the game's own for the side. The same name with `_Accessibility` at its end is used in [accessibility
mode](../playing/accessibility.md).

## When something doesn't show
- `faction scene:` in `occ_client.log` names the scene OCC looked for, and `sidebar:` what it used and why.
- [`--check`](check-your-mod.md) says whether the scenes your files name are there, not what is in them.

## How it was verified
Read from OCC's code at da54e0bdc. Its tests lay out scenes with these names, with parts missing, and with the game's
own scenes. At d42c6b6a a match was drawn from the scene that [a DLL named for its faction](faction-data.md).
