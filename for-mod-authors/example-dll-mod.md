---
title: "An example mod with a DLL"
description: "A whole small mod for OCC whose DLL uses OCC's calls - its own pointer over the map and a ring round a defence being placed - built with one line, without building the game."
tags: [OCC, mod authors, example mod, DLL, occ_mod.h, OCC_Contract, OCC_Get_Pointer, OCC_Get_Marks, MinGW, Visual Studio]
holds_for: OCC e3eba797
status: working
unproven: ["the example's own ring in a match"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# An example mod with a DLL

## When you need this
You want to see OCC's calls in a DLL that builds, before you put them in your own.

The mod is `examples/dll-mod` in [OCC's source](building-occ.md#get-the-source). It shows an arrow of its own over the
map, and a ring of dots round a Pillbox, Turret or Flame Tower while you place one, as far as it will shoot.

## Build it
One line, from the folder `examples/dll-mod`. With MinGW:

```bash
i686-w64-mingw32-gcc -O2 -s -shared -I../../include my_calls.c pass_on.c -o Example_DLL_Mod/Data/RedAlert.dll
```

Or from Visual Studio's **x86** command prompt:

```bat
cl /LD /O2 /I..\..\include my_calls.c pass_on.c /Fe:Example_DLL_Mod\Data\RedAlert.dll
```

Then copy `Example_DLL_Mod` to `Documents\CnCRemastered\Mods\Red_Alert` and tick it on
[Options > Mods](../playing/mods.md).

## What is in it
| File | |
|---|---|
| `my_calls.c` | OCC's calls: `OCC_Contract`, `OCC_Get_Pointer` and `OCC_Get_Marks`. **This is the part to copy** into a DLL built from EA's source |
| `pass_on.c` | Makes it a whole game DLL without EA's source: it hands each of EA's calls to the game's own `RedAlert.dll`. A DLL of your own needs none of it |
| `MOUSEPOINTERS.XML` | [The pointer](mouse-pointers.md) |
| `Tilesets_Mod.xml` | Names a tileset with [the ring's dot](aiming-and-placing.md) |
| `make_files.py` | Drew the two pictures. A mod doesn't need it |

**With `pass_on.c` you can use OCC's calls and leave the game's rules alone.** To change the rules you need a DLL built
from EA's source.

**The example is for OCC only.** Its `MOUSEPOINTERS.XML` has one pointer, which OCC adds to the game's. EA's client
would take that file in place of its whole list.

## How it was verified
Read from OCC's source at e3eba797. OCC's tests build the DLL, load it and check its answers, its ring, and that EA's
calls reach the game's DLL. For this page it was built with the MinGW line above, and [the check](check-your-mod.md)
found no problems in it. At the same commit a DLL made from it was played: its pointer showed over the map, also in [a
mission of the player's own](../playing/own-missions.md), and it drew a ring round the building about to be placed. The
example's own ring, for a Pillbox, Turret or Flame Tower, hasn't been seen in a match.
