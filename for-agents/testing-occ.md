---
title: Testing OCC without a person at the screen
description: "How an agent or a script runs OCC unattended: unit tests, a silent run on a virtual screen with real keys, the map that shows everything at once, the scripted demo, the log lines that prove a step, screenshots, and the rules that keep a run honest."
tags: [OCC, agents, testing, occ_game.exe, Wine, Xvfb, xdotool, demo, verify_map, OCC_DOCUMENTS, side by side]
holds_for: OCC 922f2634
status: working
unproven: [the script on this page run as written]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Testing OCC without a person at the screen

## When you need this
You are an agent, or a script, checking that OCC or a mod works after a change, with nobody watching.

## Unit tests first
`ctest` in OCC's native build takes no game and no screen: [Building OCC](../for-mod-authors/building-occ.md). Most
rules in this manual have a test. A run in the game is for what they can't cover.

**For a mod, start with** `occ_client.exe --check <mod folder>`: no window, and it ends with 0, 1 or 2. [Check your
mod](../for-mod-authors/check-your-mod.md).

## A silent run of its own
The first three rows leave the player's files and speakers alone, so every run needs them. The rest make a run
repeatable:

| Setting | Why |
|---|---|
| `OCC_DOCUMENTS=<a new folder>` | Settings, saves and progress go there. Without it a run writes over the player's own |
| An `occ_settings.ini` in that folder with the seven `volume.` lines at 0 | Silence. `OCC_SOUND_LOG=1` still logs each sound asked for |
| `OCC_STOCK_PROFILE=` and `OCC_STOCK_SAVES=`, empty | The options don't come from the player's profile |
| `OCC_MOVIES=0` | Films don't move the time of a click |
| `OCC_BROWSER=0` | No click opens a web page in the browser of whoever is at the computer |
| `OCC_WINDOW=1920x1080` | A known size, the virtual screen's own |
| `OCC_MENU=0` | A match at once. **Without it OCC waits at the main menu.** Leave it out to test the menu |

**Use a Wine prefix of its own,** with no Steam and no EA settings in it. It has to be a 64-bit one, as Wine makes it by
itself; one made with `WINEARCH=win32` can't run OCC.

