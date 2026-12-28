---
title: "What a mod can rely on"
description: "What of OCC a mod can build on today, what may change and what never to rely on, and how to write a mod that survives a change."
tags: [OCC, contract, stable, version, compatibility, rely]
holds_for: OCC d42c6b6a
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What a mod can rely on

## When you need this
You are about to build on something in OCC and want to know whether it will still be there.

**OCC has made no promise yet about what stays the same between versions.** There is no version number to ask for, no
header and no schema. This page says what holds today and how to be ready for a change.

## The contract, page by page
| | |
|---|---|
| [How OCC calls your DLL](how-occ-calls-your-dll.md) | EA's functions: the order, what each match needs, memory |
| [The calls OCC adds](occ-exports.md) | OCC's own functions and requests, exactly |
| [A mod's folder](mod-folder.md) | Where each file goes, and which copy is taken |
| [Data files](data-files.md) | Every file read, and the short formats |
| [Factions_Mod.xml](factions-xml.md), [Campaigns_Mod.xml](campaigns-xml.md), [Pages_Mod.xml](pages-xml.md) | The long formats |

## Safest: what is EA's
EA's functions, structs, data files and folders. EA no longer changes them, and OCC has to follow them for the mods
there are.

## May change: what is OCC's
- the eight exports, the extension bits and the requests from `0x100` up, which **will change before OCC's release**;
- the five files that only OCC reads, and the names of their widgets;
- [`~` before an asset name](../for-mod-authors/more-art.md#see-through-objects), `AmbientSFXEnvironmentName` in a map,
  and `MissionLabel` in a mission type.

## Never rely on
- **OCC's program or files:** its memory, its windows, `occ_settings.ini`, or the words in its log.
- **When a call comes,** beyond what the pages say. Frames differ from one PC to the next.
- **Another mod's files being there,** unless you check with `NeedsMod`.
- **A mistake that OCC happens to forgive.** Keep `occ_client.log` free of lines about your mod.
- **`OCC_…` environment variables.** They are for testing.

## Write for a change
- **Return null, 0 or "not handled" for anything you don't know:** an unknown field in `CNC_Get_Faction_Data`, an
  unknown request.
- **Set every reserved bit and field to 0.**
- **Keep the game working without OCC's calls.** Players in EA's client have none of them, and a changed one then costs
  a feature and not the mod.
- **Say in your mod's description which OCC version you tested with.** The first line of its log has the
  version and the build; give both.

## How it was verified
The lists are those of the pages above, read from OCC's code at d42c6b6a. Its source and design notes have no version
number for these calls and formats.
