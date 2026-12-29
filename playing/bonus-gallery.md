---
title: The bonus gallery
description: What the main menu's bonus gallery holds, how winning missions unlocks its pictures, films and sounds, and how a mod brings a list of its own.
tags: [OCC, players, bonus gallery, unlock, missions, films, pictures, CNCRABONUSCONTENT.XML, mod authors]
holds_for: OCC e3eba797
status: working
unproven: [a mod's own list]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The bonus gallery

## When you need this
You want to see the game's extra pictures and films, or know why one is locked. Or your mod has some of its own.

## In the gallery
It is on the main menu. The number on its button says how many unlocked items you haven't looked at yet.

- **Winning a mission unlocks what belongs to it.** Where an item names several missions, one is enough. Point at a
  locked one to see what to beat. The score screen tells you of a new one.
- **Only wins in OCC count.** Those in EA's client aren't read, so the gallery starts out locked.
- **Sort** by number, by when you unlocked them, or by kind. You can hide the locked ones.
- **A film or a sound waits for you:** the button, a click on its picture and Space play and pause it. Drag its bar
  while it plays to move to another place. A film also has a full screen button.
- **Back** or Escape closes the gallery.

What you have unlocked and looked at is in [`occ_campaigns.ini`](../for-mod-authors/running-occ.md#the-files-it-keeps).

## A list of your mod's own
Ship `Data/XML/CNCRABONUSCONTENT.XML`. The winning mod's file **replaces the game's whole list**, so start from the
game's own copy, in `CONFIG.MEG`, if you want to keep it. Each item is an `Unlock`:

| Element | |
|---|---|
| `ElementNumber` | Its number, and its place in the list. Without one the item is left out |
| `TitleTextID`, `InfoTextID`, `LockedTooltipTextID` | Text IDs: its title, its notes, and what a locked one says |
| `ThumbnailName` | Its small picture |
| `ImageName`, or `VideoClipName`, or `AudioClipWAVName` | What it is: a picture, a film or a sound. The first of the three that is there counts |
| `VideoClipImageName`, `AudioClipImageName` | The picture over a film until it plays, or with a sound |
| `UnlockOnMissionCompletions` | A `mission` for each instance name that unlocks it |
| `AlwaysUnlocked` | `true` for one that is never locked |

A film is looked for in `BONUS\CD1` to `BONUS\CD9` under `Data/ART/MOVIES` first, then by the name as it stands.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the list, what unlocks an item, the sorting and the controls. No
mod's list has been tried.
