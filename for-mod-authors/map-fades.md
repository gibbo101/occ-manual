---
title: Fades of the map
description: Change or remove the grey fade the map makes at a chrono teleport, or give one to another sound, with MapFades_Mod.xml.
tags: [OCC, mod authors, MapFades_Mod.xml, chronoshift, fade, grey, CHRONO2, Tint]
holds_for: OCC e3eba797
status: working
unproven: [the file on this page run as written]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Fades of the map

## When you need this
You want the map to lose its colour at one of your own weapons, or not to at a chrono teleport.

At a teleport the map goes grey over a second and gets its colour back over the next. The DLL's sound event number 27
starts it, whether or not it is heard. In EA's client that is fixed. In OCC, `Data/XML/MapFades_Mod.xml` can change it:

```xml
<MapFades>
    <MapFade Sound="CHRONO2" Out="0.5" Hold="1" Back="2" Tint="190,210,255"/>
    <MapFade Sound="MYQUAKE" Out="0.2" Back="0.8"/>
</MapFades>
```

| Attribute | |
|---|---|
| `Sound` | The sound's name as your DLL sends it, without the `RAR_SFX_` that OCC [puts before it](sound.md). It has to be the whole name: a unit's reply has an ending such as `.V00` |
| `Number` | Or its number. With both, both must fit |
| `Out`, `Hold`, `Back` | Seconds to go grey, stay and come back, 0 to 60. Usually 1, 0 and 1 |
| `Tint` | The grey's colour, as red, green and blue from 0 to 255 |
| `Off="true"` | No fade at that sound |

- The first entry that fits counts. The game's own rule comes last.
- The sidebar, the radar and all words keep their colour.
- A pause cuts a fade short.

The log has a line for each fade that starts, and names an entry it can't use.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the times, the tint, the order and the pause. The game's own fade
was compared with films of EA's client.
