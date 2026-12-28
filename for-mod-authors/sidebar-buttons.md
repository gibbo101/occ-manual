---
title: "Sidebar buttons"
description: "Add a button beside Repair and Sell that turns on a mode of your own, with its own art, tooltip and pointer, in place of patching EA's client."
tags: [OCC, mod authors, CNC_Get_Map_Tools, sidebar button, power button, map tool, mode]
holds_for: OCC 7aa9f927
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
struct MapToolEntry // 204 bytes
{
    int buildable_type;
    int buildable_id;
    char text_id[64]; // tooltip: a text ID
    char icon[64];    // art: a texture name without _ON, _HOVER, _PRESSED or _OFF
    char pointer[64]; // pointer while the mode is on
    unsigned int flags; // 1: enabled only while Sell is
};

extern "C" __declspec(dllexport) int __cdecl CNC_Get_Map_Tools(unsigned long long player_id, MapToolEntry* tools,
                                                               int room)
{
    if (room < 1) {
        return 0;
    }
    MapToolEntry entry = {};
    entry.buildable_type = MY_POWER_TYPE; // a pair that is no building and no superweapon
    entry.buildable_id = MY_POWER_ID;
    strcpy(entry.text_id, "TEXT_MY_POWER");
    strcpy(entry.icon, "MY_POWER");
    strcpy(entry.pointer, "MY_POWER_POINTER");
    entry.flags = 1;
    tools[0] = entry;
    return 1;
}
```

1. A click on the button turns its mode on. Another, a right click on the map, or starting to place, aim, repair, sell
   or set a beacon turns it off. Your DLL isn't told, except by [cursor reports](aiming-and-placing.md).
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

Leave `MapToolEntry` out if you copied the declarations from [The calls OCC
adds](../contract/occ-exports.md#declarations).

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#cnc_get_map_tools).

## How it was verified
Read from OCC's code at 7aa9f927. OCC's test notes have Tiberian Factions' power button switching buildings off and on,
with its own art and pointers. The code above has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for the `My_`
functions, and played in OCC at d42c6b6a: the button stood between Sell and Map, lit up under the pointer, gave its own
pointer over the map, and its clicks on a building and on the ground came with their cells.
