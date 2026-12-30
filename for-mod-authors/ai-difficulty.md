---
title: "AI difficulty"
description: "Receive the difficulty the player picked for each computer player, in place of reading EA's lobby from memory."
tags: [OCC, mod authors, OCC_Set_AI_Levels, AI, difficulty, lobby]
holds_for: OCC e3eba797
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# AI difficulty

## When you need this
The lobby sets a difficulty for each AI, but EA's client passes the DLL a single one for the whole match. A mod that
wants each AI's own [reads it from the client's
memory](https://gibbo101.github.io/remastered-modding-field-manual/maps-and-lobby/per-ai-lobby-difficulty).

## In OCC
**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there.

```cpp
#include "occ_mod.h"

OCC_API void OCC_CALL OCC_Set_AI_Levels(const OccAiLevels* levels)
{
    for (int i = 0; i < levels->count; ++i) {
        const OccAiLevel& ai = levels->entries[i];
        HouseClass* house = My_House_Of_Player(ai.player_id);
        if (house != nullptr && ai.level != OCC_AI_LEVEL_UNKNOWN) {
            house->MyDifficulty = ai.level; // your own field, which your save holds
        }
    }
}
```

- **The numbers:** 1 Easy, 2 Normal, 3 Hard, which is how strong an opponent the player picked. 0 means that OCC doesn't
  know: do what you would without the call, and after a load keep what the save holds.
- **On the screen the names differ.** In English the lobby has Easy, Medium and Hard, and a mission's slider Casual,
  Normal and Hard. This page uses the names in EA's files.
- **They aren't EA's `DiffType`.** That is a house's own handicap, so `DIFF_EASY` makes an AI stronger and `DIFF_HARD`
  weaker. For `Assign_Handicap`, turn them round: `(DiffType)(3 - ai.level)` gives a Hard AI `DIFF_EASY`. Never do that
  with a 0.
- **It comes** once a skirmish has started, before its first tick, again after a restart, and after a save of one is
  loaded. `levels->when` says which: `OCC_LEVELS_AT_START` or `OCC_LEVELS_AFTER_LOAD`. So do nothing else in it that
  only a new match should have, such as greeting the player.
- **After a load apply them at once,** as no `CNC_Set_Difficulty` follows.
- **Find the house by its ID**, not by its place in the list.
- **Keep the difficulty in your save too.** OCC doesn't know it for a save of a skirmish started without the lobby, nor
  for some older saves.
- **A match with no AIs** gives a count of 0. A mission makes no call.
- **A skirmish started [without the menus](running-occ.md#straight-into-a-skirmish)** gives every AI a 0: test your
  difficulties from the lobby.

## What AI difficulty does by itself
**In a skirmish, nothing.** OCC tells your DLL what the player picked, and the rest is up to your mod. The values it
sends with EA's `CNC_Config` are the same for every AI difficulty: nobody hits harder, moves faster or pays less,
whichever handicap a DLL gives a house. In EA's published source a computer house on `DIFF_HARD` still differs in two
ways: it doesn't replace a lost harvester, and its vehicles don't choose to run infantry over.

**In a mission,** Easy (Casual on the slider), Normal and Hard change the values of the player's own house alone, by
EA's `CNCRULES.XML`: on Easy, say, the player hits 1.2 times as hard and pays 0.8 times the price. OCC reads the game's
own copy of that file, and not a mod's. A mod that wants other values sets them in its DLL, which gets EA's with
`CNC_Config`.

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#occ_set_ai_levels).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the start, the restart and the load. At 01af5ad1, before the call
had this name and form, a Medium and a Hard AI from the lobby came as 2 and 3. OCC's test notes have three AIs of
Tiberian Factions' each playing at its own difficulty, also after a load and a restart. At e3eba797 the three were seen
in a match again, and a DLL made from OCC's example got the call at a start, at a restart and after a load, with 2 for
an AI set to Medium in the lobby. The code above has been built with OCC's header, but not run in this form.
