---
title: "Why use OCC?"
description: "What OCC does better than EA's client, for players and for mod authors, and what it doesn't do yet."
tags: [OCC, EA's client, players, mod authors, comparison, features]
holds_for: OCC b37ce1ff
status: working
unproven: [final figures for loading times and memory]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Why use OCC?

## When you need this
You own the Command & Conquer Remastered Collection, have just heard of OCC, and wonder what it would do for you.

OpenConquerClient, OCC for short, plays Red Alert Remastered in place of EA's own program. It is free and open source,
uses the art and sound you already have, and is [a mod you tick](installing.md) and can [turn off
again](../playing/turning-occ-off.md).

**OCC isn't out yet.** Neither its Workshop page nor its source is public. This manual is here ahead of it.

## For players
**The game you know:** the same menus, skirmishes and campaigns, in HD or classic graphics. And then:

- **Mods in the order you choose.** The [Mods page](../playing/mods.md) shows which mod wins where two change the same
  thing. A mod that can't run beside another turns orange and says why.
- **Your mods' settings and changelogs** are [on the main menu](../playing/mods.md#a-mods-own-settings), where a mod has
  them. After an update OCC tells you what's new.
- **Missions of your own**, and the Workshop's, [on Mission Select](../playing/own-missions.md). One that can't be
  played says why.
- **Who starts where,** [on the loading screen's map](../playing/skirmish-lobby.md#where-everyone-starts), the computer
  players and random starts too.
- **The 1996 sidebar** with [classic graphics](../playing/classic-graphics.md). You can keep the remastered one instead.
- **A soft shroud,** whose edge [glides ahead of your units](../playing/options.md#smooth-shroud). You can have the old
  edge back.
- **The whole of a wide screen.** On an ultrawide monitor the map [fills the width](../playing/screens.md), with no
  black bars.
- **Your saves are safe.** OCC can load [campaign saves from EA's client](../playing/saves.md#saves-from-eas-client),
  and never changes any of that client's saves. It keeps its own beside them.
- **A mod's crash doesn't close the game.** The match ends, and you are back at the menu.
- **Less waiting and less memory.** In our early figures from a desktop PC, the opening film comes up in 7 seconds
  against 22 in EA's client, a skirmish loads in about 1 second against 5, and a quiet match uses less than half the
  memory. The figures, and how far to trust them, are in [How OCC compares with EA's client, in
  figures](beside-eas-client.md).

## For mod authors
**An existing mod should just work,** apart from what it does by patching EA's client while that runs. [What to
expect](../for-mod-authors/what-to-expect.md) has the few other differences.

**Big mods have room.** OCC is a 64-bit program, and a mod's DLL has [a program and up to 4 GB to
itself](../contract/how-occ-calls-your-dll.md#memory).

Much of what used to need such a patch is built in, set in a data file or by your mod's DLL:

| You want | Set in |
|---|---|
| [Campaigns of your own](../for-mod-authors/campaign-mod.md) on Mission Select, with their own look | Data files |
| [A settings page](../for-mod-authors/settings-page.md) for your mod, whose choices [your DLL is told](../for-mod-authors/data-from-your-dll.md) | A data file |
| [A list of its add-ons](../for-mod-authors/add-ons.md), with a notice in the menu | Data files, and the DLL for one it makes |
| [Your mod's logo](../for-mod-authors/menu-logo-and-icon.md) on the main menu, and its icon in the taskbar | Files with the right names |
| [A changelog](../for-mod-authors/mod-changelog.md) your players can read in the game, and [what's new](../for-mod-authors/mod-news.md) told once after an update | A text file |
| [A faction's crest, name, sidebar and announcer](../for-mod-authors/faction-data.md) | Data files, or the DLL |
| [Factions of your own](../for-mod-authors/own-factions.md) beside the eight countries | The DLL |
| [Factions and colours](../for-mod-authors/lobby-lists.md) the lobby offers, and [tabs](../for-mod-authors/skirmish-maps.md#tabs-and-headings) for its maps | A data file |
| [Mouse pointers of your own](../for-mod-authors/mouse-pointers.md) | The DLL, or a data file for superweapons |
| [Keys and commands of your own](../for-mod-authors/key-commands.md) on the Bindings page | The DLL |
| [Range rings](../for-mod-authors/aiming-and-placing.md) while placing or aiming | The DLL |
| [Buttons beside Repair and Sell](../for-mod-authors/sidebar-buttons.md) | The DLL |
| [Superweapons that fire on one click](../for-mod-authors/keys-and-superweapons.md), and your own deploy key | The DLL |
| [Each AI's own difficulty](../for-mod-authors/ai-difficulty.md) from the lobby | The DLL |

A DLL can also [give what the data files hold](../for-mod-authors/data-from-your-dll.md) itself. The whole list, with
what is still missing, is in [Instead of a patch](../for-mod-authors/instead-of-a-patch.md). Until
OCC's public release the DLL's calls [may still change](../contract/rules.md). OCC can also [check a
mod](../for-mod-authors/check-your-mod.md) for mistakes without starting the game.

## What it doesn't do yet
- **LAN and online play, co-op and chat.** OCC is for skirmishes against the computer and the campaigns.
- **Tiberian Dawn.** It starts in EA's client as before.
- **Controllers, Steam's achievements,** and saves shared between PCs through Steam.

For any of these you can [play in EA's client](installing.md#play-once-in-eas-client) and come back. Every gap we know
of is in [What isn't in OCC yet](../playing/what-doesnt-work.md).

## How it was verified
Gathered from the pages linked here, OCC's code at b37ce1ff and its own list of differences from EA's client. Each
linked page says how it was checked. Who starts where came with 2fe3b176.
