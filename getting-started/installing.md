---
title: Installing OCC
description: Get OCC from the Steam Workshop, tick it in EA's Mods list, check that it is running, what Steam's updates do, what to do if one breaks something, and starting EA's client once.
tags: [OCC, players, install, Workshop, Options, Mods, requirements, Steam Deck, update]
holds_for: OCC 3c5e01a5f
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Installing OCC

## When you need this
You want to play Red Alert Remastered in OCC.

OCC takes the place of the program that EA's game draws its menus and matches with. You keep your copy of the game, your
mods and your saves. [What OCC is and how it starts](what-occ-is.md) says more.

## What you need
| You need | Notes |
|---|---|
| Command & Conquer Remastered Collection on Steam | OCC holds none of the game's art, sound or film. It reads them from your copy |
| A 64-bit Windows 10 or later, or Linux or a Steam Deck with Proton | [Linux and the Steam Deck](../playing/linux-and-steam-deck.md) |
| A graphics card with DirectX 10 or later | |
| A screen of at least 1280 x 768 | |

OCC plays **Red Alert** alone. Tiberian Dawn starts in EA's client as before.

## Install
**OCC isn't public on the Workshop yet.** These are the steps for when it is.

**Have OCC as a folder?** Put the folder that holds `ccmod.json` in `Documents\CnCRemastered\Mods\Red_Alert` ([where
that is on Linux](../playing/reporting-problems.md#the-logs)) and go on from step 2.

1. On the Steam Workshop, open OCC's page and press Subscribe. Wait for Steam to finish downloading.
2. Start the game and pick **Red Alert**.
3. In EA's main menu open **Options**, then **Mods**.
4. Tick **OCC**. Leave the other mods you play with ticked.
5. Let the game restart, and pick Red Alert again.

EA's start picture shows for a few seconds. Then come the opening film, which Escape skips, and OCC's
main menu. **The version on the main menu starts with "OCC"**: that is how you know which client you are in. Under
Westwood's logo there is a plate with "Powered by" and OCC's own, unless a mod has a menu or a logo of its own.

The first time, OCC loads the mods that were ticked in EA's client. After that you choose them in OCC, on
[Options > Mods](../playing/mods.md).

**If EA's client opens instead**, see [When something goes wrong](../playing/reporting-problems.md#occ-doesnt-start).

You can also [build OCC from its source](../for-mod-authors/building-occ.md), to change it or to have a copy of your
own.

## Updates
Steam updates OCC as it does any Workshop item, while the game is closed. **OCC stays ticked,** as its
version on EA's Mods page is the same from release to release. The one that tells releases apart is on OCC's own main
menu, and What's New there says what has changed.

If EA's client opens after an update, look on its Mods page whether OCC is still ticked.

**If an update breaks something**, Steam can't give you the version before, as it keeps only the newest. Until it is
put right:
- hold the **left Shift** key to play in EA's client, below, or [turn OCC off](../playing/turning-occ-off.md);
- [tell us what broke](../playing/reporting-problems.md);
- or [build an earlier version](../for-mod-authors/building-occ.md#beside-the-workshops-copy), if you have its source.

## Play once in EA's client
Hold the **left Shift** key from the moment you pick Red Alert until the main menu shows. EA's client opens. OCC stays
installed and ticked, and the next start opens it again.

To stay in EA's client, untick OCC there, under **Options > Mods**.

## How it was verified
The hand-over, the first start's mods, the Shift key and what the needs are were read from OCC's code at ff126229. OCC's
test notes have it installed as a Workshop item, started through EA's client, and updated by Steam.

Checked against OCC's changes up to 3c5e01a5f. The plate on the main menu was seen in a run of
cb792d2f.
