---
title: "What a mod can rely on"
description: "What of OCC a mod can build on today, what may change and what never to rely on, and how to write a mod that survives a change."
tags: [OCC, contract, stable, version, compatibility, rely]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What a mod can rely on

## When you need this
You are about to build on something in OCC and want to know whether it will still be there.

**The calls between OCC and your DLL have a number, the contract,** which is 1 today. OCC tells your DLL its own number,
and your DLL returns the one it was built for: [`OCC_Contract`](occ-exports.md#occ_contract). A data file can name the
number it was written for as well: [`Version`](data-files.md#version-and-game).

**Until OCC's public release, calls, fields and the entries of OCC's own files may still change,** so OCC makes no
promise yet. This page says what holds today and how to be ready for a change.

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

## May still change: what is OCC's

- [the calls in the header `occ_mod.h`](occ-exports.md), their structs, bits and numbers;
- [the six files that only OCC reads](data-files.md#the-files-only-occ-reads), and the lines of
  [`changelog.txt`](../for-mod-authors/mod-changelog.md);
- the names of the widgets that OCC looks for in your scenes;
- [`~` before an asset name](../for-mod-authors/more-art.md#see-through-objects), `AmbientSFXEnvironmentName` in a map,
  and `MissionLabel` in a mission type.

## Never rely on
- **OCC's programs or files:** their names, their memory, their windows, `occ_settings.ini`, or the words in the log.
- **When a call comes,** beyond what the pages say. Frames differ from one PC to the next.
- **Another mod's files being there,** unless you check with `NeedsMod`.
- **A mistake that OCC happens to forgive.** Keep `occ_client.log` free of lines about your mod.
- **`OCC_…` environment variables.** They are for testing.

## Write for a change
- **Return 0 for anything you don't know:** an unknown field in `OCC_Get_Faction_Data`, an unknown command.
- **Build with the newest header.** The calls' names have changed once already: [The old
  names](occ-exports.md#the-old-names).
- **Leave every `spare` field and unknown bit 0,** and go by a struct's `size`.
- **[Check your mod](../for-mod-authors/check-your-mod.md)** with each new version of OCC.
- **Keep the game working without OCC's calls.** Players in EA's client have none of them, and a changed one then costs
  a feature and not the mod.
- **Say in your mod's description which OCC version you tested with.** The first line of its log has the
  version and the build; give both.

## How it was verified
The lists are those of the pages above, read from OCC's code, its header and its design notes at 922f2634.
