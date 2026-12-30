---
title: "A mod's folder"
description: "Every place in a mod's folder that OCC looks in, what it takes from there, and in which order it searches."
tags: [OCC, contract, mod folder, ccmod.json, CCDATA, Data, search order]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# A mod's folder

## When you need this
You want to know where a file goes, or why OCC didn't find it.

## `ccmod.json`
A mod is a folder with this file in it. OCC finds mods in `Documents\CnCRemastered\Mods\Red_Alert` and one folder deep
in each Workshop item.

| Field | Type | What OCC does |
|---|---|---|
| `name` | text | Shows it. Mods with equal `load_order` go by it |
| `description`, `author` | text | Shows them |
| `load_order` | whole number, not in quotes | The lowest wins, until the player [moves a mod](../for-mod-authors/how-mods-load.md#the-order). Missing or in quotes counts as 0, a negative one as very high |
| `version_high`, `version_low` | whole number | Shows them, and compares them for `NeedsMod` |
| `game_type` | text | The mod is listed only if it has `RA` or `RedAlert` in it, in any case |

A slip in the writing, such as a missing comma, can lose the fields after it. If `game_type` is one of them, the mod
isn't listed, and OCC doesn't say why.

Save it as UTF-8. Of two copies with the same name and version, the one in the player's folder counts, before the
Workshop's.

## The places
| Place | What goes there |
|---|---|
| `changelog.txt`, `changelog_de-de.txt` | [The mod's changelog](../for-mod-authors/mod-changelog.md), beside `ccmod.json` |
| `CCDATA/` | Rules, maps and `.MIX` files for the game DLL, straight inside |
| `Data/RedAlert.dll` | The game DLL. A `Data/RedAlertReal.dll` is taken before it |
| `Data/*.csv`, at any depth | [Texts](../for-mod-authors/faction-data.md#text-any-csv-under-data), saved as **UTF-16 LE**, each ID with `TEXT_` in it |
| `Data/XML/` | Data files: [the list](data-files.md) |
| `Data/XML/TILESETS/`, `AUDIO/`, `OBJECTS/`, `TILEPATCHES/` | Tilesets, sound events, objects, repainted ground |
| `Data/OCC_Icon.ico` | [The window's icon](../for-mod-authors/menu-logo-and-icon.md#the-windows-icon) while the mod is loaded |
| `Data/ART/TEXTURES/SRGB/` | [Textures](#textures). `OCC_MENU_CREST` there is [the mod's logo on the menu](../for-mod-authors/menu-logo-and-icon.md) |
| `Data/ART/GUI/` | Scenes (`.BUI`), `GUITEXTURESETS.XML`, `FONTLIBRARY.BFD`, `TEXTURELIBRARY.GTL` |
| `Data/ART/FONTS/` | Fonts, `.ttf` or `.otf`, straight inside |
| `Data/ART/MOVIES/` | Films |
| `Data/AUDIO/`, `Data/AUDIO/MUSIC/` | Samples, music |
| `Data/Maps/` | Custom maps, `.mpr` with a `.tga`, in folders of their own if you like |
| `Data/*.MEG` | Packed textures and ground patches, straight inside |
| `Data/CONFIG.MEG` | Replaces the game's whole. Avoid it |

File and folder names match in any case.

## Textures
- **Loose:** a `.tga` or a `.dds`.
- **In a `.ZIP`:** the frames of a folder, packed in a file with the folder's name beside where it would be:
  `UNITS/MYTANK.ZIP` for `UNITS/MYTANK/`. In it are `.TGA` files, each with a `.META` of the same name if it was
  cropped, and no `.DDS`. A loose file of the same mod comes first.
- **In a `.MEG`:** [More art](../for-mod-authors/more-art.md#pack-your-art).
- **A tile's picture that isn't in its tileset's folder** is looked for by its file name alone, loose, straight in
  `SRGB`.
- **The UI atlas,** `MT_COMMANDBAR_COMMON`: a `.MTD` that lists its regions, with a `.TGA` or `.DDS`. A region's name
  can stand wherever a page here says "UI atlas region". OCC reads no other atlas.


## The order
For a file that comes from one mod:
1. The winning mod's loose file, then the next mod's, and so on.
2. For textures and ground patches, each mod's own `.MEG` files right after its loose ones.
3. The game's: `CONFIG.MEG` for data files, texts and scenes, the other archives for art and sound.

**A mod whose own `RedAlert.dll` isn't the one playing gives nothing at all,** no art or data either.

Which files merge instead is on [How mods load and merge](../for-mod-authors/how-mods-load.md).

## What to avoid
- **Too large a file.** One over 512 MB is passed over for the next mod's copy, or the game's. Films, and a `.MEG` as a
  whole, may be larger. The limit is 1 MB for `ccmod.json` and a changelog, 16 MiB for a `.csv` and 256 MB for a file in
  a `.ZIP`.
- **The name of one of the game's archives** for a `.MEG` of yours: OCC doesn't open it.
- **A name that another mod may have**, for scenes, textures and text IDs. Start yours with something of your own.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the search order, the reading of `ccmod.json` and the copies.
The window's icon, the logo and the changelog were read at b37ce1ff.
