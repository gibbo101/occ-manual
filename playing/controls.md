---
title: Mouse, keys and scrolling
description: "OCC's mouse and keys: selecting and ordering, the double click, scrolling, zoom, the radar, the keys from the game's own bindings and how a mod changes them, build keys, repair and sell, beacons and superweapons."
tags: [OCC, controls, keys, mouse, double click, bindings, INPUTTRANSLATORCONFIGURATIONS, CNCModGameCommands, superweapons, zoom, CNCZoomFactors, radar, beacon, bookmarks]
holds_for: OCC e7befa54
status: working
unproven: [controllers and Steam Input, the drag distance and scroll speeds against EA's client side by side, a queued move keeping its target, the drag scroll on a key]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Mouse, keys and scrolling

## When you need this
You play a match in OCC, or your mod rebinds keys or adds things to build and you want to know what OCC does with them.

The controls are EA's client's. What OCC adds or does differently is in
[Beyond EA's client](#beyond-eas-client).

## The mouse
| Do this | What happens |
|---|---|
| Left click on the map | The game decides: select, move, attack, enter, deploy |
| [Double click](#double-click) on one of yours | Selects all of its kind in view |
| Drag a box | Selects your units in it; with Shift, adds them. A box starts 50 pixels from the press. From then on it is drawn until you let go, however small it gets, and the pointer and the names go by what is under them |
| Right click on the map | Drops the selection, or gives up a placement, an aim or a mode |
| Hold the middle button, or drag the right one | Scrolls toward the pointer, faster the further you drag |
| Pointer at the screen's edge | Scrolls |
| Wheel over the map | Zooms, about the pointer |
| Left click on a cameo | Starts a build, picks up a finished building, or aims a ready superweapon. On a held build, goes on with it. With Shift, queues five of a unit, if Unit Queueing is on |
| Right click on a cameo | Holds the build; again, takes one from the queue, then cancels. With Shift, takes up to five from the queue. On a finished building, gives it up. It clicks when it does one of these, and else is silent |
| Wheel over the sidebar | Scrolls the cameos. [A sound](#beyond-eas-client) tells you that there are no more that way |
| Press on the radar | Looks there, and follows a drag; gives the order there when you have units selected, or fires what is aimed |
| Wheel over the radar | Looks there and zooms |

The pointer shows what a left click would do, from the DLL's own answer for that cell or object.

**Pressing a cameo, a tab or a button under the radar and letting go over the map** is a click there. So you can drag a
finished building onto the map, or a ready superweapon onto its target. Up to 98 of one unit can wait in the queue.

Options > Game Settings can put orders on the right button, turn off right-click and edge scrolling, set the scroll
speed, hold the pointer in the window and enlarge it. **With orders on the right button** a left click only selects, and
a right click gives the order instead of dropping the selection. It still gives up a placement, an aim or a mode first.

## Double click
| On | What the second click does |
|---|---|
| Something of yours | Selects everything of its kind in view, and nothing else. With Shift, adds it to the selection |
| Your only unit of its type in view, if the game says that it can deploy | Does what a click on the selected unit does: an MCV deploys, a transport unloads, a minelayer lays its mine, a Chrono Tank asks where to go. A MAD Tank is only selected, as deploying destroys it |
| Your only construction yard in view | Packs it up, if the match lets MCVs redeploy. The MCV drives to the nearest free cell beside it. With no such cell the yard stays. What you paid for a building it was still making comes back in full. A mod's own yard packs up only if [the mod allows for it](../for-mod-authors/keys-and-superweapons.md#the-double-click) |
| A building that makes units, but no construction yard | Makes it the primary one. If it was already selected, it ends as it was |
| Anything else | The same as any click |

The first click selects the unit or the yard, if it wasn't selected. If the second comes before the game's next tick, it
counts as an ordinary click: a unit still deploys, but a yard is only selected, so double-click it again.

A transport or minelayer with nothing left, or a Chrono Tank just after its jump, is only selected. Another unit that
can't deploy where it stands gets the order all the same, so that the game says so.

A quick second click on a cameo, a tab or a button that is let go over the map does nothing there, so what the first
click took up stays in hand.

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
| H | [Look at your construction yard](#the-h-key) |
| Ctrl+F1 to F4, F1 to F4 | Keep a place on the map; go to it |
| Tab | Go to the last alerts in turn: the newest four, each for ten seconds |
| Arrows, Page Up, Page Down | Scroll, zoom |
| Ctrl+Page Up, Ctrl+Page Down | Scroll the cameos |
| `=` and `-` | [The jukebox's](music.md#the-jukebox) next and last track |
| Shift+R, Shift+S | Repair, sell |
| Shift+X | Place a [beacon](#beacons) |
| W, E, R, T | The sidebar's tabs |
| A letter for each cameo of the open tab | Build it. The cameo's tooltip names the key |
| Ctrl+S | Slide the sidebar in or out |
| Space | [Classic graphics](classic-graphics.md) |
| Ctrl+N, Ctrl+L | [Quick save, quick load](saves.md) |
| Escape | [The pause menu](pause-menu.md) |

### The H key
It moves the view to your construction yard, and leaves your selection as it is. With several yards it always goes to
the one highest up on the map, and of those in one row to the one furthest left. Without a yard it goes to a fake one,
and without that to your MCV. With none of the three it does nothing.

A mod [can answer the key itself](../for-mod-authors/keys-and-superweapons.md#the-deploy-and-camera-keys), and then
decides where the view goes.

## Queued moves
Hold Q and click: each move waits for the one before it. You can let go of Q right after the last click.

**A queued move keeps the target.** Told to attack and then sent on with Q held, a vehicle that can fire as it drives
goes on firing while the target is in range. Infantry finish the target first. A plain move makes a unit drop
its target.

## Zoom
The steps are `CNCZoomFactors` in `GameConstants.xml`. A mod's `Data/XML/GameConstants_Mod.xml` adds to the list, or
replaces it when it has an `overwrite` attribute. Each turn of the wheel is a step. The step is kept for the next match.
How much map a step shows is in [Screens and windows](screens.md#how-much-map-you-see).

## Repair, sell and the buttons under the radar
Repair and Sell stay on until a right click, a second press of their button, or something else taken up. A left click
then acts on the building under the pointer; Sell also sells a wall.

**They start at once, whatever waits for your click.** A finished building in hand goes back to the sidebar, and a
superweapon's aim ends, a Chrono Tank's too. Nothing is lost: both stay ready. A mod's button there does the same.

**Map** steps the radar through the whole map, a close-up round the view, and that close-up with objects alone. A DLL
can add buttons of its own: [Sidebar buttons](../for-mod-authors/sidebar-buttons.md).

## Superweapons
A click on a ready one starts its aim, with its own pointer. A left click on the map fires it and a right click gives it
up. A DLL can take these clicks over, so that a weapon with nothing to aim fires at once.

## Beacons
**Beacons work only with another human on your team,** and OCC can't start a match with two people yet. Until then
Shift+X does nothing, and the next click is an ordinary one. A computer player on your team doesn't count. A mod's game
DLL has to take beacons too.

A beacon's mark on the radar is in its owner's colour.

## For your mod
- **Bindings:** OCC reads `INPUTTRANSLATORCONFIGURATIONS.XML`, the first mod's copy in `Data/XML` in place of the
  game's. A key you rebind there is rebound in OCC.
- **The drag scroll** is a binding too, `COMMAND_CAMERA_ACCELERATED_SCROLL` in the context `TACTICAL_CAMERA`. Your copy
  can put it on a key: the scroll then starts where the pointer is and ends when the key comes up. If the middle button
  isn't among its keys, it no longer scrolls.
- **Your own commands:** `GAME_COMMAND_CNC_MOD_COMMAND_1` to `_4` reach the DLL with [the point a click there would
  send](../contract/how-occ-calls-your-dll.md#where-a-click-lands), while `CNCEnableModHotKeyGameCommands` is true in
  `GameConstants_Mod.xml`. They have no key until your bindings give them one.
- **Commands with names of their own, and other keys for the game's:** [Key
  commands](../for-mod-authors/key-commands.md).
- **A key for a new cameo:** [Build keys](../for-mod-authors/build-keys.md).
- **A double click** takes two things to be of one kind when your DLL gives them the same type and asset name. Which of
  your units and yards it deploys goes by [what your DLL says of
  them](../for-mod-authors/keys-and-superweapons.md#the-double-click), and it makes primary what has `is_factory`, but
  for a yard.
- **Select all** goes by what your DLL exports, not by names: it leaves out units with `can_harvest` or `is_deployable`.
- **Deploy** uses your DLL's own request where it [offers one](../for-mod-authors/keys-and-superweapons.md), and OCC's
  way otherwise.

## Beyond EA's client
- **The [double click](#double-click)** deploys every unit that can, and packs up a construction yard. EA's client goes
  by two names, `MCV` and `FACT`, so of the units it deploys only the game's own MCV. An enemy's MCV in view doesn't
  stop yours from deploying.
- **The H key** goes to a real yard before a fake one. EA's client goes to whichever is highest up.
- **The Repair and Sell buttons** turn their mode off too. In EA's client only the key or a right click does.
- **The mouse's side buttons:** forward places a [beacon](#beacons), where Shift+X would; back goes to the newest
  beacon, then older ones.
- **The sidebar's slide** turns round smoothly when its key is pressed again midway.
- **Scrolling** starts 4 pixels from the screen's edge rather than on the last one, which a window needs.
- **Letting go outside the window** gives no order.
- **At either end of the cameos** the wheel and the scroll keys give the 1996 game's refusal, on both sidebars. Where
  all the cameos show at once there is none.
- **A right click that holds a build, cancels one or takes one from the queue** makes the click that a left one does.
- Both sounds [can be changed by a mod](../for-mod-authors/sound.md#the-sounds-of-buttons-and-keys).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the clicks, boxes, keys and modes. OCC's test notes have them
played. Not compared with EA's client side by side: the drag distance, clicks on the black past the map, and scroll
speeds other than the default. Steam Input is untested.

Beacons and the mod commands' point were read at 3fcb3a07. The box's drawing and what the pointer and names show during
it, and the two sounds of the sidebar were read at e7befa54, whose tests cover them. The box was seen in a run through
Steam, and the sounds were in its log, the refusal on the 1996 sidebar only. The double click was read at 22167d0f with
its tests, and was seen in runs with the game's own DLL and with Tiberian Factions'. So were the yard packing up and the
money coming back. The H key, and Repair and Sell with something waiting, were read at 3b69145a with their tests.
