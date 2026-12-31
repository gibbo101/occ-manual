---
title: The skirmish lobby
description: "How to set up a skirmish in OCC: adding computer players, factions, colours, teams and starts, the four game modes, what the rules do, and what is kept for the next time."
tags: [OCC, players, skirmish, lobby, AI, difficulty, team, start, game mode, bases off, capture the flag, credits, starting units]
holds_for: OCC 4fc83142
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The skirmish lobby

## When you need this
You set up a match against the computer and want to know what a choice does. Or your mod's DLL gets its options and you
want to know where a value comes from.

## The players
The lobby opens with you and one Medium computer player.

| To | Do this |
|---|---|
| Add a computer player | Add AI, or pick a difficulty in the name list of an open row |
| Change its difficulty, or remove it | Its name list: Easy, Medium, Hard, or kick |
| Pick a faction | The faction's list. Random picks one of those listed as the match starts |
| Pick a colour | Any in the list. If another player has it, the two of you swap colours. Each keeps their start, whose mark takes the new colour |
| Make a team | Give the players the same number, 1 to 8. Random gives a number that nobody else has |
| Pick a start | The Start list in anyone's row: Any, or a number on the map's picture. If another player has it, the two of you swap |
| Pick a start on the map | Click its number. It goes to the first player in the list who has none, you first. Click a taken one, which shows its player's flag, and it is free again |

- **A player's colour** is the same in the lobby, on the loading screen, in the match's list of players and messages,
  and on the score screen: the one on the radar. [Player Colours](options.md#player-colours) in Options > Graphics
  changes all eight, for you alone.
- **The loading screen** shows each player's name, team number and the ring round their flag in their colour. If you
  left your start on Any, it marks on the map where you begin, as soon as the game has picked the place. It never shows
  where a computer player on Any begins.
- **All of a map's starts** are there, also when it has more of them than players.
- **A name too long for its place** shows whole when you point at it.
- **The map sets how many can play.** Picking a smaller one drops the computer players that don't fit. Every new map
  puts all starts back to Any, which is random.
- **What a difficulty does** is up to the mod: [with the game alone,
  nothing](../for-mod-authors/ai-difficulty.md#what-ai-difficulty-does-by-itself).
- **A mod can change** [which factions and colours are there](../for-mod-authors/lobby-lists.md), and [add factions of
  its own](../for-mod-authors/own-factions.md). Yours is remembered by its name: without the mod you have the country
  you had before, and with it again the mod's faction.

## The maps
Official has the game's maps and those that mods add to them, sorted by name, climate, size or players with a click on
the heading. The list opens where the map you played last is. Custom has [your own, the mods' and the
Workshop's](custom-maps.md). A mod can add [tabs](../for-mod-authors/skirmish-maps.md#tabs-and-headings).

## The rules
| Game mode | |
|---|---|
| Destroy structures | A player with no building and no MCV has lost |
| Bases on | The same bases, without that rule |
| Bases off | Everyone starts with units alone. Tech level, credits and ore are grey, and the credits go to the slider's lowest |
| Capture the flag | Each player has a flag to guard |

**No starting units** means at least 2,500 credits with bases on, and two units each with bases off.

Unit queueing is the only choice your DLL never hears of. The rest reach it as EA's client sends them, with the two
changes above already made.

## What is kept
**For the next start of OCC:** the map, your faction, the game mode, and each slider and box you changed.
**Until you close OCC:** the players, colours, teams and starts.

The first time, OCC takes the kept ones from EA's client. Quickmatch, Join, Host and User Maps are grey: [What isn't in
OCC yet](what-doesnt-work.md).

## How it was verified
Read from OCC's code at 4fc83142, whose tests cover the rows, the lists, the starts, the modes and what is kept. The
swap of colours and the loading screen were read at 526b560f, whose tests cover both, and the Start lists, the numbers
on the map and the long names at a801ee31, with their tests.
