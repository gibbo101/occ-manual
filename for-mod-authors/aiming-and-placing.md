---
title: "Aiming and placing"
description: "Tell your DLL what the player is placing or aiming, and where, so that it can draw range rings before the click."
tags: [OCC, mod authors, cursor report, range ring, placement, superweapon aim]
holds_for: OCC 7aa9f927
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Aiming and placing

## When you need this
You want something drawn around a building before it is placed, or while a weapon is aimed. EA's client keeps both to
itself until the click, so a mod has to patch it to know.

## In OCC
Return bit `0x8` from `CNC_Get_Extensions`, beside [the others you
answer](keys-and-superweapons.md#say-what-you-answer). Each time what the player holds on the pointer changes, OCC sends
`CNC_Handle_Sidebar_Request` with request `0x101`:

| The player | `buildable_type`, `buildable_id` | `cell_x`, `cell_y` |
|---|---|---|
| Is placing a building | The building's | The cell a place request would send |
| Is aiming a superweapon, or using [your sidebar button](sidebar-buttons.md) | The weapon's | -1, -1 |
| Holds nothing, or is over the sidebar with a building | -1, -1 | -1, -1 |

```cpp
    if ((int)request_type == 0x101) {
        My_Set_Held(PlayerPtr, buildable_type, buildable_id, cell_x, cell_y); // your own: kept until the next report
        return;
    }
```

**The cell isn't the map's own.** Turn it into one as EA's `Place` does for a building: add `Map.MapCellX`, less 1 if
that is above 0, and the same for Y.

**To draw a ring,** add pieces of it to the object list. Lines won't do, as an object has three at most. The Field
Manual has [a worked
example](https://gibbo101.github.io/remastered-modding-field-manual/art/how-the-launcher-draws-sprites#worked-example-a-range-ring).

Keep the report for each player and use it only for what you draw. **It must not change the match:** it says where a
mouse is, and isn't an order.

## State
In OCC. For a weapon, the report doesn't say where the pointer is; [`CNC_Get_Pointer`](mouse-pointers.md) is asked with
the cell.

## How it was verified
Read from OCC's code at 7aa9f927, whose tests cover the reports. OCC's test notes have a range ring of Tiberian
Factions' following a building in hand. The code above shows the shape. It has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for the `My_`
functions. It hasn't been run.
