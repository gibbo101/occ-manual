---
title: "The calls OCC adds"
description: "Exact reference for the fifteen functions a game DLL can export for OCC and the three requests it can take - the header to copy, signatures, struct layouts, when each is called, allowed values, and what OCC does with a wrong or missing answer."
tags: [OCC, contract, occ_mod.h, OCC_Contract, OCC_Get_Requests, OCC_Get_Pointer, OCC_Get_Marks, OCC_Get_Cell_Action, OCC_Get_Map_Tools, OCC_Get_Factions, OCC_Get_Faction_Data, OCC_Get_Data, OCC_Set_Setting, OCC_Set_AI_Levels, OCC_Get_Key_Commands, OCC_Handle_Command, OCC_Get_Add_On, OCC_Handle_Add_On_Request, CNC_Get_Extensions, exports]
holds_for: OCC e7befa54
status: built, only partly played
unproven: ["OCC_Get_Factions with another house than 8 in a match", "a mark that moves with an object or has a team colour", "OCC_Get_Cell_Action answering an order on a large map", "a DLL that lists more than one map tool"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The calls OCC adds

## When you need this
You write one of these functions in your DLL and need its exact form. For what each is good for, with an example, start
at [Instead of a patch](../for-mod-authors/instead-of-a-patch.md).

**Until OCC's public release the calls and their fields [may still change](rules.md).**

**You used one of these before under a name that starts with `CNC_`?** Go to [The old names](#the-old-names).

## The header
Everything is declared in one file, `occ_mod.h`, and you need nothing else of OCC's source. **To get it:**
1. Open the folder [where OCC is](../playing/reporting-problems.md#the-logs), and in it `source`. OCC's Workshop copy
   has its source there as a zip, such as `occ-d42c6b6a.zip`. A copy that someone built has none.
2. In the zip open the one folder, then `include`, and copy `occ_mod.h` beside your DLL's own source files.

It alone is under the MIT licence, so any mod may take it; leave the licence's text in it. It compiles as C and C++ and
needs only `<stdint.h>`.

```cpp
#include "occ_mod.h"

OCC_API uint32_t OCC_CALL OCC_Contract(uint32_t client_version)
{
    return OCC_CONTRACT;
}
```

**`OCC_Contract` comes first. Without it OCC makes none of the other calls.** A DLL has it once.

**In EA's source or Vanilla Conquer put the functions at the end of `DLLInterface.cpp`.** `DLLExportClass`, which finds
the player for you, is declared only there. `OCC_API` exports each under its plain name, so there is nothing to add to a
`.def` file.

**Your first call?** [Key commands](../for-mod-authors/key-commands.md#from-nothing-to-a-working-shiftc) goes from here
to a key that works, step by step, and says what to look for when it doesn't.

Then export the ones you want:

```cpp
OCC_API uint32_t OCC_CALL OCC_Get_Requests(void);
OCC_API void     OCC_CALL OCC_Set_AI_Levels(const OccAiLevels* levels);
OCC_API void     OCC_CALL OCC_Set_Setting(const char* section, const char* key, const char* value);
OCC_API void     OCC_CALL OCC_Get_Map_Tools(uint64_t player_id, OccMapTools* tools);
OCC_API void     OCC_CALL OCC_Get_Factions(OccFactions* factions);
OCC_API int32_t  OCC_CALL OCC_Get_Faction_Data(int32_t house, const char* field, char* answer, int32_t room);
OCC_API int32_t  OCC_CALL OCC_Get_Data(const char* name, int32_t from, char* answer, int32_t room);
OCC_API int32_t  OCC_CALL OCC_Get_Pointer(const OccHeld* held, int32_t cell_x, int32_t cell_y,
                                          const char* client_pointer, char* answer, int32_t room);
OCC_API int32_t  OCC_CALL OCC_Get_Cell_Action(uint64_t player_id, int32_t cell_x, int32_t cell_y);
OCC_API void     OCC_CALL OCC_Get_Marks(const OccHeld* held, OccMarks* marks);
OCC_API void     OCC_CALL OCC_Get_Key_Commands(OccKeyCommands* commands);
OCC_API int32_t  OCC_CALL OCC_Handle_Command(const OccCommand* command);
OCC_API int32_t  OCC_CALL OCC_Get_Add_On(const char* name, OccAddOn* add_on);
OCC_API int32_t  OCC_CALL OCC_Handle_Add_On_Request(const char* name, int32_t request);
```

You can also write the declarations by hand: [Without the header](#without-the-header).

## Rules for all of them
- **Each but `OCC_Contract` is optional.** OCC looks for it by its plain name as the DLL loads. EA's client never looks.
- **0 or an empty text means "nothing from me".** OCC then does what it does for a DLL without the call.
- **You write your answers into room that OCC gives you,** and never return a pointer. `occ_put_text(to, room, text)`
  in the header copies a text safely.
- **Texts are UTF-8 and end with a 0** inside their field. One without is cut there, and the log says which. Only
  [`OCC_Get_Data`](#occ_get_data)'s goes by its length.
- **A struct starts with `size`,** the bytes OCC gave it. OCC has set the rest of one you fill to 0. Fill no more
  entries of a list than `OCC_ROOM(list)`, and leave the `spare` fields 0.
- **What OCC passes in lasts only for the call.** Copy what you keep.
- **Cells count from the whole map's corner,** in all of OCC's own calls: `XY_Cell(cell_x, cell_y)` is the cell. EA's
  own requests keep [EA's frames](#three-frames).
- **`player_id`** is the one in EA's own calls. `DLLExportClass::Set_Player_Context(player_id)` followed by `PlayerPtr`
  works in a skirmish and in a mission. Switching to that player so is fine in a call that may not change the match.
- **Calls never overlap, and one thread makes them all** in a copy of your DLL, the one that loaded it. Each has [a time
  limit](how-occ-calls-your-dll.md#where-your-dll-runs).

| | Called | May it change the match? |
|---|---|---|
| `OCC_Contract` | Once for each loaded copy of your DLL, before everything of EA's | No |
| `OCC_Get_Requests`, `OCC_Get_Map_Tools` | After each start, restart and load | No |
| `OCC_Set_Setting` | At each start, restart and load, before `CNC_Init`. Once for each setting on your mod's page | It sets the match up |
| `OCC_Set_AI_Levels` | As a skirmish starts or restarts, and right after a save of one is loaded | It sets the match up |
| `OCC_Get_Factions` | Once as OCC starts, and again at each start, restart and load of a match with one of your own factions in it | No |
| `OCC_Get_Faction_Data` | As a match loads, and as a skirmish ends. As OCC starts, the three fields the lobby shows. A field can be asked for more than once | No |
| `OCC_Get_Data` | Once as OCC starts, for each of seven files. Again for the next part of a long text | No |
| `OCC_Get_Pointer` | Each frame, but [not during a tick](how-occ-calls-your-dll.md#while-a-tick-runs), with the pointer over the playable map, or over the radar with something selected, aimed or in a mode. Not over the radar while a selection box is dragged. Not while a building is being placed, the view scrolls at the edge or by dragging, the pointer is on a list or the message bar, or the match is held or over | No |
| `OCC_Get_Cell_Action` | The same, where the playable area has more than 16,384 cells and something is selected, over ground or an object the shroud hides | No |
| `OCC_Get_Marks` | After each tick, and in between when what the player holds changes | No |
| `OCC_Get_Key_Commands` | As a match begins, from a start, a restart or a save, but not at a load into the match being played. Also as the Bindings page opens on the main menu | No |
| `OCC_Handle_Command` | At a press of one of your keys, between two ticks | Yes, it is an order |
| The three requests | When the player acts | Yes, they are orders |
| `OCC_Get_Add_On`, `OCC_Handle_Add_On_Request` | At the main menu and its screens, never during a match | There is none |

**"No" means:** change nothing that a save or the match's rules depend on, and draw no random number. These calls come
at moments, and in numbers, that differ from one PC to the next. Always give the same answer to the same question.

**At the main menu the calls come in a copy of your DLL that never plays.** It has had `CNC_Add_Mod_Path` for each mod,
and neither `CNC_Init` nor anything else.

**As OCC starts,** `OCC_Get_Factions`, `OCC_Get_Data` and the lobby's fields come right after `OCC_Contract`, before
even `CNC_Add_Mod_Path`, and no setting has been told yet. So answer them from your code, and not from a file of your
mod's.

## Three frames
| Where | Counts from | To a cell in your DLL |
|---|---|---|
| Every call and struct of OCC's | The whole map's corner | It is the cell: `XY_Cell(cell_x, cell_y)` |
| EA's place request for a building | The playable area's corner, less one cell where there is one | As EA's `Place` does: add `Map.MapCellX`, less 1 if that is above 0; the same for Y |
| `CNC_Handle_SuperWeapon_Request`, for aims and map tools | The playable area's corner, in pixels, 24 to a cell | `Coord_Cell(Map.Pixel_To_Coord(x1, y1))` |

## OCC_Contract
Return `OCC_CONTRACT`, the number of the header you built with, which is 1 today. With 0 it is as if you had no such
call. `client_version` is OCC's number.
- **The number goes up by one with each addition,** and the header names the number beside what was added.
- **A DLL built for a later number still runs.** The log says that this OCC is older than the mod expects.
- **The call also tells your DLL that OCC runs it,** and not EA's client.

## OCC_Get_Requests
Returns the sum of the bits for the requests you answer. Without the call, OCC sends none of them.

| Bit | In the header | Comes as |
|---|---|---|
| `0x1` | `OCC_REQUEST_DEPLOY_SELECTED` | `CNC_Handle_Unit_Request(0x100, player_id)`, at the deploy key |
| `0x2` | `OCC_REQUEST_CAMERA_TO_CONSTRUCTION_YARD` | `CNC_Handle_Unit_Request(0x101, player_id)`, at the camera key |
| `0x4` | `OCC_REQUEST_SPECIAL_CLICKS` | `CNC_Handle_Sidebar_Request(0x200, player_id, buildable_type, buildable_id, cell_x, cell_y)`, at a left click on a superweapon's cameo |

The numbers are `OCC_UNIT_DEPLOY_SELECTED`, `OCC_UNIT_CAMERA_TO_CONSTRUCTION_YARD` and `OCC_SIDEBAR_CLICK_SPECIAL` in
the header. OCC keeps `0x100` to `0x1FF` for unit requests and `0x200` to `0x2FF` for sidebar requests, so give a number
of your own a place outside those.

**Deploy:** without the bit, OCC asks for each selected unit's action on itself and clicks those that answer `self`.

**Camera:** answer with EA's `CALLBACK_EVENT_CENTER_CAMERA`. Without the bit the key does nothing.

**Special clicks** come whether the weapon is ready or not. The type and ID are the sidebar entry's; ignore the cell.
- OCC starts no aim. To start one, send EA's `CALLBACK_EVENT_SPECIAL_WEAPON_TARGETTING` once the weapon is ready.
- A right click on the cameo sends nothing. A build key on it counts as a click.
- **Whenever an aim ends, OCC sends EA's cancel-place request** with the weapon's type and ID: when the player gives it
  up, and also right after the place request when they fire. So it doesn't mean that they backed out.
- **An aim you start during another weapon's** gives that one up, with the same cancel-place request. Start one for the
  weapon already being aimed, and nothing is sent.
- OCC then no longer says "insufficient power" at a click on a weapon that waits for power.
- Without the bit, OCC aims every ready superweapon itself.

## OccHeld
What the player holds on the pointer. `OCC_Get_Pointer` and `OCC_Get_Marks` are given it, so your DLL needs to remember
nothing, and shouldn't.

| `kind` | `buildable_type`, `buildable_id` | `cell_x`, `cell_y` |
|---|---|---|
| 0, nothing | -1, -1 | -1, -1 |
| 1, a building to place | The sidebar entry's | The top left cell of its placement grid, or -1, -1 off the map. The building may leave that cell free |
| 2, a superweapon being aimed | The sidebar entry's | -1, -1 |
| 3, [a map tool](#occ_get_map_tools) | The tool's | -1, -1 |

`player_id` is whose pointer it is. `OCC_Get_Pointer` never gets kind 1, as it isn't asked while a building is placed.

## OCC_Get_Pointer
| | |
|---|---|
| `client_pointer` | The pointer OCC would show: an aim's or a mode's, else the action's. Never null |
| Answer | A name in `MOUSEPOINTERS.XML`, the game's or any mod's, in the same case |
| Returns | 1 with a name, 0 to keep OCC's |
| Longest | 127 characters |
| An unknown name | OCC's own pointer shows |
| In the log | `pointer from the DLL:`, each time the answer changes; `none` for a 0 |

## OCC_Get_Marks
A mark is a picture on the map that only this player sees, always under the shroud. Fill `marks->entries` and
`marks->count`; there is room for 512 today. What you list is drawn until the next call.

| Field | |
|---|---|
| `tile` | A tile's name in a tileset, such as one of [your own](../for-mod-authors/faction-data.md#art-dataxmltilesets_modxml), at most 31 characters. A name no tileset has shows as a labelled box |
| `frame` | Its frame |
| `x`, `y` | The mark's middle, 24 to a cell |
| `width`, `height` | The size of the art's whole canvas, 24 to a cell. Both 0: the art's own size, 128 pixels to a cell. Give the size of art over 16 cells across, or it may show late or not at all |
| `layer` | 0 on the ground: over the placement grid, under every object but the ore mine. 1 over what stands on the ground, under aircraft. 2 over every object and beam, under the health bars |
| `object_type`, `object_id` | An object the mark moves along with, by its type and ID in EA's object list. Type 0 for none. Give `x` and `y` for where the object is as of the last tick |
| `flags`, `house` | Flag 1 draws it in the team colour of `house`, which is EA's number: 12 to 19 for a skirmish's players |

OCC asks for a mark's art 8 cells before the mark comes into view, and draws the mark while any of its art is in it. One
without a size counts as 16 cells across for this.

A mark with an unknown layer or an impossible frame is left out, and the log says so.

## OCC_Get_Cell_Action
Returns EA's `DllActionTypeEnum` value for the ground of that cell, 0 to 16, as your player info would hold it. Any
other number counts as 0, none. On an object, OCC uses the object's own action and doesn't ask. Without the call the
plain pointer shows, and orders still work.

## OCC_Get_Map_Tools
Fill `tools->entries` and `tools->count`. There is room for 8.

| Field | |
|---|---|
| `buildable_type`, `buildable_id` | A pair that is no building and no superweapon. EA's code fires a real one for the type `RTTI_SPECIAL`. They come back in EA's `CNC_Handle_SuperWeapon_Request`, with the point clicked on the map, or on the radar unless the player has orders on the right button |
| `text_id` | The tooltip's text ID |
| `icon` | A texture name without its state. OCC adds `_ON`, `_HOVER`, `_PRESSED` or `_OFF`. Not used for a button that your match scene places |
| `pointer` | The pointer in the mode; `OCC_Get_Pointer` gets it as `client_pointer` |
| `flags` | 1, `OCC_MAP_TOOL_NEEDS_BUILDING`: enabled only while Sell is |

Each text is at most 63 characters. Your DLL isn't told when a mode starts or ends, but [`OccHeld`](#occheld) says when
one is on. A mode stays on after a click. It ends:
- at a second click on its button, or a click on another button's;
- at a right click on the map;
- when the player starts to place, aim, repair, sell or set a beacon;
- at a restart or a load;
- with the flag, at the next click once Sell is off. You don't get that click.

**Give the same tools all through a match,** as OCC picks their art and the sidebar at its start.

## OCC_Set_Setting
One call for each setting on the [settings page](../for-mod-authors/settings-page.md) of your DLL's mod. How to use it:
[Data and settings from your DLL](../for-mod-authors/data-from-your-dll.md#be-told-the-players-settings).

| | |
|---|---|
| `section`, `key` | The setting's `Section` and `Key` in `Pages_Mod.xml`. Of two settings with one pair, in any case of letters, only the first on the page is told |
| `value` | The `Value` of the choice as it is then. A setting on its default comes too, and one that can't be used now comes with its default |

- **After `CNC_Add_Mod_Path` and before `CNC_Init`,** on every copy of your DLL that plays, for a skirmish and a mission
  alike.
- **Your DLL's mod is the one whose `Data` folder it is in.** A DLL from anywhere else is told nothing.

## OCC_Set_AI_Levels
`levels->count` entries, one per AI, each with a `player_id` and a `level`: 1 Easy, 2 Normal, 3 Hard, or 0 where OCC
doesn't know. **These aren't EA's `DiffType` numbers**, where `DIFF_EASY` makes a house stronger: [turn them
round](../for-mod-authors/ai-difficulty.md).

| `levels->when` | The call comes |
|---|---|
| 0, `OCC_LEVELS_AT_START` | After a match's start or restart, and before `CNC_Set_Difficulty` |
| 1, `OCC_LEVELS_AFTER_LOAD` | Right after `CNC_Save_Load` has loaded a save. **No `CNC_Set_Difficulty` follows,** so apply the difficulties at once |

- **0 for an AI** means as much as no call for it: at a start find its difficulty your own way, after a load keep what
  the save holds. A skirmish started without the lobby has only such ones.
- **0 entries** for a skirmish without AIs. **No call** for a mission.
- **After a load** OCC gives what it noted with the save, or for a save of EA's client what it reads there. A save with
  neither gives 0 for each AI, so keep the difficulty in your save too.

## OCC_Get_Factions
Fill `factions->entries` and `factions->count`, with room for 32 today. An example, and what each number costs, are on
[Factions of your own](../for-mod-authors/own-factions.md).

| Field | |
|---|---|
| `name` | A name of your own: letters, digits and `_`, at most 63, starting with your mod's. Not `Random`, nor `Faction` alone or with a digit or `_` after it. Never change it |
| `looks_like` | `Faction3` to `Faction10`, the country it is like wherever nothing else says. Without one, what [`LooksLike`](factions-xml.md#the-fields) in a file names, then the country with its number, then England |
| `house` | 0 to 9, 11, or 20 to 31. `CNC_Set_Multiplayer_Data` gets it as `House`. With 0 to 7 it stands in that country's place |

The first of two with one name or one number counts. One that can't be used is left out, and the log says why.

**Give the same list every time.** If the copy that is to play lacks a faction that was picked, or has it under another
number, the match doesn't start.

## OCC_Get_Faction_Data
`house` is EA's number for a house, 0 for Spain to 7 for Turkey, and up to 11 for some fields, or the number of [a
faction of your own](#occ_get_factions). `field` is one of:

| `field` | `house` | Answer |
|---|---|---|
| `Faction` | The player's house in a mission, 0 to 9 or your own | `Faction3` to `Faction10`, or a faction of your own by its name: whose look the mission has |
| `SceneName` | The faction whose look the match has, 0 to 7 or your own. In a mission that is the one you gave for `Faction`, else 3 (England) or 2 (Russia), or in the player's own missions [the map's](../for-mod-authors/faction-data.md#in-a-campaign-mission) | The match scene, such as `Art/GUI/MY_Tactical.bui` |
| `LargeIconName`, `ObjectNameTextID`, `RadarOnSheet`, `RadarStaticSheet` | The same | As in [`Factions_Mod.xml`](factions-xml.md) |
| `DialogBox` | The same | The scene of the match's message boxes, such as `MyMod/MyBox` |
| `SFXMap.` and a line's code, such as `SFXMap.MISNLST1` | The same, once for each of [the nine codes](factions-xml.md#the-fields) | A sound event |
| `SmallIconName`, `ObjectNameTextID`, `Tooltip` | Each of 0 to 7 and your own, as OCC starts | What the lobby shows. A name or tooltip is a text ID, or plain words that don't start with `TEXT_` |
| `UnitTeamColor`, `StructureTeamColor` | Each house, 0 to 11. In a skirmish the players' colours stay the lobby's | A colour's name in `CNCRATEAMCOLORS.XML`. One that isn't there leaves the game's. Asked for as a match starts or restarts, not at a load within it |
| `ScoreBarSet` | Each of 0 to 7 and your own | An art set in `GUITEXTURESETS.XML` |

The header has a name for each, such as `OCC_FACTION_SCENE`. Write the value to `answer`, of `room` bytes, and return 1.
The room is 260 bytes today, and a longer text is cut. Return 0 for any other field, as more may come. Your answer comes
before every `Factions_Mod.xml`. Two things come before yours: a scene picked on a [settings
page](../for-mod-authors/settings-page.md), and the team colours that a [campaign's
look](../for-mod-authors/campaign-mod.md#look) gives. One it leaves out is still yours.

## OCC_Get_Data
The text of one of OCC's own data files, in place of the one in your DLL's mod. An example is on [Data and settings from
your DLL](../for-mod-authors/data-from-your-dll.md).

| | |
|---|---|
| `name` | `Pages_Mod.xml`, `Factions_Mod.xml`, `Campaigns_Mod.xml`, `Tilesets_Mod.xml`, `MapFades_Mod.xml`, `WeaponPointers_Mod.xml` or `changelog.txt` |
| `from` | The first byte wanted, 0 at first |
| `answer`, `room` | Where to write the text from that byte on, as much as fits, with no 0 after it. The room is 16 KB today |
| Returns | The whole text's length in bytes, the same each time, or 0 to leave it to the file. 1,048,576 at most |

`occ_put_data(answer, room, text, from)` in the header does all of that for a text that ends with a 0. What breaks a
rule above, or isn't sound XML under a name that ends in `.xml`, isn't taken: the log says why, and the file counts.
Return 0 for any other name, as more may come.

## OCC_Get_Key_Commands
Fill `commands->entries` and `commands->count`, with room for 256 today. What each command does for the player is on
[Key commands](../for-mod-authors/key-commands.md).

| Field | |
|---|---|
| `id` | What the player's keys for your mod are kept under: letters, digits and `_`, at most 63. Never change it. Without one it is the mod's folder |
| `title` | Your mod's name for the Bindings page, plain or a text ID. Without one, the `name` in `ccmod.json` |
| `entries[].name` | A name of your own: letters, digits and `_`, at most 63. Never change it. Or a command of the game's, which start with `COMMAND_` or `GAME_COMMAND_` |
| `entries[].text` | Its words on the page, plain or a text ID. Without any, its name |
| `entries[].group` | [The page's group](../for-mod-authors/key-commands.md#where-a-command-stands) it stands in; empty for your own |
| `entries[].key` | The key it starts with, by Windows' virtual-key code; 0 for none |
| `entries[].flags` | 1 Shift, 2 Ctrl, 4 Alt held with it. 8, `OCC_KEY_TAKE`: take the key even if a command of the game's has it |

For a command of the game's only `key` and the first three flags count, and it always takes the key.

**Your own commands need `OCC_Handle_Command` too.** Without it they are left out, and only the keys for the game's
commands count.

## OCC_Handle_Command
Return 1 for a command you know, else 0. Each press gives one call, however long the key is held. None comes while a
menu is open or once the match is decided.

| Field | |
|---|---|
| `name` | As you gave it |
| `player_id` | Who pressed the key. Act for this player |
| `cell_x`, `cell_y` | The cell under the pointer, or -1, -1 off the map |

It is an order, so it may change the match. Read no keyboard, mouse or file in it.

## OCC_Get_Add_On
Asked of an add-on that your `Pages_Mod.xml` lists with [`MadeBy="GameDLL"`](pages-xml.md#add-ons). `name` is its
`Name`. Fill `add_on` and return 1. Return 0 for a name you don't know, and it isn't listed.

| `state` | Meaning |
|---|---|
| 0, missing | What it is made from isn't there |
| 1, off | It can be made, or is made and switched off |
| 2, working | Being made or switched |
| 3, on | Made, and used from OCC's next start |

- **Any other number** counts as 0.
- **`status`** is the line about it in its row, and **`find`** the words on a button shown while it is missing, or empty
  for no button. Each is a text ID or plain words, of at most 255 and 63 characters.
- **It comes several times a second** while the add-ons are shown, and also for [the
  notice](../for-mod-authors/add-ons.md#the-button-and-the-notice).

## OCC_Handle_Add_On_Request
Return 0 if you couldn't start on it, else anything else.

| `request` | Asks you to |
|---|---|
| 0, turn on | Make it, if it isn't made yet, and switch it on |
| 1, turn off | Switch it off |
| 2, find | Let the player show you what it needs, after a click on `find`'s button |
| 3, cancel | Stop the work under way, soon |
| 4, look again | Look again for what it needs. Not sent for one that is on or working |

- **Return at once from both calls.** The work goes on a thread of your own that [holds a reference to your
  DLL](../for-mod-authors/add-ons.md#an-add-on-your-dll-makes), with the state at working from the first moment.
- **Before a match** each add-on you were sent a request for gets a cancel. OCC waits up to 10 seconds for your work to
  stop, else it is cut off there. A turn on or off that was stopped is asked for again back at the menu.
- **As OCC closes** it sends the same cancel and waits up to 2 seconds.
- **An add-on that is on stays on without its source** unless you say otherwise. If yours needs the source to work,
  answer missing.

## Without the header
What a compiler has to be told:
- **Export the plain name,** `OCC_Contract` and not `_OCC_Contract` or a C++ name: `extern "C"` with
  `__declspec(dllexport)`, or a `.def` file. The calling convention is `__cdecl`.
- **Numbers are 4 bytes,** and `player_id` 8. The number in brackets is a text's room.

| Struct | Size | Where each field starts |
|---|---|---|
| `OccAiLevel` | 16 | `player_id` 0, `level` 8, spare 12 |
| `OccAiLevels` | 144 | `size` 0, `count` 4, `when` 8, spare 12, `entries` 16 (8 of them) |
| `OccMapTool` | 224 | `buildable_type` 0, `buildable_id` 4, `text_id` 8 (64), `icon` 72 (64), `pointer` 136 (64), `flags` 200, spare 204 |
| `OccMapTools` | 1800 | `size` 0, `count` 4, `entries` 8 (8 of them) |
| `OccFaction` | 128 | `name` 0 (64), `looks_like` 64 (32), `house` 96, spare 100 |
| `OccFactions` | 4104 | `size` 0, `count` 4, `entries` 8 (32 of them) |
| `OccHeld` | 32 | `size` 0, `kind` 4, `player_id` 8, `buildable_type` 16, `buildable_id` 20, `cell_x` 24, `cell_y` 28 |
| `OccMark` | 80 | `tile` 0 (32), `frame` 32, `x` 36, `y` 40, `width` 44, `height` 48, `layer` 52, `object_type` 56, `object_id` 60, `flags` 64, `house` 68, spare 72 |
| `OccMarks` | 40968 | `size` 0, `count` 4, `entries` 8 (512 of them) |
| `OccAddOn` | 328 | `size` 0, `state` 4, `status` 8 (256), `find` 264 (64) |
| `OccKeyCommand` | 256 | `name` 0 (64), `text` 64 (128), `group` 192 (32), `key` 224, `flags` 228, spare 232 |
| `OccKeyCommands` | 65736 | `size` 0, `count` 4, `id` 8 (64), `title` 72 (128), `entries` 200 (256 of them) |
| `OccCommand` | 88 | `size` 0, `cell_x` 4, `cell_y` 8, spare 12, `player_id` 16, `name` 24 (64) |

## The old names
Older versions of OCC had eight of these calls under names that start with `CNC_`. **OCC no longer calls them.** A mod
that has only those plays as in EA's client, without an error for the player.

| Was | Is now | What else changed |
|---|---|---|
| `CNC_Get_Extensions` | `OCC_Get_Requests` | Bit `0x8` is gone. The superweapon click comes as `0x200`, not `0x100` |
| `CNC_Get_Pointer` | `OCC_Get_Pointer` | Gets `OccHeld` in place of the player, and writes its answer |
| `CNC_Get_Cell_Action` | `OCC_Get_Cell_Action` | Nothing |
| `CNC_Get_Map_Tools` | `OCC_Get_Map_Tools` | Fills one struct with a count; an entry has 224 bytes, not 204. Asked again after a restart or a load |
| `CNC_Get_Faction_Data` | `OCC_Get_Faction_Data` | Writes its answer |
| `CNC_Set_AI_Difficulties` | `OCC_Set_AI_Levels` | One struct; an entry has 16 bytes, not 12. Says whether it is a start or a load, and comes with 0 where the difficulty isn't known |
| `CNC_Get_Add_On` | `OCC_Get_Add_On` | The struct starts with its size |
| `CNC_Handle_Add_On_Request` | `OCC_Handle_Add_On_Request` | Nothing |
| Cursor reports, request `0x101` through `CNC_Handle_Sidebar_Request` | `OccHeld`, in `OCC_Get_Pointer` and `OCC_Get_Marks` | Draw what you drew for them as marks |

To change over: copy the header, export `OCC_Contract`, rename the calls and give them the header's forms. The log and
[`--check`](../for-mod-authors/check-your-mod.md) name each old call your DLL still has. EA's own `CNC_` calls keep
their names.

## In the log
| `occ_client.log` says | It means |
|---|---|
| `contract: OCC has contract 1, the game DLL 1` | Your calls are used |
| `contract: … the game DLL none: … won't be called` | Calls were found, but no `OCC_Contract` |
| `contract: … CNC_… is now OCC_…` | An old name was found |
| `contract: before a match, …` | The same, for the copy at the main menu |
| `contract:` and anything else | Something wrong in an answer, such as a text without its 0 or a list that is too long. Each is said once |
| `special clicks: the DLL's` | Bit `0x4` was seen |
| `marks: the DLL's are drawn` | `OCC_Get_Marks` was found |
| `map tool:` | A tool you listed, one line each. `map buttons:` says whether your scene's buttons or OCC's row are used |
| `key: request 256 of the mod's`, or `257` | The deploy or camera key was sent to you |
| `sidebar request 512` | A click on a superweapon was sent to you |
| `contract: … doesn't know the command …` | You returned 0 from `OCC_Handle_Command` for a command you listed |
| `keys:` | What was wrong with a key command, and which key each lost |
| `key: DropSmoke at cell 40,52` | Your own command of that name was sent to you |
| `factions: the mod's own … is house … and looks like …` | A faction you listed that counts |
| `factions: the game DLL's faction … is left out:` | One that can't be used, and [why](../for-mod-authors/own-factions.md#when-something-doesnt-show) |
| `factions: the game DLL gives` | An answer of `OCC_Get_Faction_Data` |
| `data: the game DLL's …` | A text from `OCC_Get_Data`: whether it is read, or [why not](../for-mod-authors/data-from-your-dll.md#when-something-doesnt-show) |
| `settings: … told to the game DLL` | How many settings `OCC_Set_Setting` was told |
| `mods: asked the game DLL to … its add-on` | A request was sent, and whether you could start on it. A look again isn't logged |

## What could affect these later
OCC plays Red Alert, without multiplayer, with 32-bit game DLLs today. If that changes:
- **64-bit game DLLs:** no struct holds a pointer, and each keeps its layout.
- **Multiplayer in step:** every "No" in the table above becomes strict, as a match would go out of step on one player's
  PC. The orders would have to be sent to all.
- **Tiberian Dawn:** the houses, fields and actions here are Red Alert's.

None of the three is promised.

## How it was verified
Read from OCC's code and header at 4fc83142, the thread, the time limits and the add-ons' last seconds at 922f2634, the
text of a changelog at b37ce1ff, the pointer's call during a selection box at e7befa54, what is asked at a restart at
05f7dcf7, and where the header lies in the zip at f7bc9250. The header checks each struct's size as it is compiled, and
OCC's tests cover the calls, their limits, the marks, the key commands and the lines in the log. Before the calls had
these names and forms, deploy, camera, the map tools, the pointer, the AIs' difficulties and the add-ons were each used
in OCC. For this manual the declarations and the sizes and places in the table were compiled against the header. In the
new form marks, the pointer, key commands and the AIs' difficulties have been played so far, also after a restart and a
load, and so have a faction of a DLL's own as house 8, a `Pages_Mod.xml` and a `changelog.txt` from the DLL and its
settings. No mark that moves with an object or has a team colour has been seen in a match.
