---
title: What OCC is and how it starts
description: OCC is an open-source client for C&C Remastered that runs a match, the menus and the campaigns in its own window in place of EA's client; what works, what it needs, and how it starts from Steam.
tags: [OCC, EA's client, ClientG, hand-off, Steam, licence]
holds_for: OCC e3eba797
status: working
unproven: [Steam's overlay]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What OCC is and how it starts

## When you need this
You have heard of OCC and want to know what it does before you install it, make a mod for it, or build it.

## What it is
OpenConquerClient, OCC for short, is a client for the Command & Conquer Remastered Collection. The game comes in two
parts: a **game DLL**, which holds the rules of the match, and a **client**, which draws it, plays its sounds,
takes your clicks and shows the menus. EA published the source of the game DLL, and mods change it. EA's client,
`ClientG.exe`, is closed. OCC is an open one in its place, written in C++ under the GPL v3. It holds none of ClientG's
code.

This manual says **EA's client** for ClientG. The [Field
Manual](https://gibbo101.github.io/remastered-modding-field-manual/), which is about modding ClientG, calls it the
launcher or the stock launcher.

OCC holds none of EA's art, sound, music or films. It reads them from your own copy of the game, so you need to own it.

## What works
- **Red Alert's skirmishes against the computer**, with the game's maps, custom maps and Workshop maps.
- **Red Alert's campaigns**, with their films, campaign map and progress, and [missions of your
  own](../playing/own-missions.md).
- **The menus**: the lobby, Mission Select, Load and Save, Options, the jukebox and the bonus gallery.
- **HD and classic graphics**, switched during a match as in EA's client.
- **Mods** made for EA's client: [what a mod can expect](../for-mod-authors/what-to-expect.md).

**There is no LAN or online play yet.** All that is missing is in one place: [What isn't in OCC
yet](../playing/what-doesnt-work.md).

## What it needs
- The Remastered Collection, installed from Steam.
- Windows, or Linux with Proton. OCC is a 32-bit Windows program, as the game DLLs are, and Proton runs it on Linux and
  on the Steam Deck.
- Direct3D 11, on a graphics card of feature level 10.0 or better.

## How it starts for a player
OCC is a mod of its own, ticked in EA's client like any other.

1. You start the game from Steam and pick Red Alert. EA's client starts.
2. While its splash picture is up, EA's client loads OCC's small DLL, `RedAlertI.dll`, as it loads any mod's.
3. That DLL waits until EA's client has loaded its list of ticked mods, starts `occ_client.exe` with that list, and
   closes EA's client.
4. OCC shows the game's opening film and then its main menu, as EA's client does. Steam counts the game as running until
   OCC closes.

OCC changes none of EA's files. [Turning OCC off](../playing/turning-occ-off.md) changes one setting of EA's client, its
list of ticked mods. How the hand-over works inside is in
[How OCC and your mod fit together](../for-mod-authors/plugging-occ-in.md).

## How it was verified
Read from OCC's code at 7aa9f927. OCC's test notes have the hand-over through Steam with EA's client 1.153: EA's client
and its game picker closed, the film and the menu came, matches and missions were played, and Steam showed the game as
played until OCC closed. Unproven: Steam's overlay.

Checked against OCC's changes up to e3eba797.
