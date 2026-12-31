---
title: "Mouse pointers"
description: "Add mouse pointers of your own, name one for each superweapon in a file, or let your DLL choose which one shows over each cell, in place of patching EA's client."
tags: [OCC, mod authors, OCC_Get_Pointer, MOUSEPOINTERS.XML, WeaponPointers_Mod.xml, superweapon, cursor, out of range]
holds_for: OCC e3eba797
status: working
unproven: [the C++ on this page in a match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Mouse pointers

## When you need this
You want a pointer that EA's client doesn't have, or another one at some places. EA's client has a fixed list and
chooses from it by itself, so a mod there [repaints an unused pointer and patches the
choice](https://gibbo101.github.io/remastered-modding-field-manual/clientg-ram/cursors-of-your-own).

## Which to use
| You want | Use | Needs a DLL of your own |
|---|---|---|
| A pointer for a superweapon of the game's, the same everywhere on the map | [`WeaponPointers_Mod.xml`](#a-pointer-for-each-superweapon) | No |
| The same for a weapon your DLL adds | The same file | Yes, and it has to be the one that plays |
| A pointer that changes with the cell, such as for out of range | [`OCC_Get_Pointer`](#choose-one-by-cell) | Yes |
| A pointer that goes by what is selected or by the match | `OCC_Get_Pointer` | Yes |
| A pointer for your sidebar button | [The button's own `pointer`](sidebar-buttons.md), and `OCC_Get_Pointer` if it changes | Yes |
| One of the game's pointers redrawn wherever it shows | [An entry with its name](#add-pointers) in `MOUSEPOINTERS.XML` | No |

**With both the file and the call,** the DLL has the last word: it is told the file's pointer, and can keep it or name
another.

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
`MY_OUT_OF_RANGE_00.tga`, `MY_OUT_OF_RANGE_01.tga` and on. A `.dds` of that name works too, and the entry says `.tga`
all the same. **The pointer is as large as its picture:** OCC doesn't scale it. Make it 32 bits with alpha. The game's
target pointers have their point at 24, 24, and their larger ones at 48, 48. `HotX` and `HotY` are the point that
clicks, in pixels. Larger pointers for the player who wants them go in `MOUSEPOINTERSX2.XML`; without an entry there the
usual one shows.

## A pointer for each superweapon
This needs no DLL. In `Data/XML/WeaponPointers_Mod.xml`, which EA's client passes over, name the pointer a superweapon
is aimed with:

```xml
<WeaponPointers>
    <Aim Weapon="9" Pointer="POINTER_PLAYER_SUPERWEAPON_AIRSTRIKE"/>
    <Aim Weapon="50" Pointer="MY_WEAPON_POINTER"/>
</WeaponPointers>
```

`Pointer` is one of the game's or of a mod's. `Weapon` is the number the DLL sends as the `SuperWeaponType`. The 50 here
is made up, for a weapon of your own DLL's. Leave that line out in a mod without one.

| | | | |
|---|---|---|---|
| 2 | Nuke | 8 | Paratroopers |
| 3 | Air strike | 9 | Spy plane |
| 4 | Ion Cannon | 10 | Iron Curtain |
| 5 | Sonar pulse | 11 | GPS |
| 6 | Chronosphere | 12 | The Chronosphere's destination |
| 7 | Parabombs | 13 and on | Weapons of a DLL's own |

- **2 to 12 are the game's,** and any mod can name a pointer for them. **From 13 on** only the mod whose DLL plays can.
- **Give a weapon of your own its own number.** One sent as the spy plane's 9 shares the spy plane's pointer. 0 and 1
  mean no weapon and an unknown one, and can't have a pointer.
- **Where two entries name one weapon** the first counts, that of the [lower mod on the Mods
  page](how-mods-load.md#the-order) before the others'.
- **An entry OCC can't use** is left out, and the next one for that weapon counts. The log and [the
  check](check-your-mod.md) give its line and what is wrong: a misspelt name, a pointer no file has, or a weapon that
  isn't yours to name.
- **Weapons you leave out** keep the game's: a pointer of their own for 2, 3, 4, 6 and 12, and for all others the plain
  crosshair.

For a pointer that changes with the cell, such as one for out of range, your DLL chooses it, as follows.

## Choose one by cell
**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there, and put the functions at the end of `DLLInterface.cpp`.

**First see that the call comes,** with a pointer of the game's and no art of your own. These two functions show the
atom bomb's pointer all over the map:

```cpp
#include "occ_mod.h"

OCC_API uint32_t OCC_CALL OCC_Contract(uint32_t client_version)
{
    return OCC_CONTRACT;
}

OCC_API int32_t OCC_CALL OCC_Get_Pointer(const OccHeld* held, int32_t cell_x, int32_t cell_y,
                                         const char* client_pointer, char* answer, int32_t room)
{
    return occ_put_text(answer, room, "POINTER_PLAYER_SUPERWEAPON_NUKE");
}
```

In a match, `occ_client.log` then says `pointer from the DLL: POINTER_PLAYER_SUPERWEAPON_NUKE`. If it doesn't, see [if
it doesn't work](key-commands.md#if-it-doesnt-work): the lines about the contract are the same. A DLL has one
`OCC_Contract`, however many of the calls it uses.

**Then decide by the cell.** This one shows [a pointer you added](#add-pointers) where a weapon can't reach:

```cpp
OCC_API int32_t OCC_CALL OCC_Get_Pointer(const OccHeld* held, int32_t cell_x, int32_t cell_y,
                                         const char* client_pointer, char* answer, int32_t room)
{
    // My_Cell_In_Range is a function of your own.
    if (held->kind == OCC_HOLDS_SUPERWEAPON
        && !My_Cell_In_Range(held->player_id, held->buildable_id, cell_x, cell_y)) {
        return occ_put_text(answer, room, "MY_OUT_OF_RANGE");
    }
    return 0; // keep the one OCC would show
}
```

- **`held`** says what the player has on the pointer: a superweapon, [your sidebar button](sidebar-buttons.md) or
  nothing.
- `client_pointer` is the name OCC would show, so you can change one pointer and leave the rest. **For a superweapon go
  by `held` and not by this name,** as a mod's file may have changed it. Those you will meet most are `POINTER_NORMAL`,
  `POINTER_SELECT`, `POINTER_MOVE`, `POINTER_CANT_MOVE`, `POINTER_ATTACK` and `POINTER_ATTACK_OUT_OF_RANGE`; all are in
  the game's `MOUSEPOINTERS.XML`.
- **It is asked every frame,** but not during a tick, with the pointer over the map, and over the radar while an order
  could be given there: be quick, and change nothing in the match.
- **It isn't asked** over the radar while a selection box is dragged, while a building is being placed, while the view
  scrolls at the screen's edge, or while the match is held, as in a pause.
- `cell_x` and `cell_y` are the map's own cell: `XY_Cell(cell_x, cell_y)` in EA's code.
- A name is at most 127 characters.
- **Capitals count** in a name. One that no file has is ignored, and OCC's own pointer shows. If the entry is there but
  its picture isn't, you see the system's arrow or no pointer at all, and the log doesn't say so.

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#occ_get_pointer).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the file. At the same commit a mod's file was read in OCC started
through Steam, and in another run gave the atom bomb its pointer, over open map and over a building. A DLL made from
OCC's example showed its own pointer over the map, also after a restart and a quick load. [The check](check-your-mod.md)
read the file above. Before the call had this name and form, OCC's test notes have Tiberian Factions' DLL naming
pointers of its own in and out of a weapon's range, and over a vehicle to be picked up. The code above has been built
with OCC's header, at f7bc9250 also at the end of Vanilla Conquer's `dllinterface.cpp`, but not run in this form. How
large a pointer is was read at the same commit.
