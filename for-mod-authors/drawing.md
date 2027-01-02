---
title: How the map is drawn
description: Where OCC finds the art for each thing your DLL names, how big it is drawn, the order things are drawn in, team colours, movement, beams, the ground and the radar, as a mod author needs to know them.
tags: [OCC, drawing, tilesets, FullSize, big art, draw order, team colours, TeamColours, GOOD, BAD, CNCRATEAMCOLORS.XML, smoothing, beams, ground, animation, radar, shroud]
holds_for: OCC d40584d7
status: working
unproven: [art drawn whole with `FullSize`, the order of bars, wrench and brackets among themselves in EA's client]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# How the map is drawn

## When you need this
Something of your mod's shows in the wrong picture, colour, place or order, or doesn't show.

OCC draws from the states your DLL gives after each tick: [How OCC drives your
DLL](../contract/how-occ-calls-your-dll.md). It aims for EA's client's picture.

## Which art
Your DLL names an asset and a shape. OCC looks for both in one list, whatever kind of thing it is:
1. the map's theatre;
2. `RA_Terrain_Temperate`;
3. `RA_Units`;
4. `RA_Structures`, where a fake such as `WEAF` also finds its real one, `WEAP`;
5. `RA_VFX`, `Common_Misc`, `Common_VFX`;
6. the files that mods add in `Tilesets_Mod.xml`: [More art](more-art.md).

`BEACON` alone is looked for in `RA_Terrain_Shroud`, `Common_VFX` and the files of step 6.

**The first tileset with that name and that shape wins**, so one name's shapes can come from two. Each tileset is the
game's, with the winning mod's copy laid over it. Art that isn't found is described in
[When art is missing](more-art.md#when-art-is-missing).

## How big
**The art fills the size your DLL gives**, whatever its own. The whole canvas, empty edges included, is drawn over a
rectangle of `width` by `height`, in the game's old pixels, 24 to a cell. That holds for objects, and for ore, walls,
fences, crates, craters and bibs.
- **So you may draw art at any scale.** 128 pixels to a cell is the game's own.
- **To have it spill over its cell**, give it a bigger size. An object's `scale` enlarges it further, 256 being as it
  is.
- **The draw flags place it:** centred on its position, standing on it, or with its top-left corner there.
- **A width or height of 256 or more starts again from 0**, as in EA's client: 288 is drawn at 32, and 256 not at all.
  To have bigger art drawn whole, name it in your `Data/XML/Tilesets_Mod.xml`, as your DLL names it but without a `~`:

  ```xml
  <TilesetFiles>
      <FullSize>MYBEAM</FullSize>
  </TilesetFiles>
  ```

  EA's client doesn't know that file. For both, give a smaller size and a `scale`, which is applied after this: 240 at
  ten times its size is drawn whole.
- **With a width or height of 0** nothing is drawn.

Ground tiles always fill their cell.

**See-through pixels are blended**, however faint, so soft edges, smoke and shadows in your art show soft. Art that your
DLL marks as a shadow, a flying helicopter's rotor included, darkens what is under it.

**Art in an owner's colour is drawn as smooth as the rest** where its size on the screen isn't its own: its pixels are
recoloured first and then blended, so the green never mixes with what is beside it. EA's client takes the nearest pixel
there, so edges show steps. Art with [no team colour](#colours) is smooth in both.

## In what order
From back to front:
1. The ground; craters and bibs; ore, walls, fences and crates; the ore mine.
2. The grid of a building in hand, then [a DLL's marks](aiming-and-placing.md) on the ground.
3. Objects, by the DLL's own sort number: buildings, units, trees, aircraft, shots, effects and shadows. A
   DLL's marks over the ground come between what stands there and what is above it.
4. [A cloak's distortion](../playing/stealth.md), of everything up to the last cloaked object. Objects
   sorted after it stay sharp.
5. Beams, then lightning, then the Chronosphere's vortex, then a DLL's marks over everything.
6. [Marks](../playing/marks-on-objects.md).
7. The shroud.
8. Beacons.
9. [The chrono fade](map-fades.md), of all up to there.
10. Words on the map, the drag box, messages, the sidebar and the pointer.

`OREMINE`, `LITNING` and `BEACON` have their places by name. Your own art for such things is drawn with the objects.

## Colours
Team colours come from `CNCRATEAMCOLORS.XML`, and from [a file the player picked](player-colours.md) on top of it: the
green in the art becomes the owner's colour. The player can also have [the 1996
game's](player-colours.md#occs-own-choice-remastered-or-classic) in place of the game's eight. In a skirmish that is the
player's colour for whatever their house owns, whichever colour number your DLL sends with it. So an effect needs only
its owner set: EA's code sends no colour number for an animation.

**In a mission** the first of these that gives a colour counts:
1. The one the campaign's [`TeamColours`](campaign-mod.md#look) name for the house, then your DLL's. Units and buildings
   can have different ones, and a campaign can [put some vehicles in the
   buildings'](campaign-mod.md#vehicles-in-the-structures-colour).
2. In a campaign's mission without an `ExpansionType`, yours included, and in [the player's own
   missions](../playing/own-missions.md): `GOOD`'s for Greece, England and France, and `BAD`'s for USSR and Ukraine.
   Those on the player's own side are left out of this. A player of any other house, such as Spain or `GoodGuy`, has
   none of the five on their side, so sees all of them that way.
3. The colour named after the house.

**A player's own colour, apart from the art,** is the `RadarMapColor` of that file's entry: on the radar, in the lobby,
on the loading screen, in the list of players and the messages, and on the score screen. Its numbers are shares of
light, so 0.4 shows as 170 of 255. EA's client reads them that way on the radar alone, so in the other places its
colours differ, and orange looks nearly red.

**Barrels, and what `NEUTRAL` owns, have no team colour,** so any green in their art stays green. For `NEUTRAL` your DLL
or `TeamColours` can name one.

**Someone else's spy is drawn as one of the player's own riflemen**, an ally's too, on the map and on the radar. That is
any infantry your DLL names `SPY` whose owner isn't the player: OCC takes `E1`'s art and the player's colour. The shapes
are taken by number, but for the dying ones, from 288 up, which it finds in the rifleman's from 382 up. So if you change
one of the two's shapes, change the other's alike.

## Movement
Objects are where the last tick put them. With **Smoothing** on in Options, each glides there over the next frames.
Beams stay where the tick put them.

While the player info's `screen_shake` is above 0, the map jumps up or down by up to a twelfth of a cell each frame.

## Beams
A beam, such as an Obelisk's, is a line on an object: `lines` and `num_lines` in the object state, up to three.
- **The ends** are in map pixels, 24 to a cell.
- **It is a sixth of a cell wide**, solid in the middle and fading to both edges.
- **`color`** is a number in the palette your DLL gives with `CNC_Get_Palette`; without that call no line is drawn. It
  shows lighter than the palette has it, as each channel is taken as an amount of light: a red of 168 comes out as 212.
  A line in the team's green takes the owner's colour.
- **A star at each end**, two cells across, in the line's colour. It is `TWINKLE1`, `TWINKLE2` or `TWINKLE3` in the
  tileset `RA_VFX`, by the object's ID, and `frame` picks its picture: 0 to 5 for the first, 0 to 4 for the others. A
  number past those leaves the star out. `frame` doesn't fade the line.
- It shows for as long as you send it, and only while the object that carries it can be seen.

## The ground
- Moving tiles, such as water, all keep step on one clock, which stands still while the match is paused.
- A map may have cells painted by hand over its tiles:
  [Repainted ground](more-art.md#repainted-ground).
- When a bridge breaks, your DLL's `update_map_cell` events change the cells.

## The shroud
Your DLL says cell by cell what is hidden, and which of 48 edge tiles lies on an open cell beside a hidden one. With
[Smooth Shroud](../playing/options.md#smooth-shroud) on, OCC shades the edge itself and draws none of those tiles.

**Bring a picture for any of them and yours are drawn,** whatever the player chose: `SHADOW-00` to `SHADOW-47`, and
`SHADOW-ALL` for a hidden cell, in the tileset `RA_Terrain_Shroud`. One picture is enough to bring all the tiles back.
The line `shroud:` in `occ_client.log` says which shroud a match opened with.

## The radar
It shows the played cells while the sidebar state says `radar_map_active`: a picture of the ground, walls and trees, ore
as diamonds, and units and buildings in their team's `RadarMapColor`, one dot for each unit, with the shroud over them.
A beacon's mark, for an object your DLL names `BEACON`, is in its owner's colour. The ground's picture is made from the
tiles' own as a match loads, 1024 pixels each way unless your
[`RadarMapResolution`](../contract/data-files.md#gameconstants_modxml) says otherwise. Cells your DLL marks as jammed
show static; when it says the whole radar is jammed, the map goes. The film and picture around it are the
[faction's](faction-data.md).

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the search, the sizes, the order, the colours, beams and the radar.
A beam's width, colour and stars were read at da54e0bdc, and the shroud at 3b69145a with its tests. A mod's own shroud
pictures haven't been tried in a match. OCC's test notes have the rest compared with pictures and films of EA's client,
a mod's ring of pieces sent at 288 among them. The colours in a mission were read with their tests; the notes have them
seen the same in EA's client for a Greek and a Soviet player.
