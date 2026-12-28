---
title: "Large maps"
description: "What OCC does with maps over 128 by 128 cells, what your DLL has to send, and where it still falls short."
tags: [OCC, mod authors, large maps, 256, CNC_Get_Cell_Action, static map, NewINIFormat]
holds_for: OCC 7aa9f927
status: working
unproven: [orders given on a large map, a map near 256 by 256]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Large maps

## When you need this
Your mod's DLL can play maps of more than 16,384 cells, which is 128 by 128. In EA's client that also takes [a patch to
its match server](https://gibbo101.github.io/remastered-modding-field-manual/maps-and-lobby/bigger-maps), which copies
the map into room for 16,384 cells. The engine's side in that page, your DLL's own, is needed in OCC too.

## In OCC
There is no match server. OCC gives each state a buffer of 4 MB, and reads as many cells as you put in it:
- **The static map, shroud and placement cells** may run on past EA's 16,384.
- **The pointer:** EA's player info has an action for 16,384 cells only. Where the playable area has more, OCC asks you
  instead:

```cpp
extern "C" __declspec(dllexport) int __cdecl CNC_Get_Cell_Action(unsigned long long player_id, int cell_x, int cell_y)
{
    return My_Action_At(player_id, cell_x, cell_y); // the DllActionTypeEnum value EA's list would hold
}
```

  Asked each frame, so be quick, change nothing and draw no random number. Without it the plain pointer shows over the
  ground, and orders still work.
- **A custom map** needs `NewINIFormat=4` or more, for its waypoints: [Skirmish maps](skirmish-maps.md).

## State
Part. **Every overlay disappears on a map from about 209 by 209 cells** with EA's own code in your DLL.
`Get_Dynamic_Map_State` sets two entries aside for each cell, filled or not, and gives nothing once that passes the 4
MB. Count the entries you write instead.

The engine in the Field Manual's page goes to 255 cells a side.

## How it was verified
Read from OCC's code at 7aa9f927. OCC's test notes have a map of 208 by 101 cells scrolled over to its last rows with
Tiberian Factions' DLL. No orders were given in that run. The code above has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for the `My_`
functions. It hasn't been run.
