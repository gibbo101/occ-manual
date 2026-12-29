---
title: Mouse, keys and scrolling
description: "OCC's mouse and keys: selecting and ordering, scrolling, zoom, the radar, the keys from the game's own bindings and how a mod changes them, build keys, repair and sell, beacons and superweapons."
tags: [OCC, controls, keys, mouse, bindings, INPUTTRANSLATORCONFIGURATIONS, CNCModGameCommands, superweapons, zoom, CNCZoomFactors, radar, beacon, bookmarks]
holds_for: OCC 01af5ad1
status: working
unproven: [controllers and Steam Input, the drag distance and scroll speeds against EA's client side by side, a queued move keeping its target, the drag scroll on a key]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Mouse, keys and scrolling

## When you need this
You play a match in OCC, or your mod rebinds keys or adds things to build and you want to know what OCC does with them.

The controls are EA's client's. What OCC adds or does differently is in [Beyond EA's client](#beyond-eas-client).

## The mouse
| Do this | What happens |
|---|---|
| Left click on the map | The game decides: select, move, attack, enter, deploy |
| Drag a box | Selects your units in it; with Shift, adds them. A box starts 50 pixels from the press |
| Right click on the map | Drops the selection, or gives up a placement, an aim or a mode |
| Hold the middle button, or drag the right one | Scrolls toward the pointer, faster the further you drag |
| Pointer at the screen's edge | Scrolls |
| Wheel over the map | Zooms, about the pointer |
| Left click on a cameo | Starts a build, picks up a finished building, or aims a ready superweapon. With Shift, queues five of a unit, if Unit Queueing is on |
| Right click on a cameo | Holds the build; again, takes one from the queue, then cancels |
| Wheel over the sidebar | Scrolls the cameos |
| Press on the radar | Looks there, and follows a drag; gives the order there when you have units selected, or fires what is aimed |
| Wheel over the radar | Looks there and zooms |

The pointer shows what a left click would do, from the DLL's own answer for that cell or object.

Options > Game Settings can put orders on the right button, turn off right-click and edge scrolling, set the scroll
speed, hold the pointer in the window and enlarge it.

## The keys
These are the game's defaults. Options > Bindings changes them.

| Keys | What they do |
|---|---|
| S, G, X | Stop, guard, scatter |
| Alt+F | Formation |
| Q, held | [Queue moves](#queued-moves) |
| `.` and `,` | Next and previous unit |
| 1 to 0; with Ctrl; with Shift | Pick a group; make it; add it to the selection |
| A, Shift+A | Select all on screen; on the map |
| Ctrl, Alt, Shift, held | Force fire, force move, add to the selection |
| Backslash | Deploy |
| Home | Look at the selection |
| H | Look at the construction yard, only with a DLL that [offers it](../for-mod-authors/keys-and-superweapons.md). The stock one doesn't |
| Ctrl+F1 to F4, F1 to F4 | Keep a place on the map; go to it |
| Tab | Go to the last alerts in turn: the newest four, each for ten seconds |
| Arrows, Page Up, Page Down | Scroll, zoom |
| Ctrl+Page Up, Ctrl+Page Down | Scroll the cameos |
| `=` and `-` | [The jukebox's](music.md#the-jukebox) next and last track |
| Shift+R, Shift+S | Repair, sell |
| Shift+X | Place a beacon |
| W, E, R, T | The sidebar's tabs |
| A letter for each cameo of the open tab | Build it. The cameo's tooltip names the key |
| Ctrl+S | Slide the sidebar in or out |
| Space | [Classic graphics](classic-graphics.md) |
| Ctrl+N, Ctrl+L | [Quick save, quick load](saves.md) |
| Escape | [The pause menu](pause-menu.md) |

## Queued moves
Hold Q and click: each move waits for the one before it. You can let go of Q right after the last click.

**A queued move keeps the target.** Told to attack and then sent on with Q held, a vehicle that can fire as it drives
goes on firing while the target is in range. Infantry finish the target first. A plain move makes a unit drop
its target.

## Zoom
The steps are `CNCZoomFactors` in `GameConstants.xml`. A mod's `Data/XML/GameConstants_Mod.xml` adds to the list, or
replaces it when marked `overwrite="true"`. Each turn of the wheel is a step. The step is kept for the next match.
How much map a step shows is in [Screens and windows](screens.md#how-much-map-you-see).

## Repair, sell and the buttons under the radar
Repair and Sell stay on until a right click, a second press of their button, or something else taken up. A left click
then acts on the building under the pointer; Sell also sells a wall. **Map** steps the radar through the whole map, a
close-up round the view, and that close-up with objects alone. A DLL can add buttons of its own:
[Sidebar buttons](../for-mod-authors/sidebar-buttons.md).

## Superweapons
A click on a ready one starts its aim, with its own pointer. A left click on the map fires it and a right click gives it
up. A DLL can take these clicks over, so that a weapon with nothing to aim fires at once.

## Beacons
The stock DLL takes a beacon only in a match with two humans, which OCC can't start yet. A mod's DLL may take one
alone.

## For your mod
- **Bindings:** OCC reads `INPUTTRANSLATORCONFIGURATIONS.XML`, the first mod's copy in `Data/XML` in place of the
  game's. A key you rebind there is rebound in OCC.
- **The drag scroll** is a binding too, `COMMAND_CAMERA_ACCELERATED_SCROLL` in the context `TACTICAL_CAMERA`. Your copy
  can put it on a key: the scroll then starts where the pointer is and ends when the key comes up. If the middle button
  isn't among its keys, it no longer scrolls.
- **Your own commands:** `GAME_COMMAND_CNC_MOD_COMMAND_1` to `_4` reach the DLL with the map point under the pointer,
  while `CNCEnableModHotKeyGameCommands` is true in `GameConstants_Mod.xml`. They have no key until your bindings give
  them one.
- **Commands with names of their own, and other keys for the game's:** [Key
  commands](../for-mod-authors/key-commands.md).
- **A key for a new cameo:** [Build keys](../for-mod-authors/build-keys.md).
- **Select all** goes by what your DLL exports, not by names: it leaves out units with `can_harvest` or `is_deployable`.
- **Deploy** uses your DLL's own request where it [offers one](../for-mod-authors/keys-and-superweapons.md), and OCC's
  way otherwise.

## Beyond EA's client
- **The mouse's side buttons:** forward places a beacon, where the DLL takes one; back goes to the newest beacon, then
  older ones.
- **The sidebar's slide** turns round smoothly when its key is pressed again midway.
- **Scrolling** starts 4 pixels from the screen's edge rather than on the last one, which a window needs.
- **Letting go outside the window** gives no order.

## How it was verified
Read from OCC's code at 01af5ad1, whose tests cover the clicks, boxes, keys and modes. OCC's test notes have them
played. Not compared with EA's client side by side: the drag distance, clicks on the black past the map, and scroll
speeds other than the default. Steam Input is untested.
