---
title: Running OCC by hand
description: Start OCC from a command line to try a mod's DLL - the command, the few settings a mod author uses, going straight into a skirmish, the log, and every other OCC_ setting in one table.
tags: [OCC, command line, settings, log, occ_client.log, occ_settings.ini, OCC_MODS, OCC_MENU, OCC_WINDOW]
holds_for: OCC 922f2634
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Running OCC by hand

## When you need this
You make a mod or work on OCC, and want to start it without Steam and EA's client, or to go straight into one map.

However it is started, OCC shows the opening film and then the main menu. To go straight into a match instead, set
`OCC_MENU=0`.

**Keep `occ_game.exe` beside `occ_client.exe`,** both from the same build. It runs the game's DLL, and without it no
match starts. OCC's own folder has the two.

## At the menu
From a Windows command prompt, in the folder of `occ_client.exe`:

```bat
occ_client.exe "C:\MyMods\MyMod\Data" "C:\Program Files (x86)\Steam\steamapps\common\CnCRemastered" SCM105EA.INI
```

1. **Your mod's `Data` folder**, with a DLL in it or without. Without one the game's own DLL plays. For the game without
   a mod, give the install itself.
2. **The Remastered install.**
3. **A map**, if you like: the lobby's first choice, until it remembers one you picked. Without one it is
   `SCM105EA.INI`.
4. A number of seconds, after a map, if a match is to close OCC then.

`LANGUAGE=DE-DE`, anywhere after the program's name, plays in [another language](languages.md).

