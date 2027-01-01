---
title: More art
description: Add tileset files of your own or Tiberian Dawn's in Tilesets_Mod.xml, name terrain for new theatres, pack art in your own MEG, draw an object see-through with a ~, and read what OCC says of missing art.
tags: [OCC, mod authors, art, Tilesets_Mod.xml, Prefix, CNCRATheaterTilesets, theatre, MEG, archive, see-through, missing art, TILEPATCHES]
holds_for: OCC e3eba797
status: working
unproven: [the parts on this page run as written, a mod's own MEG in a published mod, a patched map from the Custom list]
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

- **A name of your own**, such as `My_Moon`, is read from `Data/XML/TILESETS/MY_MOON.XML`.
- **A name can't be a path.** One with `/`, `\` or `:` in it is left out, even if it stays inside the folder.
- **At most 64 tilesets** are read besides Red Alert's own.

The log has one line for the names that are paths and one for those past the 64, each with the first name and how many
more there are:

```
CNCRATheaterTilesets: a tileset's name can't be a path; left out: ../Outside and 3 more
CNCRATheaterTilesets: only 64 files beyond the usual ones are read; left out: Moon64 and 2 more
```

## Pack your art
Put textures in a MEG archive straight in your `Data`, with their full paths inside, such as
`DATA\ART\TEXTURES\SRGB\RED_ALERT\UNITS\…`. OCC opens every one there; you declare nothing.

- Only textures and ground patches are looked for in it. Sounds, films, screens and XML stay loose.
- A loose file of yours wins over your archives, the first archive by name over the next, and of two files with one path
  in the same archive the later. Between mods the usual [order](how-mods-load.md) counts.
- Don't give it the name of one of the game's archives.
- An archive replaced while OCC runs gives no more files until the next start, and the log says so.
- **EA's client doesn't open it by itself**, so a mod for both needs the files loose, or a DLL that adds the archive
  there.

## See-through objects
Put `~` before the asset name of a draw and OCC draws it at about half strength. It is meant for
[cloaked objects](../playing/stealth.md#see-through-as-in-tiberian-sun). EA's client doesn't know the mark.

## Repainted ground
Some of the game's maps have cells painted by hand, listed by the map's file name. If your map has the same name as one
of the game's, it gets those pictures too. Ship an empty `Data/XML/TILEPATCHES/MAPS/RA/<map>_MAPPATCHES.XML` to stop
that, or a list of your own.

**Your own list** paints any cell of a map of yours with a picture of its own. The Field Manual has [the two files and
their
pictures](https://gibbo101.github.io/remastered-modding-field-manual/maps-and-lobby/per-map-art-with-tile-patches). In
OCC:
- **The map's name** is the one your DLL gives for it, `ScenarioName`, without path or ending. In EA's code that is the
  file being played, so a map from the Custom list can have a list too.
- **The files and pictures may be [in your own MEG](#pack-your-art)**, with no code for it.
- **A cell's pictures** are `<TextureName>-00`, `-01` and on, up to the first number that is missing, at most 100. A
  cell without any keeps its tile. Where two patches cover a cell, the later in the list counts.
- **A list paints 65,536 cells at most.**
- **When a bridge breaks**, its cells lose their patch for the new tiles. After a restart or a load into the match a
  patch lies only where the ground is still the map file's, while EA's client lays it over the broken bridge again.
- `ground patches:` in the log names a file that isn't there or can't be read, and cells without pictures.

## When art is missing
| On screen | In the log | Cause |
|---|---|---|
| A see-through white box | `art: no tileset has WALL shape 3` | No tileset names that tile |
| A see-through white cell of ground | `ground: no tileset has the tile of 12 cells, …` | The same, for the ground |
| Nothing | `art: no file can be read for WALL's …` | A tileset names a picture that isn't there |
| Magenta ground | `ground: no file can be read for the tile of 12 cells, the first …` | The same, for the ground |
| Nothing | Nothing | Your DLL gives [a width or height of 256](drawing.md#how-big) without a `FullSize` |
| Far too small or thin | Nothing | Your DLL gives [a width or height over 256](drawing.md#how-big) |
| Nothing, or magenta ground | `art: trouble with …` | The picture is there but can't be read |

**A picture that isn't there** has its path in the log, and the tileset that lists it:

```
art: no file can be read for MYTANK's RED_ALERT\UNITS\MYTANK\MYTANK-0000.TGA, which RA_Units lists
```

- For a file named in your `Tilesets_Mod.xml` the line ends "which a mod's own tileset lists".
- Each name has one line, for the first of its pictures that a match wanted and didn't find. After 20 names the log says
  only that there are more, and at the match's end how many.
- The ground has one line a match. A frame that a tileset lists without a file name has none.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the search order, the prefix, both kinds of archive and the
theatres. OCC's test notes have Tiberian Dawn's units and a theatre of its terrain drawn. The repainted ground was read
at da54e0bdc with its tests, and the map's name in EA's published code. The rules for a theatre's tileset names and
their two log lines were read at 752602dc with their tests, and the lines for a picture that isn't there at e58659e0
with theirs.
