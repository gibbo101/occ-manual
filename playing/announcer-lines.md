---
title: Announcer lines OCC says itself
description: The announcer lines that the client says rather than the DLL, when OCC says each, and how a mod gives them its own voice.
tags: [OCC, EVA, announcer, speech, SLCTTGT1, BCT1, MISNWON1, MISNLST1, NODEPLY1, REPAIR1, NOPOWR1, SAVE1, LOAD1, SFXMap]
holds_for: OCC e3eba797
status: working
unproven: [repairing and insufficient power heard in a match, the lines heard on speakers beside EA's client]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Announcer lines OCC says itself

## When you need this
You hear a line in OCC that your DLL never sent, or your mod gives these lines a voice of its own.

Most announcer lines are the DLL's, and OCC plays them as they arrive. EA's client says a few itself ([which
ones](https://gibbo101.github.io/remastered-modding-field-manual/sound-and-music/launcher-eva-lines-by-faction)), and so
does OCC:

| Code | Line | When OCC says it |
|---|---|---|
| `MISNWON1`, `MISNLST1` | Mission accomplished, failed | The match's end, even while another line is being said |
| `BCT1` | Battle control terminated | Quit, once confirmed. It is heard over the menu |
| `SLCTTGT1` | Select target | A click on a ready superweapon that starts an aim. Not for one that fires at once, nor for a Chronosphere's second step |
| `NODEPLY1` | Cannot deploy here | A click where the building in hand can't go |
| `REPAIR1` | Repairing | A click that starts a repair, not one that stops it |
| `NOPOWR1` | Insufficient power | A click on a charging superweapon while the power used is at or above the power made. Not when your DLL takes those clicks |
| `SAVE1`, `LOAD1` | Mission saved, loaded | A save or load that worked |
| `MTIMEIN1` | Timer started | A mission's [scheduled line](campaigns.md#lines-at-set-times) `TIMER_STARTED` |
| `TDR_SFX_NEWUPGRADEHD` | New upgrade | With the prompt that names the classic graphics key |

"Unable to comply, building in progress" and "Structure sold" are left to the DLL, which sends its own.

## Your own voice
The last two rows aside, name a sound for each code in `Factions_Mod.xml`, by faction:
[The announcer's own lines](../for-mod-authors/faction-data.md#the-announcers-own-lines). Without one, the usual line
plays, from your mod's loose sample of that name if it has one.

If you replace one of the game's samples in English only, a German or French player still hears the game's own line:
[add the file for each language](../for-mod-authors/languages.md#your-announcer-and-unit-lines).

## When a line isn't heard
The log names a line once: `sound: nothing for <name>` when the sound tables or the samples lack it. `OCC_SOUND_LOG=1`
logs every line asked for.

Lines are said one at a time, the most urgent first. OCC leaves out a line that is being said or waits already, and one
that has waited 15 seconds, and says "Silos needed" at most once in two minutes of play: [whose turn it is to
speak](../for-mod-authors/sound.md#whose-turn-it-is-to-speak).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover each rule and the clicks left silent. OCC's test notes have select
target and battle control terminated recorded, and cannot deploy here found in the log. Which lines wait
and which are left out was read at da54e0bdc.
