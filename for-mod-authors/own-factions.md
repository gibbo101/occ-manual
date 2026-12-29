---
title: "Factions of your own"
description: "How a mod's game DLL adds factions beside Red Alert's eight countries in OCC - the call OCC_Get_Factions with a small example that builds, which house number to give each and what it costs, how a faction gets its name, icon and look, where its row stands in the lobby, and what the log says of one left out."
tags: [OCC, mod authors, factions, ninth faction, OCC_Get_Factions, OccFaction, houses, HousesType, HOUSE_COUNT, HOUSE_GOOD, HOUSE_BAD, HOUSE_JP, LooksLike, lobby, DLL]
holds_for: OCC 4fc83142
status: working
unproven: ["a faction with another house number than 8 in a match", "a faction's own scene, crest, icon, voice or bars from the DLL or under its own name in Factions_Mod.xml", "an AI playing such a faction", "the example's DLL in a match"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Factions of your own

## When you need this
Your mod has a new side, and it should stand in the lobby beside the eight countries, without taking the place of one.

Your DLL lists its factions, up to 32, with one call. Each then has a row in the lobby, a name, an icon and a look of
its own. The player's pick of it is remembered, and it can be saved and loaded like any other.

**It takes a DLL.** The game itself has to know the faction by a number and give it its buildings and units, and a data
file can't do that. To give one of the eight countries another name and look, files are enough: [Your factions, text and
art in data](faction-data.md).

