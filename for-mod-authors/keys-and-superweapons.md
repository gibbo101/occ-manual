---
title: "Keys and superweapon clicks"
description: "Let your DLL decide what the deploy and camera keys do, which units select all leaves out, and which superweapons fire on one click, in place of patching EA's client."
tags: [OCC, mod authors, CNC_Get_Extensions, deploy key, camera key, select all, superweapon, one click]
holds_for: OCC 7aa9f927
status: working
unproven: []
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
```cpp
extern "C" __declspec(dllexport) unsigned int __cdecl CNC_Get_Extensions(void)
{
    return 0x1 | 0x2 | 0x4; // deploy, camera, superweapon clicks
}
```

OCC sends only the requests you list. For the rest it does what EA's client does.

## The deploy and camera keys
They come through EA's `CNC_Handle_Unit_Request`. Answer them after EA's line that sets the player:

```cpp
    if (!DLLExportClass::Set_Player_Context(player_id)) {
        return;
    }
    if ((int)request_type == 0x100) {
        My_Deploy_Selected(PlayerPtr); // your own: MCVs, transports, whatever your rules let deploy
        return;
    }
    if ((int)request_type == 0x101) {
        My_Camera_To_Yard(PlayerPtr); // your own: sends EA's CALLBACK_EVENT_CENTER_CAMERA
        return;
    }
```

| Key | Without your answer |
|---|---|
| Deploy, backslash at first | OCC clicks each selected unit that says it can deploy. A building that packs up can't do it that way |
| Camera, H at first | Nothing |

## Select all
OCC leaves out the objects your DLL marks `CanHarvest` or `IsDeployable` in the object list, where EA's client goes by
the names HARV and MCV. EA's DLL never sets `IsDeployable`, so with an unchanged DLL select all takes MCVs along. Set it
on yours.

## Superweapons on one click
With bit `0x4`, a left click on any superweapon's cameo comes to `CNC_Handle_Sidebar_Request` as request `0x100`, ready
or not. OCC starts no aim.

```cpp
    if ((int)request_type == 0x100) {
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

## State
In OCC. Exact numbers and rules: [The calls OCC adds](../contract/occ-exports.md).

## How it was verified
Read from OCC's code at 7aa9f927, whose tests check the numbers. OCC's test notes have Tiberian Factions' DLL deploying
units, moving the camera, and using a one-click and an aimed superweapon through these. The code above has been built
into [Vanilla Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for
the `My_` functions, and played in OCC at d42c6b6a: the deploy key deployed a construction vehicle, and the camera key
went back to its yard. The superweapon's click hasn't been run.
