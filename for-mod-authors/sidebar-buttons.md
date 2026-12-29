---
title: "Sidebar buttons"
description: "Add a button beside Repair and Sell that turns on a mode of your own, with its own art, tooltip and pointer, in place of patching EA's client."
tags: [OCC, mod authors, OCC_Get_Map_Tools, sidebar button, power button, map tool, mode]
holds_for: OCC e3eba797
status: working
unproven: [a DLL that lists more than one button]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Sidebar buttons

## When you need this
You want a button such as "power down a building". In EA's client that means [a widget cloned into the scene and a patch
to bind it](https://gibbo101.github.io/remastered-modding-field-manual/clientg-ram/in-match-hud-buttons).

## In OCC
Your DLL lists its buttons, and OCC draws them, keeps the mode and sends the clicks:

```cpp
#include "occ_mod.h"

OCC_API void OCC_CALL OCC_Get_Map_Tools(uint64_t player_id, OccMapTools* tools)
{
    if (OCC_ROOM(tools) < 1) {
        return;
    }
    OccMapTool* tool = &tools->entries[tools->count++];
    tool->buildable_type = MY_POWER_TYPE; // a pair that is no building and no superweapon
    tool->buildable_id = MY_POWER_ID;
    occ_put_text(tool->text_id, sizeof(tool->text_id), "TEXT_MY_POWER"); // the tooltip
    occ_put_text(tool->icon, sizeof(tool->icon), "MY_POWER"); // its art, before _ON, _HOVER, _PRESSED or _OFF
    occ_put_text(tool->pointer, sizeof(tool->pointer), "MY_POWER_POINTER"); // while the mode is on
    tool->flags = OCC_MAP_TOOL_NEEDS_BUILDING; // enabled only while Sell is
}
```

**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there.

1. A click on the button turns its mode on. Another, a right click on the map, or starting to place, aim, repair, sell
   or set a beacon turns it off. Your DLL isn't told, but
   [`OccHeld`](../contract/occ-exports.md#occheld) says when one is on.
2. In the mode, each left click on the map, or on the radar unless the player has orders on the right button, sends EA's
   `CNC_Handle_SuperWeapon_Request` with your two numbers and the point, in pixels. Its cell is
   `Coord_Cell(Map.Pixel_To_Coord(x1, y1))`. Act on it there, before EA's code looks for a superweapon.
3. The mode stays on, so the player can click one building after another.

**Its place:** OCC lays out a row under the radar. To place the buttons yourself, give your match scene visible icon
buttons there whose names end in `_Icon_Button`. `BtnRepair_Icon_Button`, `BtnSell_Icon_Button` and `BtnMap_Icon_Button`
are the game's; the others are yours, from the left. If one of the three is missing, or you list more buttons than the
scene has, OCC uses its own row. `map buttons:` in the log says which.

**Its art:** in OCC's row, the four textures, as loose files or regions of the UI atlas. A button in your scene uses the
scene's own texture set, with `<name>_Disabled_Quad` beside it for off, and `icon` is ignored.

A DLL with buttons keeps the remastered sidebar in [classic graphics](../playing/classic-graphics.md), as the 1996 one
has no place for them.

**OCC asks after each start, restart and load.** List the same buttons all through a match, as their art is chosen at
its start.

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#occ_get_map_tools).

## How it was verified
Read from OCC's code at e3eba797. At d42c6b6a, before the call had this name and form, the same button was played in
OCC: it stood between Sell and Map, lit up under the pointer, gave its own pointer over the map, and its clicks on a
building and on the ground came with their cells. OCC's test notes have Tiberian Factions' power button switching
buildings off and on. The code above has been built with OCC's header, but not run in this form.
