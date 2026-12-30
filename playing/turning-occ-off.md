---
title: Turning OCC off
description: How to go back to EA's client from inside OCC or without it, what happens to your mods, saves and settings, and how to remove OCC.
tags: [OCC, players, turn off, uninstall, Options, Mods, Shift, EA's client, saves]
holds_for: OCC 922f2634
status: working
unproven: [removing OCC while it is still ticked]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Turning OCC off

## When you need this
You want to play in EA's client again, for now or for good.

## From OCC
1. On OCC's main menu open **Options**, then **Mods**.
2. On OCC's own row, at the top of the loaded list, press **Turn off**.
3. Answer **Turn off** to "Turn OCC off? The game will restart in EA's own client."

OCC closes and EA's game picker opens. From then on the game starts in EA's client.

- **Your mods come along.** The ones loaded in OCC are ticked in EA's client too. Any that were ticked there
  before stay ticked, so look the list over. EA's client orders them its own way.
- If a message says that OCC couldn't be turned off, nothing has changed. Use the way below.
- If the picker doesn't open, start the game from Steam as usual.

## Without OCC
If OCC won't open, or you can't see its menu:
1. Start the game, and hold the **left Shift** key from the moment you pick Red Alert until EA's main menu shows.
2. Open **Options**, then **Mods**, untick OCC and let the game restart.

## To turn it on again
Tick OCC on EA's Mods page, as [when you installed it](../getting-started/installing.md#install).

## What stays
| | |
|---|---|
| Your saves from EA's client | Never changed by OCC |
| Your progress and settings in EA's client | Never changed by OCC, but for the list of ticked mods as you turn OCC off |
| Saves made in OCC | Kept in `Documents\CnCRemastered\occ_saves`. **They open only in OCC** |
| A mod's own settings | One file for each mod, used by both clients |
| Progress and settings in OCC | Kept in the same `CnCRemastered` folder, in files whose names start with `occ_` |

## Removing it
Turn OCC off first, then unsubscribe on its Workshop page. To remove what it kept, delete the files and folders in
`Documents\CnCRemastered` whose names start with `occ_`; your OCC saves are among them.

## How it was verified
Read from OCC's code at ff126229, whose tests cover the list it writes. OCC's test notes have it turned off many times,
each reaching EA's client. Unsubscribing with OCC still ticked hasn't been tried.

Checked against OCC's changes up to 922f2634.