**In EA's client** the lobby has eight rows whatever your DLL lists. There a new side takes a country's row: [Adding a
faction](https://gibbo101.github.io/remastered-modding-field-manual/engine/adding-a-faction).

## An example to copy
This DLL adds the Raiders. They look and sound like Russia, build what the Soviets build, and have Nod's icon in the
lobby, which every install has. Save it as `my_factions.c` in `examples/dll-mod` of [OCC's
source](building-occ.md#get-the-source):

```cpp
#include "occ_mod.h"

#include <string.h>

enum { RAIDERS = 9 }; /* EA's HOUSE_BAD */

OCC_API uint32_t OCC_CALL OCC_Contract(uint32_t client_version)
{
    return OCC_CONTRACT;
}

OCC_API void OCC_CALL OCC_Get_Factions(OccFactions* factions)
{
    OccFaction* raiders = &factions->entries[factions->count++];
    occ_put_text(raiders->name, sizeof(raiders->name), "MyMod_Raiders");
    occ_put_text(raiders->looks_like, sizeof(raiders->looks_like), "Faction5"); /* Russia */
    raiders->house = RAIDERS;
}

OCC_API int32_t OCC_CALL OCC_Get_Faction_Data(int32_t house, const char* field, char* answer, int32_t room)
{
    if (house != RAIDERS) {
        return 0;
    }
    if (strcmp(field, OCC_FACTION_TITLE) == 0) {
        return occ_put_text(answer, room, "The Raiders");
    }
    if (strcmp(field, OCC_FACTION_TOOLTIP) == 0) {
        return occ_put_text(answer, room, "They come at night");
    }
    if (strcmp(field, OCC_FACTION_SMALL_ICON) == 0) {
        return occ_put_text(answer, room, "UI_Multiplayer_PlayerSlot_Faction_01.tga");
    }
    return 0;
}
```

Make a folder `My_Raiders` there with this `ccmod.json`, and an empty folder `Data` in it:

```json
{
    "name": "My Raiders",
    "description": "A faction beside the eight countries.",
    "author": "me",
    "load_order": 1,
    "version_high": 1,
    "version_low": 0,
    "game_type": "RA"
}
```

Then build it, with MinGW:

```bash
i686-w64-mingw32-gcc -O2 -s -shared -I../../include my_factions.c pass_on.c -o My_Raiders/Data/RedAlert.dll
```

`pass_on.c` hands EA's calls to the game's own DLL: [An example mod with a DLL](example-dll-mod.md) says more, and has
the line for Visual Studio. In a DLL built from EA's source, leave `pass_on.c` out and add the three calls.

Copy `My_Raiders` to `Documents\CnCRemastered\Mods\Red_Alert`, tick it on [Options > Mods](../playing/mods.md) and open
the lobby. The Raiders stand after Turkey.

## The three fields
| Field | |
|---|---|
| `name` | A name of your own: letters, digits and `_`, at most 63, starting with your mod's so that no two mods pick the same. Not `Random`, nor `Faction` alone or with a digit or `_` after it. Case doesn't count |
| `looks_like` | The country it is like wherever nothing else says: [`Faction3`, Spain, to `Faction10`, Turkey](faction-data.md#a-factions-look-dataxmlfactions_modxml) |
| `house` | The number your DLL gets for it, as `House` in `CNC_Set_Multiplayer_Data` |

**Never change the name.** The player's pick is kept under it. The number may change from one version of your mod to the
next.

**Always give the same list.** OCC asks as it starts, and again before each start, restart and load of a match with one
of these factions in it. If a picked one is gone by then, or has another number, the match doesn't start.

## Which number to give
| `house` | In EA's `HousesType` | What it costs in your DLL |
|---|---|---|
| 8, 9 | `HOUSE_GOOD`, `HOUSE_BAD` | Nothing: both are there, and no skirmish uses them. **Start with these** |
| 11 | `HOUSE_JP` | As little. But it belongs to neither side, so it builds nothing until your rules or code say what |
| 0 to 7 | A country's | Nothing, but the faction is [in that country's place](#in-the-place-of-a-country) |
| 20 to 31 | New ones after `HOUSE_MULTI8` | New house types and a higher `HOUSE_COUNT`, [below](#past-the-three-spare-houses) |

10 is `HOUSE_NEUTRAL` and 12 to 19 are the players' seats, so OCC takes neither.

**What a faction builds is your DLL's to say.** The number becomes the player's `ActLike`, as [a country's
does](https://gibbo101.github.io/remastered-modding-field-manual/engine/adding-a-faction). In EA's code 8 belongs to the
Allies and 9 to the Soviets: they build what `Owner=allies` and `Owner=soviet` give in the rules. `Owner` can also name
them alone, as `GoodGuy` and `BadGuy`, and 11 as `Special`.

`looks_like` is only the look. A faction with 8 that looks like Russia has a Soviet sidebar with Allied buildings in it.

### Past the three spare houses
For a fourth faction your DLL needs a new house type and a `HOUSE_COUNT` above 20. That costs two things:
- **Your mod's older saves no longer load,** as the arrays in a save get longer. OCC does nothing about it, so weigh it
  against taking a country's place.
- **EA's loops from `HOUSE_MULTI1` to `HOUSE_COUNT`** take every house after the first seat for a player's. Each has to
  stop at `HOUSE_MULTI8`. They are in `HOUSE.CPP`, in `LOGIC.CPP` and, as `maxhouse`, in `RADAR.CPP`.

8, 9 and 11 cost neither.

### In the place of a country
With a number from 0 to 7 the faction has that country's row, and a list can call it by either name. The same DLL then
also has it in EA's client, where it is that country's row.
- **Leave 2 and 3 to the USSR and England** if your mod keeps EA's missions. A Soviet mission looks like house 2 and an
  Allied one like house 3, unless your DLL [names another](faction-data.md#in-a-campaign-mission).
- **0, 1, 4 and 6** give their look to some of [the player's own missions](../playing/own-missions.md) in the same way.
- **The start markers on the map's picture** keep the country's, such as `UI_MAPSELECT_FACTION_03` for Spain.

## Its name, icon and look
**Give only what differs.** All else is as with the country in `looks_like`: scene, crest, icon, voice, radar, score
bars, tooltip, and whether it counts as Allied or Soviet where there are only those two looks. With no country named it
is like the one with its number, or like England, and the log says so.

**From your DLL,** as in the example: OCC asks [`OCC_Get_Faction_Data`](../contract/occ-exports.md#occ_get_faction_data)
for each field with the faction's number.

| You want | Field | Asked for |
|---|---|---|
| Its name, under the crest, on the classic sidebar and read aloud in the lobby | `ObjectNameTextID` | As OCC starts and as a match loads |
| Its icon in the lobby and the score screen | `SmallIconName` | As OCC starts |
| The tooltip of its row | `Tooltip` | As OCC starts |
| Its crest, match scene, radar pictures, message box and announcer lines | [The others](../contract/occ-exports.md#occ_get_faction_data) | As a match loads |
| Its bars on the score screen | `ScoreBarSet` | As a skirmish ends |

A name or tooltip is a text ID or plain words. Words that look like a text ID, with `TEXT_` in them and no space, never
show: without its text the country's name stands in.

**Or from a file,** so that artists need no build: an entry in [`Factions_Mod.xml`](../contract/factions-xml.md) under
the faction's own name. A DLL has to list that name first; an entry for one it doesn't list does nothing.

```xml
<ObjectTypeList>
    <ObjectTypeClass Name="MyMod_Raiders">
        <EncyclopediaComponent>
            <ObjectNameTextID>TEXT_MY_RAIDERS</ObjectNameTextID>
            <DefaultIcons>
                <SmallIconName>UI_Multiplayer_PlayerSlot_Faction_01.tga</SmallIconName>
            </DefaultIcons>
        </EncyclopediaComponent>
        <FactionComponent>
            <LooksLike>Faction5</LooksLike>
            <Tooltip>TEXT_MY_RAIDERS_TIP</Tooltip>
        </FactionComponent>
    </ObjectTypeClass>
</ObjectTypeList>
```

`TEXT_MY_RAIDERS` and the tip need their words in [a `.csv` of yours](faction-data.md#text-any-csv-under-data). What
the DLL answers comes before the file, and `looks_like` before `LooksLike`.

## Its row in the lobby
**Without any file** each stands after the last country, in your DLL's order, and before Random. Random can pick it too,
for the player and for the AIs, so your AI has to be able to play it.

**To put it elsewhere,** name it in your [`Pages_Mod.xml`](lobby-lists.md) like a country, under a heading if you like:

```xml
<?xml version="1.0"?>
<ModPages>
    <Lobby>
        <Factions Width="4" Rows="12">
            <Heading Text="THE OLD WAR"/>
            <Faction Name="Faction6"/>
            <Faction Name="Faction5"/>
            <Heading Text="THE NEW WAR"/>
            <Faction Name="MyMod_Raiders"/>
            <Faction Name="Random"/>
        </Factions>
    </Lobby>
</ModPages>
```

- **A faction that your list doesn't name** still gets its row, after the last faction in it. `Unlisted` keeps one off.
- **`Rows`** is how many rows the open list shows before it scrolls. The game's own list shows nine.
- **One with a country's number:** if its row is off, for want of a mod or by `Unlisted`, the country's row is off too.

**Without your mod** the lobby goes back to the country the player had before, and picks the faction again once it is
there.

## When something doesn't show
`occ_client.log` has one line for each faction that counts:

`factions: the mod's own MyMod_Raiders is house 9 and looks like Faction5`

| The log says | It means |
|---|---|
| `contract: … the game DLL none` | No `OCC_Contract`, so [no call of OCC's is made](../contract/occ-exports.md#the-header) |
| `factions: the game DLL's faction "…" is left out: a name is letters, digits and _ …` | A name that can't be used |
| `… is left out: no faction can have the number 12, only 0 to 9, 11 and 20 to 31` | A number that OCC doesn't take |
| `… is left out: there is one of that name already` | Two of one name. The first counts |
| `… is left out: MyMod_Raiders has the number 9 already` | Two with one number. The first counts |
| `contract: OCC_Get_Factions says it has more factions than there is room for …` | Only the first 32 count |
| `factions: the faction … looks like Faction6, as nothing says which country it looks like` | Neither the DLL nor a file names one. With `… is no country's` at its end, what they name isn't `Faction3` to `Faction10` |
| `factions: … the game has no faction …, so its entry does nothing` | `Factions_Mod.xml` has a name the DLL doesn't list |
| `mod pages: … it isn't Faction3 to Faction10, one of the game DLL's own, nor Random` | The same for a row in `Pages_Mod.xml` |
| `start failed: the game DLL no longer has the faction … as house …` | A picked faction was gone, or had another number, as the match was to start |

[`--check`](check-your-mod.md) never runs your DLL, so it can't know your factions' names. If the DLL has
`OCC_Get_Factions`, it lets any name pass that could be one, a misspelt one too.

## In a match, a save and a mission
- **A save** loads only with the DLL and the mods it was made with, [as every save does](../playing/saves.md), so its
  numbers hold. On the Load screen its row has the colour of the faction's side.
- **A mission** can have the look of one of your factions: answer the field `Faction` [with its
  name](faction-data.md#in-a-campaign-mission).
- **Marks and team colours** by house go by a player's seat, 12 to 19, in a skirmish, and not by the faction's number.

## How it was verified
Read from OCC's code and header at 4fc83142, whose tests cover the names, numbers, look, rows, the kept pick and the
lines above, and from EA's source for the houses. A DLL with two such factions, 8 and 9, was run in builds that led up
to that commit. Both stood in the lobby's list, one under a heading of its own and one, which the list didn't name,
after it, and the tooltip was the DLL's. The one with 8 was played: the match had the look of the country it named and
the name its DLL gave, also after a restart and in a save that was loaded. It gave no icon.

The example itself was built with the line above, its three calls were tried by themselves and gave the answers shown,
and OCC's check found no problems in the mod. It hasn't been played, and neither has a faction with 20 or more.
