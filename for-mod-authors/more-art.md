---
title: More art
description: Add tileset files of your own or Tiberian Dawn's in Tilesets_Mod.xml, name terrain for new theatres, pack art in your own MEG, draw an object see-through with a ~, and read what OCC says of missing art.
tags: [OCC, mod authors, art, Tilesets_Mod.xml, Prefix, CNCRATheaterTilesets, theatre, MEG, archive, see-through, missing art, TILEPATCHES]
holds_for: OCC e3eba797
status: working
unproven: [the parts on this page run as written, a mod's own MEG in a published mod]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# More art

## When you need this
Your DLL draws things that Red Alert's tilesets don't have, or your mod's art has grown into tens of thousands of files.

How OCC finds art, and [how big it draws it](drawing.md#how-big), is on [How the map is drawn](drawing.md).

## Tileset files of your own
`Data/XML/Tilesets_Mod.xml` names more tileset files. EA's client has no such list; there, new tiles go in your copies
of Red Alert's own tilesets.

```xml
<TilesetFiles>
    <File Prefix="TD">Tilesets\TD_Units.xml</File>
    <File>Tilesets\My_Units.xml</File>
</TilesetFiles>
```

- **The path** is from `Data/XML`: your own file, or one of the game's. Tiberian Dawn's are all there, art too.
- **`Prefix`** goes before each name, so your DLL's `TDMTNK` draws Tiberian Dawn's `MTNK`.
- **They come last.** A tile that Red Alert's own tilesets have, or your copies of them, wins.
- At most 64 files are read, from all mods together.

- **Art of 256 pixels or more** is drawn cut down unless [the same file names it](drawing.md#how-big) in a `FullSize`.
- **A picture that isn't in its tileset's folder** is looked for by its file name alone, straight in
  `Data/ART/TEXTURES/SRGB`, as in EA's client. It has to be a loose file.

A whole mod that uses this is on [Your factions, text and art in data](faction-data.md#an-example-to-copy).

## Theatres
Your DLL names a map's theatre by number. `CNCRATheaterTilesets` in your `GameConstants_Mod.xml` gives each number its
terrain tileset, from 0: add to the end of the list, or replace it with an `overwrite` attribute. If you replace it,
name `RA_Terrain_Snow` and `RA_Terrain_Interior` again. The game has `TD_Terrain_Desert`, `TD_Terrain_Temperate` and
`TD_Terrain_Winter` ready to name.

## Pack your art
Put textures in a MEG archive straight in your `Data`, with their full paths inside, such as
`DATA\ART\TEXTURES\SRGB\RED_ALERT\UNITS\…`. OCC opens every one there; you declare nothing.

- Only textures and ground patches are looked for in it. Sounds, films, screens and XML stay loose.
- A loose file of yours wins over your archive. Between mods the usual [order](how-mods-load.md) counts.
- Don't give it the name of one of the game's archives.
- **EA's client doesn't open it by itself**, so a mod for both needs the files loose, or a DLL that adds the archive
  there.

## See-through objects
Put `~` before the asset name of a draw and OCC draws it at about half strength. It is meant for
[cloaked objects](../playing/stealth.md#see-through-as-in-tiberian-sun). EA's client doesn't know the mark.

## Repainted ground
Some of the game's maps have cells painted by hand, listed by the map's file name. If your map has the same name as one
of the game's, it gets those pictures too. Ship an empty `Data/XML/TILEPATCHES/MAPS/RA/<map>_MAPPATCHES.XML` to stop
that, or a list of your own.

## When art is missing
| On screen | In the log | Cause |
|---|---|---|
| A see-through white box | `art: no tileset has WALL shape 3` | No tileset names that tile |
| A see-through white cell of ground | `ground: no tileset has the tile of 12 cells, …` | The same, for the ground |
| Nothing | Nothing | A tileset names a picture that isn't there, or your DLL gives [a width or height of 256](drawing.md#how-big) without a `FullSize` |
| Magenta ground | Nothing | A tileset names a picture for a ground cell that isn't there |
| Far too small or thin | Nothing | Your DLL gives [a width or height over 256](drawing.md#how-big) |
| Nothing, or magenta ground | `art: trouble with …` | The picture is there but can't be read |

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the search order, the prefix, both kinds of archive and the
theatres. OCC's test notes have Tiberian Dawn's units and a theatre of its terrain drawn.
