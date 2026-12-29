---
title: "Missions of your own"
description: "Where a single-player mission you made or subscribed to goes, what makes a map a mission, and what happens at Restart, a win, a loss and a load."
tags: [OCC, custom mission, SoloMission, .mpr, Mission Select, Custom Maps tab, Local_Custom_Maps, Workshop, briefing, SkipScore, map maker]
holds_for: OCC d40584d7
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Missions of your own

## When you need this
You made a mission in a map editor, or subscribed to one, and want to play it. Or you make missions for others.

For missions that belong together, with a campaign map and progress, see [Add a
campaign](../for-mod-authors/campaign-mod.md).

## Where to put it
In the places of [custom maps](custom-maps.md#where-occ-looks): `Documents\CnCRemastered\Local_Custom_Maps\Red_Alert`,
with folders of your own if you like, a Workshop item you are subscribed to, or a mod's `Data/Maps`.

The mission is one `.mpr` file, and OCC needs no other beside it. EA's client also wants the `.json` and `.tga` that its
map editor makes.

## What makes it a mission
**`SoloMission=yes` in `[Basic]`.** With it the map is on Mission Select and not in the lobby.

```ini
[Basic]
Name=The Long Bridge
Author=Commander
SoloMission=yes
Player=Greece
Intro=ALLY1
Win=ALLY4

[Briefing]
Text=Take the bridge before dawn.@@Lose no engineer.
```

| Key | |
|---|---|
| `Name`, `Author` | The title in the list, and the line under it once the mission is picked |
| `Player` | The house you play, and so [the look of the match](../for-mod-authors/faction-data.md#in-a-campaign-mission) and [the countries' colours](../for-mod-authors/drawing.md#colours). The row has the Soviet picture for `USSR`, `Ukraine` and names that start with `Bad`, else the Allied one |
| `Intro`, `Brief`, `Action` | Films before the mission, [by their names](campaigns.md#films-and-briefings) |
| `Win`, `Win2` to `Win4`, `Lose` | Films after it |
| `SkipScore` | `yes`: no score screen after a win |
| `Text` in `[Briefing]` | The briefing. `@` starts a new line. Without it, the section's lines numbered from 1 are put together |

That is all it needs to be listed. It needs no starting places, unlike a map for the lobby.

## Play it
Mission Select, the **Custom Maps** tab, a folder if there is one, the mission, Start. A mod's missions are in every
folder's list, after your own. The slider sets the difficulty. It is one for all the tabs, and is kept as soon as you
move it. [What it changes](campaigns.md#starting-a-mission) is the same as in a campaign.

| When | |
|---|---|
| Restart, or Yes after a loss | The films and the briefing before the mission show again. In a campaign they don't |
| A win | The film, the score screen without top scores, then the tab again. Your time and best difficulty are kept under the file's path, so a file you move or rename starts afresh |
| A loss | The film, then the question whether to try again |
| Saves | On the Load screen's Campaign tab. The mission has to be where it was |

## When it is missing or won't start
- **It isn't on the tab:** it has no `SoloMission`, or it is in none of the three places. A folder is listed only with a
  mission in it.
- **Its title is red:** point at it for the reason, which is one of those for [a custom
  map](custom-maps.md#what-the-list-shows), but for the starts.
- **There is no such tab:** a mod that is on has put its own in place of the game's. [How a mod keeps
  yours](../for-mod-authors/campaign-mod.md#keep-the-players-own-missions).

## What differs from EA's client
- `SkipScore` means no score screen. EA's client opens it, with a total of -1.
- A mission that can't be played is red and says why.
- Missions stand in order of their names, yours first, then the Workshop's, then the mods'.
- The tab shows the difficulty slider. EA's client has none there, yet plays the mission at what another tab's was left
  on.
- The page's Workshop button is grey. Subscribe on Steam.
- A save that EA's client made of such a mission doesn't load in OCC.

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the list, its folders and reasons, the briefing and the tab. At
e3eba797 one was played to its win, with its ending film and the score screen, and one was saved, then loaded
from the main menu.
