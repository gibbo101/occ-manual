---
title: What your mod can expect in OCC
description: What a mod made for EA's client can count on unchanged in OCC, what is lost, what differs, and a short check to run on your mod.
tags: [OCC, mod authors, compatibility, Iron Curtain, ClientG patch, shaders, GetAsyncKeyState, DLL mods, data mods, checklist]
holds_for: OCC 922f2634
status: working
unproven: [most published mods, DLLs that call Windows for windows or sound of their own]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What your mod can expect in OCC

## When you need this
You have a mod for Red Alert Remastered, and want to know whether it works in OCC and what to check.

**The rule: a mod made for EA's client keeps working unchanged, unless it patches that client while it runs.** Where one
doesn't, and it isn't in the lists below, please report it.

## Works unchanged
| Your mod has | In OCC |
|---|---|
| A `RedAlert.dll` made from EA's source | Loaded and driven through EA's own interface: [How OCC drives your DLL](../contract/how-occ-calls-your-dll.md) |
| Rules and maps in `CCDATA` | Passed to the DLL, as EA's client does |
| Textures, tilesets, sounds, music, films | Read from the same places |
| Art at a scale of its own | Drawn [at the size your DLL gives](drawing.md#how-big) |
| Files of its own in `SFXEventFiles.xml` and `GameObjectFiles.xml` | Read, from [every mod's lists](../contract/data-files.md#lists-of-more-files) |
| The Iron Curtain in a colour of its own, [by drawing an object twice](https://gibbo101.github.io/remastered-modding-field-manual/art/iron-curtain-colours) | The colour shows as in EA's client, in HD. By OCC's code infantry has it in every pose, where EA's client leaves those from shape 128 up red |
| Pip shapes of its own | Drawn, [up to number 255](../playing/marks-on-objects.md) |
| `ModText.csv` | Read in [the player's language](languages.md), and merged with other mods' |
| Screens (`.BUI`), pointers, `GameConstants_Mod.xml` | Read |
| A `load_order` in `ccmod.json` | Followed, until the player sets an order: [How mods load and merge](how-mods-load.md) |

## Lost
| Your mod | Why | Instead |
|---|---|---|
| Patches EA's client in memory, or looks for its window | That program isn't running, and OCC's own is out of the DLL's reach | [Instead of a patch](instead-of-a-patch.md) |
| Ships shaders in `Data/ART/SHADERSHDR` | OCC has its own | |

A patch should check where it runs: [A mod that patches EA's
client](integrating-a-mod.md#a-mod-that-patches-eas-client).

## Different on purpose
- **Only one mod's game code plays.** A second mod with a DLL is left out whole, art and all.
- **The DLL is loaded afresh for each match**, restart and [load of a
  save](../contract/how-occ-calls-your-dll.md#loading-a-save), the first match too.
- **The DLL runs in a small program of its own,** `occ_game.exe`, apart from [the window and what is drawn in
  it](../contract/how-occ-calls-your-dll.md#where-your-dll-runs). If it crashes, the match ends and OCC goes on.
- **A mission takes its own map and house**, so it needs no stock mission to stand in for it.

## Check your mod
[Test it](integrating-a-mod.md#test-it) has the list.

## How it was verified
Read from OCC's code at e3eba797, and the program the DLL runs in at 922f2634. Which mods were played is in [Integrating
a mod](integrating-a-mod.md#how-it-was-verified). Others were compared with OCC's code by their files alone.

The Iron Curtain's colours were seen at 3b69145a beside pictures of EA's client, with the Field Manual's own test mod:
red, blue and green tanks with turrets, a purple construction yard and gold infantry, standing and selected. They
haven't been seen on a tank that drives or turns its turret, nor in OCC's 64-bit client.
