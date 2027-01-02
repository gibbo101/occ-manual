---
title: Game speed
description: "How fast OCC runs the game: the speed steps in GameConstants.xml, a mod's overrides, the tick each step gives, and where the player changes it."
tags: [OCC, game speed, CNCGameSpeedMods, CNCGameSpeedDefault, CNCGameSpeedTextIDs, ticks, OCC_GAME_SPEED, options]
holds_for: OCC e3eba797
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Game speed

## When you need this
You want a match faster or slower, your mod changes the speed steps, or you time something in the game and need to
know how long a tick is.

## The steps
`CNCGameSpeedMods` in `GameConstants.xml` lists the speed factors, slowest first, and `CNCGameSpeedDefault` names the
one to start at, counted from 0. The game's list has eight, from 0.25 to 3.0, and starts at number 4: 1.5, shown as
Normal.

**A factor of one is a game tick every 45 ms**, cut to whole milliseconds, and no tick is shorter than 17. So Normal
ticks every 30 ms and the fastest step every 17.

A mod changes the steps in `Data/XML/GameConstants_Mod.xml`. A list with an `overwrite` attribute, whatever its value,
replaces the game's; any other adds to it. A factor outside 0.05 to 16 is skipped, and at most 16 steps are kept. A
default past the end becomes the last step; one that is missing, or names a factor that was skipped, the middle one. If
no factor in your list can be used, the game's list counts. The names shown come from `CNCGameSpeedTextIDs`, by place in
the list. A step without a name shows its number.

## Where the player sets it
- **A skirmish:** the lobby's Rules.
- **A campaign:** Options > Game Settings.
- **During a match:** Options from the pause menu. It takes effect at the next tick.
- **A test:** `OCC_GAME_SPEED=n` picks a step by the same count.

OCC runs every tick that is due, catching up after a slow frame, so the game keeps its speed when drawing falls behind.
[When the ticks themselves take too long](../contract/how-occ-calls-your-dll.md#each-tick), the match slows down. [OCC's
log tells a mod's maker](../for-mod-authors/slow-matches.md) where the time went.

## How it was verified
Read from OCC's code at e3eba797 (`src/host/game_speed.cpp`), whose tests read the steps, a mod's overrides and broken
values. OCC's test notes have the same structure's building timed in EA's client at four speeds and in OCC at two, in
the same proportion.
