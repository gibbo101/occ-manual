---
title: "The calls OCC adds"
description: "Exact reference for the eight functions a game DLL can export for OCC, and the four requests it can take - signatures, struct sizes, when each is called, who owns the memory, allowed values and what OCC does with a wrong or missing answer."
tags: [OCC, contract, CNC_Get_Extensions, CNC_Get_Pointer, CNC_Get_Cell_Action, CNC_Get_Map_Tools, CNC_Get_Faction_Data, CNC_Set_AI_Difficulties, CNC_Get_Add_On, CNC_Handle_Add_On_Request, exports]
holds_for: OCC d42c6b6a
status: will change before release
unproven: ["CNC_Get_Cell_Action answering an order on a large map", "a DLL that lists more than one map tool", "a finished DLL that makes an add-on"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The calls OCC adds

## When you need this
You write one of these functions in your DLL and need its exact form. For what each is good for, with an example, start
at [Instead of a patch](../for-mod-authors/instead-of-a-patch.md).

**This will change before OCC's release, the calls' names included.** What is below is what OCC does today. There is no
header to include and no version number to ask for; copy the declarations, and expect to change them once.

## Declarations
```cpp
#include <stdint.h>

#define OCC_CALL extern "C" __declspec(dllexport)

// Bits for CNC_Get_Extensions
enum {
    OCC_DEPLOY_SELECTED = 0x1,
    OCC_CAMERA_TO_YARD  = 0x2,
    OCC_SPECIAL_CLICKS  = 0x4,
    OCC_CURSOR_REPORTS  = 0x8
};

// Requests that come through EA's own functions
enum {
    OCC_UNIT_DEPLOY_SELECTED   = 0x100, // CNC_Handle_Unit_Request
    OCC_UNIT_CAMERA_TO_YARD    = 0x101, // CNC_Handle_Unit_Request
    OCC_SIDEBAR_SPECIAL_CLICK  = 0x100, // CNC_Handle_Sidebar_Request
    OCC_SIDEBAR_CURSOR_REPORT  = 0x101  // CNC_Handle_Sidebar_Request
};

#pragma pack(push, 1)
struct MapToolEntry {
    int32_t  buildable_type;
    int32_t  buildable_id;
    char     text_id[64];
    char     icon[64];
    char     pointer[64];
    uint32_t flags;
};
struct AiDifficulty {
    uint64_t player_id;
    int32_t  difficulty;
};
struct AddOnReport {
    int32_t  state;
    char     status[256];
    char     find[64];
};
#pragma pack(pop)

static_assert(sizeof(MapToolEntry) == 204, "OCC reads this layout");
static_assert(sizeof(AiDifficulty) == 12, "OCC fills this layout");
static_assert(sizeof(AddOnReport) == 324, "OCC reads this layout");

OCC_CALL uint32_t    __cdecl CNC_Get_Extensions(void);
OCC_CALL const char* __cdecl CNC_Get_Pointer(uint64_t player_id, int cell_x, int cell_y, const char* client_pointer);
OCC_CALL int         __cdecl CNC_Get_Cell_Action(uint64_t player_id, int cell_x, int cell_y);
OCC_CALL int         __cdecl CNC_Get_Map_Tools(uint64_t player_id, MapToolEntry* tools, int room);
OCC_CALL void        __cdecl CNC_Set_AI_Difficulties(const AiDifficulty* ais, int count);
OCC_CALL const char* __cdecl CNC_Get_Faction_Data(int country, const char* field);
OCC_CALL int         __cdecl CNC_Get_Add_On(const char* name, AddOnReport* report);
OCC_CALL int         __cdecl CNC_Handle_Add_On_Request(const char* name, int32_t request);
```

The names of the constants are this manual's. The numbers, the functions' names and the layouts are OCC's.

## Rules for all of them
- **Each is optional.** OCC looks for it by its plain name, `CNC_Get_Pointer`, as the DLL loads. EA's client never
  looks.
- **`player_id`** is the one in EA's own calls. In a skirmish it is from `CNC_Set_Multiplayer_Data`'s list; a mission
  has no such list. `DLLExportClass::Set_Player_Context(player_id)` followed by `PlayerPtr` works in both.
- **Cells and points** come in three frames: [below](#three-frames).
- **Text your DLL returns** stays yours. OCC copies it at once, so it needs to last only until the next call. Null and
  an empty string both mean "nothing from me".
- **Text and arrays OCC passes in** last only for the call. Copy what you keep.
- **Calls never overlap, but they don't all come on one thread.** Loading, starting or restarting a match, and loading a
  save from the main menu, usually happen on a loading thread, with the first `CNC_Get_Faction_Data` calls. Ticks and
  all that comes during play, a load into the match being played included, are on the main one. So keep nothing that
  belongs to one thread.
- **Set nothing up in these calls.** A restart, or a save loaded into the match being played, puts a [fresh copy of your
  DLL](how-occ-calls-your-dll.md#loading-a-save) in place, but of the calls for a match only
  `CNC_Set_AI_Difficulties` and those made during play come again.

| | Called | May it change the match? |
|---|---|---|
| `CNC_Get_Extensions` | As a match starts, and at the deploy and camera keys. Not after a restart or a load into the match being played | No |
| `CNC_Get_Pointer` | Each frame with the pointer over the playable map, or over the radar with something selected, aimed or in a mode. Not while a building is being placed, the view scrolls at the edge or by dragging, the pointer is on a list or the message bar, or the match is held or over | No |
| `CNC_Get_Cell_Action` | The same, where the playable area has more than 16,384 cells and something is selected, over ground or an object the shroud hides | No |
| `CNC_Get_Map_Tools` | Once, as a match starts. Not after a restart or a load into the match being played | No |
| `CNC_Set_AI_Difficulties` | As a skirmish starts or restarts, and after a save of one is loaded | It sets the match up |
| `CNC_Get_Faction_Data` | As a match loads, and as a skirmish ends. A field can be asked for more than once, so always answer the same | No |
| The deploy and camera requests, special clicks | When the player acts | Yes, they are orders |
| Cursor reports | Each frame in which one changes | No |
| `CNC_Get_Add_On`, `CNC_Handle_Add_On_Request` | At the main menu and its screens, never during a match | There is none: they come in a copy of your DLL that never plays |

"No" means no change to anything a save or the match's rules depend on, and no random number drawn. These calls come at
moments that differ from one PC to the next.

## Three frames
| Where | Counts from | To a cell in your DLL |
|---|---|---|
| `CNC_Get_Pointer`, `CNC_Get_Cell_Action` | The whole map's corner | It is the cell: `XY_Cell(cell_x, cell_y)` |
| A cursor report, and EA's place request for a building | The playable area's corner, less one cell where there is one | As EA's `Place` does: add `Map.MapCellX`, less 1 if that is above 0; the same for Y |
| `CNC_Handle_SuperWeapon_Request`, for aims and map tools | The playable area's corner, in pixels, 24 to a cell | `Coord_Cell(Map.Pixel_To_Coord(x1, y1))` |

## CNC_Get_Extensions
Returns the sum of the bits for the requests you answer. Always return the same. Bits that OCC doesn't know are ignored.
Without the export, OCC sends none of the four requests.

### Bit 0x1: deploy what is selected
`CNC_Handle_Unit_Request(0x100, player_id)`, at the deploy key. Without the bit, OCC asks for each selected unit's
action on itself and clicks those that answer `self`.

### Bit 0x2: camera to the construction yard
`CNC_Handle_Unit_Request(0x101, player_id)`, at the camera key. Answer with EA's `CALLBACK_EVENT_CENTER_CAMERA`. Without
the bit the key does nothing.

### Bit 0x4: special clicks
`CNC_Handle_Sidebar_Request(0x100, player_id, buildable_type, buildable_id, cell_x, cell_y)`, at a left click on a
superweapon's cameo, ready or not. The type and ID are the sidebar entry's; ignore the cell.
- OCC starts no aim. To start one, send EA's `CALLBACK_EVENT_SPECIAL_WEAPON_TARGETTING` once the weapon is ready.
- A right click on the cameo sends nothing.
- **Whenever an aim ends, OCC sends EA's cancel-place request** with the weapon's type and ID: when the player gives it
  up, and also right after the place request when they fire. So it doesn't mean that they backed out.
- **One aim you start during another replaces it, and nothing is sent for the first.** Clear what you kept for it
  yourself.
- A build key on the cameo counts as a click.
- OCC then no longer says "insufficient power" at a click on a weapon that waits for power.
- Without the bit, OCC aims every ready superweapon itself.

### Bit 0x8: cursor reports
`CNC_Handle_Sidebar_Request(0x101, player_id, buildable_type, buildable_id, cell_x, cell_y)`:

| The player holds | Type and ID | Cell |
|---|---|---|
| A building to place | The building's | The cell EA's place request would send, in [its frame](#three-frames) |
| A superweapon's aim, or a map tool | The weapon's or the tool's | -1, -1 |
| Nothing, or a building while off the map | -1, -1 | -1, -1 |

## CNC_Get_Pointer
| | |
|---|---|
| `client_pointer` | The pointer OCC would show: an aim's or a mode's, else the action's. Never null |
| Returns | A name in `MOUSEPOINTERS.XML`, the game's or any mod's, in the same case, or null to keep OCC's |
| Longest | 128 characters; the rest is cut off |
| An unknown name | OCC's own pointer shows |
| In the log | `pointer from the DLL:`, each time the answer changes; `none` for null |

## CNC_Get_Cell_Action
Returns EA's `DllActionTypeEnum` value for the ground of that cell, 0 to 16, as your player info would hold it. Any
other number counts as 0, none. On an object, OCC uses the object's own action and doesn't ask. Without the export the
plain pointer shows, and orders still work.

## CNC_Get_Map_Tools
Fill up to `room` entries, which is 8 and arrive zeroed, and return how many you filled. Less than 0 counts as 0, more
than 8 as 8.

| Field | |
|---|---|
| `buildable_type`, `buildable_id` | A pair that is no building and no superweapon. EA's code fires a real one for the type `RTTI_SPECIAL`. They come back in EA's `CNC_Handle_SuperWeapon_Request`, with the point clicked on the map, or on the radar unless the player has orders on the right button |
| `text_id` | The tooltip's text ID |
| `icon` | A texture name without its state. OCC adds `_ON`, `_HOVER`, `_PRESSED` or `_OFF`. Not used for a button that your match scene places |
| `pointer` | The pointer in the mode; `CNC_Get_Pointer` gets it as `client_pointer` |
| `flags` | `1`: enabled only while Sell is. Leave the other bits 0 |

Each text is at most 63 characters and a 0. Your DLL isn't told when a mode starts or ends, except through cursor
reports. A mode stays on after a click. It ends:
- at a second click on its button, or a click on another button's;
- at a right click on the map;
- when the player starts to place, aim, repair, sell or set a beacon;
- at a restart or a load;
- with the flag `1`, at the next click once Sell is off. You don't get that click.

## CNC_Set_AI_Difficulties
`count` entries, one per AI: `difficulty` is 1 Easy, 2 Normal or 3 Hard. **These aren't EA's `DiffType` numbers**, where
`DIFF_EASY` makes a house stronger: [turn them round](../for-mod-authors/ai-difficulty.md). The call comes after the
match's start and before `CNC_Set_Difficulty`, or right after `CNC_Save_Load` has loaded a save.
- **0 entries** for a skirmish without AIs. Don't read `ais` then.
- **No call** for a mission, or for a match started by hand without the lobby.
- **A restart** makes the call again.
- **After a load** it comes with the difficulties that OCC noted with the save. For EA's client's saves it
  reads them from the save. A save without them gets no call: one of a skirmish started without the lobby, or one made
  before OCC kept them. So keep each AI's difficulty in your save too.
- **`CNC_Set_Difficulty` isn't called after a load.** What it set has to be in your save.

## CNC_Get_Faction_Data
`country` is a house number, 0 for Spain to 7 for Turkey, and up to 11 for some fields. `field` is one of:

| `field` | `country` | Return |
|---|---|---|
| `Faction` | The player's house in a mission, 0 to 9 | `Faction3` to `Faction10`, whose look the mission has |
| `SceneName` | The country whose look the match has, 0 to 7. In a mission that is the one you gave for `Faction`, else 3 (England) or 2 (Russia) | The match scene, such as `Art/GUI/MY_Tactical.bui` |
| `LargeIconName`, `ObjectNameTextID`, `RadarOnSheet`, `RadarStaticSheet` | The same | As in [`Factions_Mod.xml`](../for-mod-authors/faction-data.md) |
| `UnitTeamColor`, `StructureTeamColor` | Each house, 0 to 11. In a skirmish the players' colours stay the lobby's | A colour's name in `CNCRATEAMCOLORS.XML` |
| `ScoreBarSet` | Each of 0 to 7 | An art set in `GUITEXTURESETS.XML` |

Return null for any other field, as more may come. At most 260 characters are read. Your answer comes before every
`Factions_Mod.xml`. Two things come before yours: a scene picked on a [settings
page](../for-mod-authors/settings-page.md), and the team colours of a [campaign's
look](../for-mod-authors/campaign-mod.md#look).

## CNC_Get_Add_On
Asked of an add-on that your `Pages_Mod.xml` lists with [`MadeBy="GameDLL"`](pages-xml.md#add-ons). `name` is its
`Name`. Fill the report, which arrives zeroed, and return 1. Return 0 for a name you don't know, and it isn't listed.

| `state` | Meaning |
|---|---|
| 0, missing | What it is made from isn't there |
| 1, off | It can be made, or is made and switched off |
| 2, working | Being made or switched |
| 3, on | Made, and used from OCC's next start |

- **Any other number** counts as 0.
- **`status`** is the line about it in its row, and **`find`** the words on a button shown while it is missing, or empty
  for no button. Both are UTF-8, a text ID or plain words, and end with a 0 inside their field.
- **It comes several times a second** while the add-ons are shown, and also for [the
  notice](../for-mod-authors/add-ons.md#the-button-and-the-notice).

## CNC_Handle_Add_On_Request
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
- **The copy they come in** has had `CNC_Add_Mod_Path` for each mod, and neither `CNC_Init` nor anything else.
- **Before a match** each add-on you were asked anything about gets a cancel, on the thread that loads the match. OCC
  waits up to 11 seconds for the copy to go, else the match starts on it. A turn on or off that was stopped is asked for
  again back at the menu.
- **As OCC closes** it sends the same cancel and waits up to 2 seconds.
- **An add-on that is on stays on without its source** unless you say otherwise. If yours needs the source to work,
  answer missing.

## In the log
| `occ_client.log` says | It means |
|---|---|
| `special clicks: the DLL's`, `cursor reports: sent to the DLL` | Bits `0x4` and `0x8` were seen |
| `map tool:` | A tool you listed, one line each. `map buttons:` says whether your scene's buttons or OCC's row are used |
| `key: extension request 256` or `257` | The deploy or camera key was sent to you |
| `sidebar request 256` | A click on a superweapon was sent to you. Cursor reports aren't logged |
| `factions: the game DLL gives` | An answer of `CNC_Get_Faction_Data` |
| `mods: asked the game DLL to … its add-on` | A request was sent, and whether you could start on it. A look again isn't logged |

## What could affect these later
OCC is a 32-bit Red Alert client without multiplayer today. If that changes:
- **64-bit:** the structs hold no pointers and would keep their size. The two calls that return text would return a
  64-bit pointer.
- **Multiplayer in step:** every "No" in the table above becomes strict, as a match would go out of step on one player's
  PC. The orders would have to be sent to all.
- **Tiberian Dawn:** the countries, fields and actions here are Red Alert's.

None of the three is promised.

## How it was verified
Read from OCC's code at d42c6b6a. Its tests check the request numbers and that they are clear of EA's, and OCC checks
the struct sizes as it is built. OCC's test notes have the first six used by Tiberian Factions' DLL, and the two for
add-ons by a small DLL made for the test. `CNC_Get_Cell_Action` was only seen with a large map scrolled over, no orders
given. The declarations match the examples on the pages above, which have been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL.
