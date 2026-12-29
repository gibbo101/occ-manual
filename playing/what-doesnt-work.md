---
title: What isn't in OCC yet
description: What EA's client does and OCC doesn't, what hasn't been tried, and what is planned.
tags: [OCC, players, known gaps, multiplayer, LAN, controller, Steam overlay, achievements, Tiberian Dawn, planned]
holds_for: OCC e3eba797
status: working
unproven: [everything under "Not tried yet"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What isn't in OCC yet

## When you need this
You want to know whether OCC can do what you play the game for, or whether something missing is already known.

## Not there
| What | Instead |
|---|---|
| LAN, online play, co-op and chat | Skirmish and the campaigns only. For the rest, [play in EA's client](../getting-started/installing.md#play-once-in-eas-client) |
| Tiberian Dawn | It starts in EA's client |
| The main menu's LAN Mode and Replay / Observer buttons, the lobby's Quickmatch, Join, Host and User Maps, and the Workshop button on Mission Select's Custom Maps tab | They are grey, with the tooltip "Not in OCC yet" |
| The main menu's Help button | It isn't shown, as EA's page behind it is out of date. A mod can use the button for a page of its own |
| Controllers | OCC has no controller support |
| Steam's achievements | Play in EA's client to earn them |
| Saves and settings on another PC | They stay on the machine they were made on |
| Bonus tracks that a won mission unlocks | The jukebox lists them all from the start |
| A mod's own buttons on the main menu | They can open the mod's settings page or its add-ons. Any other is grey, with the same tooltip |
| The Mods page's Workshop button | Subscribe on Steam, for maps too. A mod's [own add-ons](mods.md#a-mods-own-add-ons) have a Get button |
| Your campaign progress from EA's client | OCC starts its own, and the bonus gallery's with it. [The Ant missions](campaigns.md#the-ant-missions) are found again too. Its Load screen does open [EA's client's saves](saves.md#saves-from-eas-client) |
| What you still need to build, in a tooltip | |
| Map ambience that drops while music plays, and effects that vary a little in pitch | Both play as they are |
| In the 1996 sidebar: the report on a house you spied on, and the sonar pulse's rings on the radar | The remastered sidebar |

## Mods
- A mod that changes EA's client while it runs loses that part. The rest of it should work.
- A mod with shaders of its own is drawn without them.
- Saves made in OCC don't open in EA's client.

## Not tried yet
It may work, or not. A report either way helps: [When something goes wrong](reporting-problems.md).

- Steam Input set to act as a mouse and keyboard.
- Steam's overlay and screenshots.

## Planned
Decided, not started or not finished, and with no dates:
- LAN and online play, in OCC's own way.
- A 64-bit OCC, with a small 32-bit helper that runs today's mods, so that large mods have more memory. It is being
  worked on.
- Tiberian Dawn.
- A shared 64-bit game that mods add to, in place of each bringing a whole copy of its own.

What is being built for mods is marked in [Instead of a patch](../for-mod-authors/instead-of-a-patch.md). Every other
page describes what OCC does now.

## How it was verified
Gathered from OCC's code and its own list of differences at e3eba797.
