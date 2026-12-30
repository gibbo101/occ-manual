---
title: Tooltips
description: "The boxes OCC shows where the pointer rests: a cameo's name, key, cost, power, build time and description; an object's name on the map; the buttons and the power meter; and where a mod's own words come from."
tags: [OCC, tooltips, sidebar, cameos, objects, shroud, RABUILDABLES, ObjectNameTextID, ObjectDescriptionTextID, RA_TOOLTIP_SIDEBAR_OBJECT, build time]
holds_for: OCC e7befa54
status: working
unproven: [the boxes' places at window sizes other than 1920x1080 against EA's client's, a mod's own tooltip scene in a match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Tooltips

## When you need this
You want to know what a box says, or your mod adds things to build and you want their names and descriptions to show.

All of them wait the player's **Tooltip Speed** from Options > Game Settings, 0.4 seconds at first, from no
wait to two seconds. With the [1996 sidebar](classic-graphics.md#the-1996-sidebar) the old game's help boxes take their
place, and keep their own timing.

## Over a cameo
The box stands beside the sidebar. It holds:

| Line | From |
|---|---|
| Name and description | The `ObjectNameTextID` and `ObjectDescriptionTextID` of `RA_<asset name>` in `RABUILDABLES.XML`, in the game's text or a mod's |
| The key that builds it, in brackets | The key bindings |
| Cost | The DLL's sidebar entry |
| Power | The same: green when it makes power, white when it uses some, red when it uses more than there is to spare |
| Build time | The same: a second for every 30 ticks begun, whatever the game speed |

It is drawn from the scene `RA_TOOLTIP_SIDEBAR_OBJECT.BUI`, a mod's copy first. OCC lists no missing prerequisites.

## On the map
- **An object's name**, at the pointer. An enemy's infantry, vehicles and buildings are only "Enemy Soldier", "Enemy
  Vehicle" and "Enemy Structure", in red, unless the game always names them. An ally's spy reads "Rifle
  Infantry".
- **UNREVEALED TERRAIN** over ground you haven't seen.
- **A flag, or the spot it stood on**, in capture the flag.
- The box closes as soon as the pointer moves by a pixel, the map scrolls or zooms, or what is under the pointer
  changes.
- They show while you drag a selection box too. The 1996 help boxes don't.

## Over the sidebar's buttons
Repair, Sell, Map, the four tabs, Players and Menu show the text their widget names in the match scene. A button your
DLL adds shows the text ID the DLL gives it. The power meter shows `POWERED:` with the power used and made, from green
to red as more of it is used.

## For your mod
Give each buildable an entry in `Data/XML/OBJECTS/UNITS/RABUILDABLES.XML` and its words in a `.csv`, as for EA's client:
[New text strings](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/new-text-strings). Without a
name, a cameo's box shows the asset name, and an object on the map has no box.

## How it was verified
Read from OCC's code at e3eba797; its tests cover the words, figures, timing and places. OCC's test notes have the boxes
compared with pictures of EA's client at 1920 by 1080. Other window sizes haven't been compared. Those during a
selection box were read at e7befa54, and seen in a run through Steam.
