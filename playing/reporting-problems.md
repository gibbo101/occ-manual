---
title: When something goes wrong
description: What to try first, what to send when OCC crashes or misbehaves, where its two logs are, why to copy them before the next start, and what personal details a log can hold.
tags: [OCC, players, crash, log, occ_client.log, occ_handoff.log, report, bug, privacy, troubleshooting]
holds_for: OCC 3c5e01a5f
status: working
unproven: [a crash report from a player]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# When something goes wrong

## When you need this
OCC crashed, didn't start, or did something it shouldn't.

## What to send
1. **What you did, what you expected and what happened.** One or two sentences.
2. **The version and the build**, under Exit Game on the main menu. Two builds can have the
   same version; the build tells them apart.
3. **Your mods**, in their order.
4. **Both logs**, below. **Copy `occ_client.log` before you start OCC again**, as each start writes over it.
5. A picture or a short film, if it is something you see.
6. Whether it happens again, and whether EA's client does the same.

**OCC isn't public on the Workshop yet.** Once it is, its page there is the place to send it.

For a mistake in this manual, or something your mod needs that OCC or the manual lacks, open an issue on [the manual's
own page](https://github.com/gibbo101/occ-manual/issues).

## The logs
| File | Where | What it holds |
|---|---|---|
| `occ_client.log` | Beside `occ_client.exe`, in OCC's own folder | What OCC did, up to its end or a crash: mods, matches, errors |
| `occ_handoff.log` | `Documents\CnCRemastered` | How EA's client handed over to OCC. It keeps growing; the newest start is at its end |

To find OCC's folder, open Steam's folder for the game's library, then
`steamapps\workshop\content\1213210`. Look in the folders there for the one with
`occ_client.exe` in a `Data` folder; the log is beside it. If you put OCC in place yourself, its folder is in
`Documents\CnCRemastered\Mods\Red_Alert`.

On Linux and the Steam Deck the `Documents` folder is inside Steam's own:
`steamapps/compatdata/1213210/pfx/drive_c/users/steamuser/Documents`.

## What a log says about you
OCC writes your home folder, and your Steam account's number in a path, as `~`, and your name as `<player>`. It sends
nothing anywhere: a log goes only where you send it. Two of its lines say what your PC is: its Windows,
processor, memory and graphics card, without the PC's name. **Look through it first.** A name can still show:
- when a path runs through somebody else's home folder, or a company login's;
- when Windows shortens a name, as in `PATSMI~1`;
- when a mod's own game code writes one;
- in the folder name of a Workshop map that EA's client copied, which has its maker's Steam number.

**A save can hold your Steam name**, and one made from an EA save can hold your Steam number. Send a save only if you
are asked for it.

## OCC doesn't start
| What you see | Try |
|---|---|
| EA's client opens, without OCC | Check that OCC is ticked on EA's Mods page, above all after an update, and that Shift isn't held. If it is ticked, OCC couldn't start: the end of `occ_handoff.log` says why. A file that is missing or damaged comes back when you install OCC again |
| A message from EA's client that a mod doesn't fit this version | It names the mod's file. Untick the mod that file is in |
| Nothing opens, or a black window | Hold the left Shift key at the next start to reach EA's client, where you can untick OCC. That start leaves `occ_client.log` as it was: send both logs |
| The game's loading screen stays for up to a minute, before the menu | A mod's game code takes long to load. Closing the window ends OCC. If a message then names the mod, see below |
| OCC opens without your mods | Load them on [Options > Mods](mods.md) |

## A match doesn't start, or ends by itself
OCC runs the game's and the mods' code in a small program of its own, `occ_game.exe`. If that goes wrong, OCC itself
goes on and says what happened:

| What OCC says | What to do |
|---|---|
| "The game stopped working, so the match has ended." | The game's or a mod's code crashed or hung. Load your last save, or play the match without the mod. Send `occ_client.log`: it says where the crash was |
| A mod's name, then "couldn't be loaded, so no match can start. You can turn it off on the Mods page." | Turn the mod off, or get it again |
| "The game couldn't be loaded, so no match can start." | Have Steam check the game's files, then send the log |
| "OCC can't find occ_game.exe, so the match can't start. Please reinstall OCC." | The file is gone from OCC's folder. Unsubscribe from OCC, subscribe again, and tick it again if need be. If it goes again, see whether your antivirus program took it away |
| "occ_game.exe is from another version of OCC, so the match can't start. Please reinstall OCC." | The same: unsubscribe and subscribe again |

## A match doesn't work
| What you see | Try |
|---|---|
| "It may need a mod that is off" | Load the mod that the map or mission belongs to |
| A save is dimmed in the Load screen | Pick it and point at the Load button for the reason. [When a save stops loading](saves.md#when-a-save-stops-loading) |
| A white box where a unit should be | A mod is missing that art. Its log line starts `art: no tileset has` |
| A unit or building you can't see at all | A mod is missing its picture, as when part of its download is. Its log line starts `art: no file can be read for`. Get the mod again |
| A mod seems to do nothing | Look at its row on the Mods page. [Only one mod's game code can play](mods.md#only-one-mods-game-code-can-play) |

## How it was verified
The logs' places and what they leave out were read from OCC's code at 7aa9f927, whose tests cover the names. What it
says of the PC was read at aca9cce0 with its tests. No crash report from a player has been seen.

Why EA's client opens, and what OCC says when a match can't start or ends by itself, were read at 922f2634, and
the words of the messages at 3c5e01a5f. Its tests crash, hang and remove the program that runs the game's code.
With OCC started through Steam and that program ended from outside in a match, the match ended with its message and the
menu came back.
