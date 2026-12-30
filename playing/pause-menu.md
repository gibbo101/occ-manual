---
title: The pause menu
description: What each button of the pause menu does, when it is greyed or hidden, what stops while it is open, which options act on the match being played, and how a mod gives it its own art.
tags: [OCC, pause menu, Escape, Options, Restart, Quit, Save, Load, TacticalPauseMenu, GUIFileNames, UI_GameOptionsConsolidated]
holds_for: OCC 922f2634
status: working
unproven: [the menu with two humans or more, a Restart the DLL refuses, a mod's own pause menu or Options scene]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The pause menu

## When you need this
You want to know what a player can do in the middle of a match with your mod, what your DLL sees of it, or how to give
the menu your own art.

Escape, or the Menu button in the top bar, opens it.

| Button | What it does | Greyed or hidden |
|---|---|---|
| Resume | Goes back to the match, as Escape does | |
| Save | [Saves under a name](saves.md) | Greyed when the DLL can't save, or with two humans or more |
| Load | Opens the Load screen | Greyed with no saves, or when the DLL can't save; hidden with two humans or more |
| Options | Below | |
| Jukebox | [The playlist editor](music.md#the-jukebox) | |
| Restart | Asks, then [starts the match afresh](#restart) | Hidden with two humans or more |
| Quit | Asks, then goes back to the lobby, Mission Select or the main menu | |

In a campaign mission a panel beside the buttons shows its name, in smaller letters if it is long, its number and its
briefing. In [a mission of your own](own-missions.md) it has "Custom Maps" in the number's place.

## Restart
The match is started just as it was the first time, on a freshly loaded DLL, behind the loading screen and with [its
music](music.md#your-own-music), if a mod has any there.

- **A skirmish** has the lobby's game speed and unit queueing again, also after you changed them in the match. Random
  factions and starting places are picked anew. Once you have loaded a save, its factions stay.
- **A mission** keeps the difficulty it was last played at. A campaign's doesn't show its opening films and briefing
  again, but [a mission of your own](own-missions.md#play-it) does.
- **Your zoom and your keys** stay as you left them.

If your DLL refuses to start the match again, the match ends, and OCC says at the menu that [the game stopped
working](reporting-problems.md#a-match-doesnt-start-or-ends-by-itself). Started without the menu, OCC closes with exit
code 3.

## What stops while it is open
- Your DLL isn't advanced, so no game time passes.
- Effects, voices and ambience hold where they are. The music plays on.

## Options in a match
| Setting | Over a match |
|---|---|
| Game speed, unit queueing | Act at once. Turning queueing off empties the build queues. After Restart a skirmish has the lobby's again |
| Volumes | Heard as they move |
| Keys, mouse settings | Taken when the screen closes |
| Music set | Starts the match's music again from the new set |
| [Player Colours](options.md#player-colours) | Acts at the next match, or at Restart |
| Monitor, resolution, window mode | Greyed. Change them from the main menu |
| Credits, User Agreement, Privacy Policy | Hidden |
| Mods | Can be changed, but act at the next start. **Restart Now leaves the match without saving it** |

**Escape** closes Options from any page and drops what you changed on that page, but not keys or mods.

## Your own art
Name a scene under `GUIFileNames` in `Factions_Mod.xml` or `FACTIONS.XML`: `TacticalPauseMenu` for the menu and
`UI_GameOptionsConsolidated` for Options. OCC takes the entry of the player's country, then `Faction5`'s. The menu's
scene holds two whole menus, `ALLIED` and `SOVIET`, and OCC shows the one for the player's side.

## How it was verified
Read from OCC's code at d40584d7, and what follows a refused restart at 922f2634, whose tests cover which buttons show,
the questions and what each page may change. Player Colours was read at 937c3e60, and what Restart does at 05f7dcf7.
OCC's test notes have the menu, every Options page, Save, Restart and Quit used over skirmishes and missions of both
sides. Two humans and a refused Restart are covered by tests alone.
