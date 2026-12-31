---
title: Custom and Workshop maps
description: Where OCC finds .mpr maps (the player's folder, each mod's Data/Maps, the Workshop), which are left out or red and why, maps over 128 cells, and what your DLL is asked.
tags: [OCC, custom maps, Workshop, .mpr, Local_Custom_Maps, Data/Maps, MAPDATA.PGM, occ_maps, CNC_Start_Custom_Instance, NewINIFormat]
holds_for: OCC e3eba797
status: working
unproven: [a custom map whose file has gone or that the DLL refuses, maps from more than one mod in a run, a map near 8 MB]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Custom and Workshop maps

## When you need this
Your mod ships skirmish maps, or you play your own or the Workshop's, and one is missing, red or won't start.

## Where OCC looks
| Place | What it lists |
|---|---|
| `Documents\CnCRemastered\Local_Custom_Maps\Red_Alert` | Every `.mpr`, in folders up to eight deep too |
| `Data/Maps` in each loaded mod | The same, from every mod |
| Steam's Workshop folder in the library that holds the game | Each map you are subscribed to |

They are read each time the menus open. OCC writes to none of these places. To subscribe to more maps, use Steam or EA's
client: the lobby's User Maps button is grey.

## What the list shows
- **Left out:** a map with `SoloMission` set. It is a single-player mission, and is on Mission Select: [Missions of your
  own](own-missions.md).
- **In red, with the reason as its tooltip:** a file that is empty, unreadable or over 8 MB; a path that is too long or
  has letters the game can't open; no playable area; fewer than two starts; or too much in it. The most is 100 aircraft,
  100 ships, 500 each of buildings, infantry, vehicles and terrain objects, 60 teams and 200 triggers.
- **The climate** is the `Theater` of the map's `[Map]` section: the game's own word for `TEMPERATE`, `SNOW`, `DESERT`
  and `WINTER`, in any case. Any other shows just as the file has it, such as `TDTemperate`.

An **official** map that a mod adds to the game's list, but whose file isn't in the `CCDATA` of any loaded mod, is left
out of the lobby. The log counts those.

**Swear words in the names** of maps, authors and folders show as stars, unless you turn off [the profanity
filter](accessibility.md#the-profanity-filter).

## When a map won't start
The lobby comes back as you left it, with "This map couldn't be started. It may need a mod that is off." The reason is
in OCC's log.

## For your mod
- Put your maps in `Data/Maps`, each `.mpr` with its picture, a `.tga` of the same name, beside it.
- **Over 128 cells a side:** give the map `NewINIFormat=4` or more in `[Basic]`, and its waypoints are read as 256 cells
  to a row. Your DLL must be able to play it.
- Your DLL is asked with `CNC_Start_Custom_Instance`: the map's folder, and its file name without `.mpr`. It opens the
  file itself. A Workshop map is first unpacked to `Documents\CnCRemastered\occ_maps`.
- A start's number is its place among the starts the map has, so a map without waypoint 0 still works.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the folders, the reasons a map is red, gaps in the starts, both cell
widths and the Workshop's archive. OCC's test notes have a map in a folder and a Workshop map played with the stock DLL,
a broken map shown in red, and the message over the lobby for a map whose mod was off. The climate's words were read at 5259c2a9 with their test.
