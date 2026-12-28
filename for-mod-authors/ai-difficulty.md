---
title: "AI difficulty"
description: "Receive the difficulty the player picked for each computer player, in place of reading EA's lobby from memory."
tags: [OCC, mod authors, CNC_Set_AI_Difficulties, AI, difficulty, lobby]
holds_for: OCC 231df76b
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
```cpp
#pragma pack(push, 1)
struct AiDifficulty // 12 bytes
{
    unsigned long long player_id; // the AI's ID in CNC_Set_Multiplayer_Data's list
    int difficulty;             // 1 Easy, 2 Normal, 3 Hard
};
#pragma pack(pop)

extern "C" __declspec(dllexport) void __cdecl CNC_Set_AI_Difficulties(const AiDifficulty* ais, int count)
{
    for (int i = 0; i < count; ++i) {
        if (HouseClass* house = My_House_Of_Player(ais[i].player_id)) {
            house->MyDifficulty = ais[i].difficulty; // your own field, which your save holds
        }
    }
}
```

- It comes once a skirmish has started, before its first tick, again after a restart, and after a save of one is loaded.
  So do nothing else in it, such as greeting the player, that only a new match should have.
- **The numbers aren't EA's `DiffType`.** That is a house's own handicap, so `DIFF_EASY` makes an AI stronger and
  `DIFF_HARD` weaker. For `Assign_Handicap`, turn them round: `(DiffType)(3 - difficulty)` gives a Hard AI `DIFF_EASY`.
- **Find the house by its ID**, not by its place in the list.
- **Keep the difficulty in your save too.** A save gets the call only if OCC knows the AIs' difficulties, which it
  doesn't for a skirmish started without the menus, nor for some older saves. `CNC_Set_Difficulty` never comes after a
  load.
- A match with no AIs gives a count of 0. A mission makes no call, and neither does a
  skirmish started [without the menus](running-occ.md#straight-into-a-skirmish): test it from the lobby.

Leave `AiDifficulty` out if you copied the declarations from [The calls OCC
adds](../contract/occ-exports.md#declarations).

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#cnc_set_ai_difficulties).

## How it was verified
Read from OCC's code at 231df76b, whose tests cover the start, the restart and the load. OCC's test notes have three AIs
of Tiberian Factions' each playing at its own difficulty, also after a load and a restart. The code above has been built
into [Vanilla Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for
the `My_` functions, and played in OCC at 01af5ad1: a Medium and a Hard AI from the lobby came as 2 and 3.
