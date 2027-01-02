---
title: "Keys and superweapon clicks"
description: "Let your DLL decide what the deploy and camera keys do, which units select all leaves out, what a double click deploys, and which superweapons fire on one click, in place of patching EA's client."
tags: [OCC, mod authors, OCC_Get_Requests, deploy key, camera key, select all, superweapon, one click]
holds_for: OCC e3eba797
status: working
unproven: [the superweapon click in a match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Keys and superweapon clicks

## When you need this
In EA's client, the client decides which units the deploy key acts on, where the camera key looks, what select all
leaves out, and that every superweapon aims. A mod that wants it otherwise [patches the
client](https://gibbo101.github.io/remastered-modding-field-manual/clientg-ram/launcher-key-commands-and-clicks). In OCC
your DLL decides.

## Say what you answer
**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there.

```cpp
#include "occ_mod.h"

OCC_API uint32_t OCC_CALL OCC_Get_Requests(void)
{
    return OCC_REQUEST_DEPLOY_SELECTED | OCC_REQUEST_CAMERA_TO_CONSTRUCTION_YARD | OCC_REQUEST_SPECIAL_CLICKS;
}
```

OCC sends only the requests you list. For the rest it does what EA's client does.

## The deploy and camera keys
They come through EA's `CNC_Handle_Unit_Request`. Answer them after EA's line that sets the player:

```cpp
    if (!DLLExportClass::Set_Player_Context(player_id)) {
        return;
    }
    if ((int)request_type == OCC_UNIT_DEPLOY_SELECTED) {
        My_Deploy_Selected(PlayerPtr); // your own: MCVs, transports, whatever your rules let deploy
        return;
    }
    if ((int)request_type == OCC_UNIT_CAMERA_TO_CONSTRUCTION_YARD) {
        My_Camera_To_Yard(PlayerPtr); // your own: sends EA's CALLBACK_EVENT_CENTER_CAMERA
        return;
    }
```

| Key | Without your answer |
|---|---|
| Deploy, backslash at first | OCC clicks each selected unit that says it can deploy. A building that packs up can't do it that way |
| Camera, H at first | OCC goes to the player's [yard, else a fake one, else an MCV](../playing/controls.md#the-h-key) |

**Which buildings count as a yard for that:** those of the type or with the art `FACT`, and those you mark
`IsDeployable`. One of the type `FACF`, or marked `IsFake`, is a fake. So a yard of your own with another name isn't
found while you leave it unmarked, as when the match doesn't let it pack up. Answer the request yourself then.

## Select all
OCC leaves out the objects your DLL marks `CanHarvest` or `IsDeployable` in the object list, where EA's client goes by
the names HARV and MCV. EA's DLL never sets `IsDeployable`, so with an unchanged DLL select all takes MCVs along. Set it
on yours.

## The double click
A double click on the player's only unit of its type in view [deploys it](../playing/controls.md#double-click), if your
DLL's `ActionWithSelected` for it says `DAT_SELF`. **So your own deploying units need nothing extra.**

Set `IsDeployable` in the object list on two things:
- **Your MCVs.** They always get the order, and select all leaves them out.
- **Your construction yards, while the match lets them pack up.** A double click on a lone yard then packs it up,
  whatever its name, and two in view are both selected. A yard without the mark is an ordinary factory here, unless its
  art is named `FACT`.

EA's code packs up a yard only on an order to move. So OCC looks round the yard, up to four cells out, for a free one
where your DLL answers `DAT_MOVE`, and sends the order there. On a large map it asks your
[`OCC_Get_Cell_Action`](../contract/occ-exports.md#occ_get_cell_action); without that call the yard stays. When no cell
will do, the log has `double click: the game moves the yard to no cell beside it, so it stays`.

## Superweapons on one click
With `OCC_REQUEST_SPECIAL_CLICKS`, a left click on any superweapon's cameo comes to `CNC_Handle_Sidebar_Request` as
request `OCC_SIDEBAR_CLICK_SPECIAL`, ready or not. OCC starts no aim.

```cpp
    if ((int)request_type == OCC_SIDEBAR_CLICK_SPECIAL) {
        My_Special_Clicked(PlayerPtr, buildable_id);
        return;
    }
```

- **For one that needs no target,** act at once.
- **For one that needs a target,** call EA's `On_Special_Weapon_Targetting(PlayerPtr, (SpecialWeaponType)buildable_id)`.
  OCC then aims as always, and sends EA's place request.
- **This takes over EA's superweapons too.** Do the second for each of them, or they stop working.
- **Check that the player has the weapon and that it is ready.** The click comes in any state,
  and OCC no longer says that power is short.

## Keys for commands of your own
Your DLL can also bring commands with names and keys that the player can change, or give the game's commands other keys:
[Key commands](key-commands.md).

## State
In OCC. Exact numbers and rules: [The calls OCC adds](../contract/occ-exports.md).

## How it was verified
Read from OCC's code at e3eba797, whose tests check the numbers. At d42c6b6a, before the calls had these names, the same
code for the two keys was played in OCC: the deploy key deployed a construction vehicle, and the camera key went back to
its yard. With the new names, the code for `OCC_Get_Requests` has been built with OCC's header, but none of it has been
run. The superweapon's click has never been run. What the camera key does without your answer was read at 3b69145a with
its tests. The double click was read at 22167d0f with its tests, and was seen in runs with the game's own DLL and with
Tiberian Factions', whose published version doesn't mark its yards yet.