On Linux, start it with Wine, giving both folders as Windows sees them, such as `Z:\home\you\MyMod\Data`. [Testing
OCC](../for-agents/testing-occ.md#a-run-with-real-keys) has a whole script.

## Check a mod without playing
`occ_client.exe --check "C:\MyMods\MyMod"` reads the mod, lists what is wrong and ends: [Check your
mod](check-your-mod.md).

## Straight into a skirmish
For quick tests, `OCC_MENU=0` skips the film and the menu and plays the map you name, with bases: you as England, or the
country in `OCC_HOUSE`, against one Soviet computer player. OCC closes when the match ends.

```bat
set OCC_MENU=0
set OCC_HOUSE=1
occ_client.exe "C:\MyMods\MyMod\Data" "C:\Program Files (x86)\Steam\steamapps\common\CnCRemastered" SCM105EA.INI
```

## The settings you will use
Each is an environment variable, read once as OCC starts. For OCC started through Steam they go in
[`occ_settings.txt`](plugging-occ-in.md#settings-occ_settingstxt).

| Setting | Effect |
|---|---|
| `OCC_MENU=0` | Straight into a skirmish. Without it, or with 1, the main menu |
| `OCC_MODS=folder;folder` | More mods beside the DLL's own, each the folder that holds its `Data` and `CCDATA`. OCC puts them all in [load order](how-mods-load.md). The DLL is still the first argument's, or the game's own if that has none, never one from here. A mod here that has another DLL isn't left out, as it would be from the menu's list of mods |
| `OCC_DOCUMENTS=folder` | Keep settings, progress and saves here in place of `Documents\CnCRemastered`. A whole path, such as `C:\Test`; with any other nothing is kept. **Set it for every test, so your own files are left alone** |
| `OCC_WINDOW=WxH` | A window of that size, 640x400 or larger |
| `OCC_MOVIES=0` | No films |
| `OCC_HOUSE=n` | Without the menu, your country: 0 Spain, 1 Greece, 2 USSR, 3 England, 4 Ukraine, 5 Germany, 6 France, 7 Turkey. With it, the faction the lobby opens with. [One of the DLL's own](own-factions.md) goes by its number too |
| `OCC_SHROUD=0` | No shroud, and every object drawn |

## The log
`occ_client.log` is beside `occ_client.exe`. Each start replaces it. Its first line gives OCC's version, which is the
newest release in [its changelog](mod-changelog.md), and the commit it was built from. After that:
- `runs on:`, the version of Windows, or of Wine and the system under it, the processor, and the PC's main memory with
  what is free of it. Once the window is open, `graphics card:` has the card, its own memory and how much OCC may use;
- `mod:`, each mod's folder in the order they count, and whether it is there. With the menu, these lines come once the
  first match has started;
- problems with a mod's files, each with the file's name;
- `contract:`, which contract your DLL was built for, and [what was wrong in its
  answers](../contract/occ-exports.md#in-the-log);
- orders sent to the DLL and events it sent back;
- `games: in a program of their own`, as `occ_game.exe` runs the DLL;
- how long starting took;
- `first view:`, how many pictures a match's first view had to wait for, and how many it was shown without;
- every five seconds of a match, the frame rate and the slowest frame. If that took over 50 ms, a line says what it went
  on: waiting for your DLL's ticks, sound, drawing, or art it had to wait for;
- `the match didn't keep up`, when [ticks took too long](../contract/how-occ-calls-your-dll.md#what-it-costs) for the
  game's speed, and then `where the game's own code spent its time`: [which of your functions](slow-matches.md);
- `memory`, before a match, once a minute, at its end and back at the menu: OCC's own use, that of `the game's own
  program` with your DLL, and what the PC and the graphics card have left;
- `the game's own program:`, once a minute, how many messages went to `occ_game.exe` and what they cost;
- `the match ends, as the game's own program has gone:`, when your DLL [crashed or
  hung](integrating-a-mod.md#if-your-dll-crashes).

The player's home folder shows as `~`, and their name as `<player>`. A few names can still get through:
[What a log says about you](../playing/reporting-problems.md#what-a-log-says-about-you).

## The files it keeps
In `Documents\CnCRemastered`, or `OCC_DOCUMENTS`:

| File | What it holds |
|---|---|
| `occ_settings.ini` | Everything chosen in Options, the keys, the ticked mods and their order, the lobby, the jukebox's playlist, and [which news was seen](mod-news.md#try-it) |
| `occ_campaigns.ini` | Campaign progress, missions beaten, best scores |
| `occ_saves\` | [Saves](../playing/saves.md) |
| `occ_maps\` | Workshop maps, unpacked |

Both `.ini` files are plain text, one `key=value` a line. Close OCC before you edit them. Deleting one starts that part
fresh.

## Every other setting
| Setting | Effect |
|---|---|
| `OCC_GAME_DLL=file` | The game DLL to play. Without it: the folder's `RedAlertReal.dll`, its `RedAlert.dll`, then the install's |
| `OCC_TICKS=1` | Play the mods ticked on OCC's Mods page in place of the ones named here |
| `OCC_LANGUAGE=DE-DE` | The [language](languages.md) to play in. `LANGUAGE=` on the command line comes before it |
| `OCC_PLAYER_NAME=name` | The player's name; `Host` without it |
| `OCC_CLASSIC=1` or `0` | Matches open in classic graphics, or in HD |
| `OCC_ZOOM=n` | Start at the zoom step nearest this many screen pixels a cell, never further out than [a small map](../playing/screens.md#the-maps-edges) allows |
| **Without the menu** | |
| `OCC_AI_HOUSE=n` | The computer's country, by the same numbers |
| `OCC_UNITS=n` | Starting units beside the construction vehicle; none by default |
| `OCC_BASES=0` | No bases. With no units either, you own nothing and lose at once |
| `OCC_AI=0` | The opponent is a second human who never acts. There is then no classic graphics, saving, speed change or test cheats |
| `OCC_AI_TEAM=n` | The opponent's team, 0 to 7. You are on 0. With `OCC_AI=0` and 0 here it is the human teammate that [beacons](../playing/controls.md#beacons) need |
| `OCC_GAME_SPEED=n` | A step of the speed list, 0 the slowest: [Game speed](../playing/game-speed.md) |
| `OCC_MAP=map` | In `occ_settings.txt` alone, where there is no command line: the map to play. A plain file name, in your mod's `CCDATA` or the game's; with any other the usual map plays |
| **Where it looks** | |
| `OCC_STOCK_SAVES=folder` | EA's client's saves; empty for none |
| `OCC_STOCK_PROFILE=file` | The EA profile that OCC takes its first settings from; empty for none |
| **For tests and measuring** | |
| `OCC_DEMO_INPUT=1` | OCC plays a scripted opening, with `OCC_MENU=0`: [Testing OCC](../for-agents/testing-occ.md) |
| `OCC_PAN=1` | The view scrolls over the whole map on its own |
| `OCC_TICK_MS=n` | A game tick every n milliseconds, until the speed is changed in the pause menu. Ticks that come too late are dropped |
| `OCC_SOUND_LOG=1` | Log every sound asked for, those at volume 0 included |
| `OCC_MUSIC_VOLUME=n` | The music slider, 0 to 100, for this run |
| `OCC_LOOK_AT_TICKS=1` | Look at every tick for [where its time goes](slow-matches.md#look-at-every-tick), not only while a match is too slow |
| `OCC_MEMORY_LOG=1` | Log memory use every five seconds of a match |
| `OCC_LOW_MEMORY=n` | Count n MB free in the PC, or less, as low, in place of 1024, to see a match [let go of art](../contract/how-occ-calls-your-dll.md#memory) |
| `OCC_LOW_CARD=n` | The same for what is left of the graphics card's memory, in place of 256 |
| `OCC_START_LIMIT=n` | In `occ_settings.txt`: EA's client waits n seconds for OCC to be up, in place of 90 |
| `OCC_END_PICTURE=1` | Write a match's last frame as `occ_client.tga` when OCC closes with it |
| `OCC_DRAWN_POINTER=0` or `1` | Use the system's mouse pointer, or draw one in the picture |
| `OCC_HOLD_POINTER=0` | Never hold the pointer inside the window |
| `OCC_BROWSER=0` | Buttons that open a web page only log its address: User Agreement, Privacy Policy, and Get on the Mods page |
| `OCC_VOICE=0` | [Accessibility mode](../playing/accessibility.md) writes its lines to the log and speaks none |
| `OCC_THEN_STOCK=0` | Turn off, on the Mods page, closes OCC without opening EA's game picker |
| **For the 32-bit OCC [you can build](building-occ.md#3-the-two-windows-builds)** | |
| `OCC_GAME_HELPER=1` | Run the DLL in `occ_game.exe`, as the 64-bit OCC always does |
| `OCC_HIGH_MEMORY=1` | Without the helper: fill the addresses below 2 GB first, to show that a DLL can live above them |
| `OCC_LOW_ROOM=n` | Count fewer than n MB of free addresses as low, in place of 384 |

## How it was verified
Read from OCC's code at 922f2634. The settings are the ones its programs look up. OCC's test notes have runs with most
of them. The log's `runs on:` and `graphics card:` lines were read at aca9cce0 with their tests.
