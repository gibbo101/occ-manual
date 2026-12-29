---
title: "Aiming and placing"
description: "Draw range rings and other marks on the map for one player alone, by what that player is placing or aiming, with OCC_Get_Marks."
tags: [OCC, mod authors, OCC_Get_Marks, OccHeld, marks, cursor report, range ring, placement, superweapon aim]
holds_for: OCC d40584d7
status: working
unproven: [the Pillbox's ring as on this page in a match, a mark that moves with an object, a mark in a team colour]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Aiming and placing

## When you need this
You want something drawn around a building before it is placed, or while a weapon is aimed. EA's client keeps both to
itself until the click, so a mod has to patch it to know.

## In OCC
**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there.

Then export `OCC_Get_Marks`. OCC tells it what the player holds on the pointer, and your DLL lists the pictures to draw.
Only that player sees them. This rings a Pillbox with dots before it is placed:

```cpp
#include "occ_mod.h"
#include <math.h>

OCC_API void OCC_CALL OCC_Get_Marks(const OccHeld* held, OccMarks* marks)
{
    if (held->kind != OCC_HOLDS_BUILDING || held->buildable_type != RTTI_BUILDINGTYPE
        || held->buildable_id != STRUCT_PILLBOX || held->cell_x < 0) {
        return;
    }
    const int dots = 48, range = 5; // in cells
    for (int dot = 0; dot < dots && marks->count < OCC_ROOM(marks); ++dot) {
        const double angle = 6.283185307 * dot / dots;
        OccMark* mark = &marks->entries[marks->count++];
        occ_put_text(mark->tile, sizeof(mark->tile), "MYDOT");
        mark->x = (int32_t)floor((held->cell_x + 0.5 + range * cos(angle)) * 24 + 0.5);
        mark->y = (int32_t)floor((held->cell_y + 0.5 + range * sin(angle)) * 24 + 0.5);
        mark->layer = OCC_MARK_OVER_GROUND;
    }
}
```

`MYDOT` is a tile in [a tileset file of your own](faction-data.md#art-dataxmltilesets_modxml).

| `held->kind` | `buildable_type`, `buildable_id` | `cell_x`, `cell_y` |
|---|---|---|
| `OCC_HOLDS_BUILDING` | The building's | The top left cell of its placement grid; -1, -1 off the map |
| `OCC_HOLDS_SUPERWEAPON` | The weapon's | -1, -1 |
| `OCC_HOLDS_MAP_TOOL` | [Your sidebar button's](sidebar-buttons.md) | -1, -1 |
| `OCC_HOLDS_NOTHING` | -1, -1 | -1, -1 |

- **The cell is the map's own,** counted from the whole map's corner. Unlike EA's place request, it needs no change.
- **The grid's top left cell isn't always the building's.** Some buildings leave a row or column of it free.
- **A mark's place** is its middle, 24 to a cell. Its size is the art's own at 128 pixels to a cell, or what you give in
  `width` and `height`.
- **`layer`** puts it on the ground, over what stands there, or over everything. All marks are under the shroud.
- **To follow a unit,** give `object_type` and `object_id` from EA's object list, and the unit's place as of the last
  tick. OCC then moves the mark as smoothly as the unit.
- **In the player's colour:** set `flags` to `OCC_MARK_TEAM_COLOUR` and `house` to the unit's owner as EA's list has it.
- **It isn't only for what is held.** With nothing held you can still list marks, such as rings round the player's
  selected units.

**It is asked after each tick,** and in between when what is held changes, so be quick. It must not change the match,
draw a random number, or keep what it was told: it says where one player's mouse is.

For the pointer's own picture by cell, use [`OCC_Get_Pointer`](mouse-pointers.md), which is told what is held too.

**EA's client never asks for marks.** There a ring is [pieces added to the object
list](https://gibbo101.github.io/remastered-modding-field-manual/art/how-the-launcher-draws-sprites#worked-example-a-range-ring).
In OCC leave those out, or both show. That `OCC_Contract` was called tells your DLL which client it is in.

**A mark is drawn as long as any of its art is in the view.** So a big ring can be one large picture too. **For art over
16 cells across give `width` and `height`:** a mark without them counts as 16 cells across, so larger art may show late,
or not at all while its middle is far outside the view.

## State
In OCC. A whole mod to copy that draws such a ring is on [An example mod with a DLL](example-dll-mod.md). Exact rules:
[The calls OCC adds](../contract/occ-exports.md#occ_get_marks).

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the marks, and what is held. The code above follows the example mod
in OCC's source, whose DLL OCC's tests load and ask for its ring. The code has been built with OCC's header, but not run
in this form. At e3eba797 a DLL made from the example drew a ring of dots round the building about to be placed:
hidden under the shroud, gone with nothing held, and there again after a restart and a quick load.
