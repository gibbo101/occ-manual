---
title: Classic graphics
description: Space swaps the map for the game's own 1990s picture, with the 1996 sidebar beside it; when it can't, what a match opens in, the option that keeps the remastered sidebar, and what a mod can change.
tags: [OCC, classic graphics, legacy, 1996 sidebar, Space, CNCDisableLegacyGraphicsOption, DefaultToLegacyGraphics, CNC_Get_Visible_Page]
holds_for: OCC e7befa54
status: working
unproven: [a side by side comparison with EA's client]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Classic graphics

## When you need this
You want the old look, a match opened in it and you want out, or your mod's DLL has its own answer to it.

## The switch
**Space** swaps the map between HD and the picture that the game DLL itself draws, and back. The key can be rebound in
Options > Bindings. It does nothing, silently, when there is no such picture:
- with two humans or more in the match;
- when the DLL gives none, as some mods' don't;
- when a mod sets `CNCDisableLegacyGraphicsOption` in its `GameConstants_Mod.xml`.

## The 1996 sidebar
With the picture comes the sidebar of the 1996 game, drawn from the files in your own install. EA's client keeps its
remastered sidebar in classic; this is OCC's own addition.

- **To keep the remastered sidebar**, tick **Keep Remastered Sidebar in Classic** in Options > Graphics.
- Clicks, holding, cancelling, queueing, placing and aiming work as on the remastered one.
- Structures are in the left column and everything else in the right. Each column scrolls by its own arrows or the
  wheel, and gives the old refusal sound at its end.
- **Options**, at the top left, opens the pause menu.
- **Map** goes from the close-up to the whole map and then, in a skirmish, to the list of players.
- The help boxes are the old game's too, and in English whatever language you play in.
- A mod whose DLL adds buttons beside Repair and Sell keeps the remastered sidebar, as the old one has no place for
  them. So does an install whose old files are missing; the log says which.

## The players' colours
The old picture has the 1996 game's colours. To have the same with the HD map, pick **Classic** under [Player
Colours](options.md#player-colours) in Options > Graphics. Then everyone keeps their colour when you press Space.

**After you load a save** the second and the sixth colour of the lobby are the other way round in the old picture, until
you restart the match. The game itself swaps the two only as it starts a skirmish.

## What a match opens in
| Match | Until you first use the switch | After |
|---|---|---|
| A skirmish | Classic | As you left it |
| The first mission of each of the game's campaigns | Classic | As you left it |
| Any other mission | HD | As you left it |
| Two humans or more | HD | HD |

A player who already chose in EA's client starts with that choice. Until the switch is first used, a match that opened
in classic shows a prompt naming the key after 10 seconds, for a minute at most.

A mod's mission opens in classic for a new player when its instance has `DefaultToLegacyGraphics`.

## When the match is decided
- **A skirmish's map goes black** in classic while the result shows. A mission keeps its last picture. Space still
  switches between that and HD.
- **The 1996 sidebar stands still** and takes no clicks, and the view doesn't scroll while it shows. The remastered one
  goes grey, and only its Player button works, which a mission doesn't have.

## How it was verified
Read from OCC's code at ff126229, whose tests cover the switch, the sidebar's rules and what a match opens in. OCC's
test notes have it played with the stock DLL. It hasn't been compared with EA's client side by side.
The refusal with the wheel was read at e7befa54, and found in the log of a run through Steam.

Checked against OCC's changes up to e3eba797. The players' colours were read at 937c3e60.
