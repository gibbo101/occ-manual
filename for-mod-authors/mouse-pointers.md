---
title: "Mouse pointers"
description: "Add mouse pointers of your own and let your DLL choose which one shows over each cell, in place of patching EA's client."
tags: [OCC, mod authors, CNC_Get_Pointer, MOUSEPOINTERS.XML, cursor, out of range]
holds_for: OCC 7aa9f927
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Mouse pointers

## When you need this
You want a pointer that EA's client doesn't have, or another one at some places. EA's client has a fixed list and
chooses from it by itself, so a mod there [repaints an unused pointer and patches the
choice](https://gibbo101.github.io/remastered-modding-field-manual/clientg-ram/cursors-of-your-own).

## Add pointers
Give each an entry, with any name, in your `Data/XML/MOUSEPOINTERS.XML`. In OCC it needs only yours, as every mod's is
laid over the game's. **EA's client reads your copy in place of the whole game's**, so a mod played in both adds its
pointers to a full copy.

```xml
<MousePointers>
    <MousePointerDataClass Name="MY_OUT_OF_RANGE">
        <BaseTextureName>MY_OUT_OF_RANGE.tga</BaseTextureName>
        <HotX>16</HotX>
        <HotY>16</HotY>
        <AnimDelaySeconds>0.1</AnimDelaySeconds>
    </MousePointerDataClass>
</MousePointers>
```

The art goes beside your other textures, in `Data/ART/TEXTURES/SRGB`: one picture of that name, or for a moving one
`MY_OUT_OF_RANGE_00.tga`, `MY_OUT_OF_RANGE_01.tga` and on. `HotX` and `HotY` are the point that clicks, in pixels.
Larger pointers for the player who wants them go in `MOUSEPOINTERSX2.XML`; without an entry there the usual one shows.

## Choose one
```cpp
extern "C" __declspec(dllexport) const char* __cdecl CNC_Get_Pointer(unsigned long long player_id, int cell_x,
                                                                     int cell_y, const char* client_pointer)
{
    if (My_Player_Is_Aiming(player_id) && !My_Cell_In_Range(player_id, cell_x, cell_y)) {
        return "MY_OUT_OF_RANGE";
    }
    return nullptr; // keep the one OCC would show
}
```

- `client_pointer` is the name OCC would show, so you can change one pointer and leave the rest.
- **It is asked every frame** with the pointer over the map, and over the radar while an order could be given there: be
  quick, and change nothing in the match.
- **It isn't asked** while a building is being placed, while the view scrolls at the screen's edge, or while the match
  is held, as in a pause.
- `cell_x` and `cell_y` are the map's own cell.
- To know what the player is aiming or placing, take [cursor reports](aiming-and-placing.md).
- A name that no file has is ignored, and OCC's own pointer shows. If the entry is there but its picture isn't, you see
  the system's arrow or no pointer at all, and the log doesn't say so.

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#cnc_get_pointer).

## How it was verified
Read from OCC's code at 7aa9f927. OCC's test notes have Tiberian Factions' DLL naming pointers of its own in and out of
a weapon's range, and over a vehicle to be picked up. The code above shows the shape. It has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for the `My_`
functions. It hasn't been run.