**Test one whole build.** `occ_client.exe` needs the 32-bit `occ_game.exe` of the same build beside it, or no match
starts. A folder from [`stage_mod.sh`](../for-mod-authors/building-occ.md#5-play-your-build) has both. For a start
through EA's client `RedAlertI.dll` has to be of that build too: change all three files together. If one is of another
build, EA's client opens, and a script that only looks for a window takes that for OCC.

## A run with real keys
On Linux, with Wine, Xvfb, `xdotool` and `scrot`, from the folder of `occ_client.exe`:

```bash
#!/bin/bash
DATA='Z:\path\to\the mod\Data' INSTALL='Z:\path\to\CnCRemastered' MAP=SCM105EA.INI
T=/path/to/a-test-folder
export WINEPREFIX=/path/to/a-test-prefix DISPLAY=:3 OCC_DOCUMENTS="Z:$T"
export OCC_MENU=0 OCC_WINDOW=1920x1080 OCC_MOVIES=0 OCC_STOCK_PROFILE= OCC_STOCK_SAVES=
mkdir -p "$T"
for v in master game_music gameplay unit_responses notifications gui ambient; do echo "volume.$v=0"; done > "$T/occ_settings.ini"
Xvfb :3 -screen 0 1920x1080x24 & XVFB=$!
rm -f occ_client.log
timeout 120 wine occ_client.exe "$DATA" "$INSTALL" "$MAP" & OCC=$!
trap 'kill $OCC $XVFB 2>/dev/null' EXIT
READY="match's first frame drawn"
for i in $(seq 60); do grep -q "$READY" occ_client.log 2>/dev/null && break; sleep 1; done
grep -q "$READY" occ_client.log || { echo "OCC didn't start a match"; exit 1; }
W=$(timeout 10 xdotool search --sync --onlyvisible --name '^OCC client$') || exit 1
xdotool windowfocus "$W"
xdotool key --delay 400 ctrl+s
sleep 2
scrot sidebar-out.png
```

- **Hold each key a few tenths of a second.** OCC reads keys once a frame, and a virtual screen draws slowly.
- **Press F1 to F12 by key code**, as `ctrl+67` for Ctrl+F1 on a usual keymap. By name `xdotool` can add Alt.
- **Put a limit on every wait**, as OCC can end before its first frame. A DLL that hangs is given up after 60 seconds at
  a start and 15 in a match, so wait longer than that before you call it OCC's fault.
- **Keep paths in single quotes**, or `Z:\` loses its backslashes.
- To film, use `ffmpeg -f x11grab` at 30 or 60 pictures a second.

## A map with everything on it
`tools/verify_map.py <folder>` writes `VERIFY.INI`: a ready Allied base with damaged buildings, fakes, a medic, a
mechanic, a spy and a boat, and an enemy base. Run OCC with `OCC_MENU=0`, `OCC_MODS=<folder>` and that map. `--jam` adds
an enemy radar jammer. `OCC_AI=0` keeps the enemy still.

## The scripted demo
`OCC_DEMO_INPUT=1`, with `OCC_MENU=0`, plays an opening through the same path as a player's mouse: it deploys, builds,
selects all, sells, repairs, fires a Chronosphere, groups the harvester, picks a primary factory and clicks the radar.
Each step writes a `demo:` line. **The first builds wait without a word** if the sidebar never offers them, so play an
Allied country. The Chronosphere part is written for Tiberian Factions; with another DLL it gives up after a minute and
goes on.

## Lines that prove something
| Line in `occ_client.log` | What it shows |
|---|---|
| The first line | Which commit is running, and that it is the 64-bit program |
| `games: in a program of their own` | `occ_game.exe` worked and has had the DLL loaded |
| `mod:` | Which mods loaded, in order. With the menus it comes once the first match has started |
| `match's first frame drawn at` | A match started, and how long that took |
| `key:` | What OCC took for a key press |
| `contract: OCC has contract 1, the game DLL 1` | The mod's DLL and OCC know each other, and its calls are used |
| `sidebar request 512 for …` | A superweapon's click was sent to a DLL that takes them |
| `slow frame … the longest of …` | What the worst frame of the last five seconds went on, if one took over 50 ms |
| `load: … done` | A save was loaded from the menus, or was one of another match |
| `menu: load done in …`, `key: quick load done in …` | A save of the match being played was loaded |
| `game over: …` | The match ended, and how |
| `the match ends, as the game's own program has gone: …` | The DLL [crashed or hung](../for-mod-authors/integrating-a-mod.md#if-your-dll-crashes). OCC goes on, so a script has to look for this line and not for a program that ended |
| `the game DLL can't be loaded, and no match starts without it: …` | Why it can't |
| `sound: nothing for …`, `art: no tileset has …`, `art: no file can be read for …` | A sound, tile or picture a mod is missing |

To reach a match's end at once, set `OCC_MENU=0`, `OCC_BASES=0` and `OCC_UNITS=0`: you own nothing and lose.

## Test cheats
A build made with `-DOCC_DEV_BUILD=ON` has them. **Ctrl+Shift+T** turns them on: builds finish, superweapons charge, the
shroud goes and 100,000 credits come. They need the stock DLL and one human. A release never has them.

## Calls that change the match
Most of the calls OCC adds [must leave the match as it was](../contract/occ-exports.md#rules-for-all-of-them). A build
with `-DOCC_DEV_BUILD=ON` tests that, with any mod's DLL: now and then it makes one of them twice and compares the match
before and after.

| Line in `occ_client.log` | What it means |
|---|---|
| `contract: 4 of the mod's calls are watched for changes to the match` | The watch is on |
| `contract: OCC_Get_… gave two answers to the same question` | The answer hangs on something that isn't in the question or the match |
| `contract: OCC_Get_… changed the match: …` | The call changed what is named after it |

Each call is named once.

## Side by side with EA's client
`tools/side_by_side/` plays one list of menu clicks on EA's client and on OCC and pairs the pictures. EA's client writes
to the player's own settings and saves: copy those first and put them back.

## Keeping a run honest
- Say which commit and which mod build ran.
- A virtual screen draws in software. It shows that something is drawn, never how fast OCC is.
- Report what the log and pictures show, step by step. A step that gave up is a failure, even if the run reached its
  end.
- Stop only the programs your script started.

## How it was verified
Read from OCC's code and scripts at e3eba797, and what concerns the helper and its lines at 922f2634. OCC's test notes
have runs like these throughout, at 1280x800 to 5120x1440. The script above hasn't been run in this form.
