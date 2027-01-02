---
title: How OCC drives your DLL
description: The program a Red Alert game DLL runs in, and the calls OCC makes to it, in order - loading, setting up, starting a match, each tick and its round of states, loading a save on a fresh copy - with the exports it needs and the optional ones.
tags: [OCC, game DLL, occ_game.exe, helper, CNC_Init, CNC_Advance_Instance, CNC_Get_Game_State, InstanceServerG, state round, exports, tick, save, globals, fresh copy, memory]
holds_for: OCC 922f2634
status: working
unproven: [a save loaded on a fresh copy in a match played by hand, a key read by a DLL in the helper]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# How OCC drives your DLL

## When you need this
You change the DLL's code and need to know what is called when, or your DLL works in EA's client and not in OCC.

OCC makes the calls that EA's match server, `InstanceServerG.exe`, makes, in its order, and a few of its own to DLLs
that offer them.

## Where your DLL runs
OCC is two programs:

| | |
|---|---|
| `occ_client.exe`, 64-bit | Draws, plays the sound, takes the player's orders, shows the menus. It never loads a game DLL |
| `occ_game.exe`, 32-bit, the helper | Loads one copy of your DLL, unchanged, and makes the calls it is told to. It has no window, no picture and no sound |

**The same `RedAlert.dll` serves both clients.** Nothing has to be rebuilt, and it stays 32-bit.

**What your DLL finds around it:**

| Your code looks for | It finds |
|---|---|
| `ClientG.exe`, `InstanceServerG.exe` or `occ_client.exe` in its own program, with `GetModuleHandle` | None of them |
| The program's own path, `GetModuleFileName(NULL, …)` | That of `occ_game.exe`, in OCC's folder |
| The working folder | The game's install, as EA's DLL needs |
| A window of its own program | None. The game's window belongs to `occ_client.exe` |
| What the client holds in memory: its lobby, its art, what is on the screen | Nothing. It is in another program, a 64-bit one, and no address in it means anything here |
| A key, with `GetAsyncKeyState` | The key, whichever program has it |

**So a DLL that looks for EA's client's window, or searches its memory, finds nothing** and has to go on without. OCC's
own window and memory belong to another program and are [nothing to build on](rules.md#never-rely-on). A hook or a patch
reaches only `occ_game.exe`. What such code is for, OCC often does [in another
way](../for-mod-authors/instead-of-a-patch.md). To know that OCC runs your DLL, export
[`OCC_Contract`](occ-exports.md#occ_contract).

**What the helper asks of your DLL:**
- **Every call has a time limit:** 15 seconds in a match, and 60 while it starts, saves or loads. After that OCC takes
  the DLL for hung and ends the match. So don't open a box that waits for the player, such as `MessageBox`.
- **A text in an event has to be there.** OCC copies each at once, those of achievements and debug lines too, which it
  has no use for. An address you never set ends the match.
- **One thread makes all the calls** to a copy, the one that loaded it, and one at a time. The picture goes on beside
  them: [while a tick runs](#while-a-tick-runs).

If your DLL crashes, hangs or ends its program, the match ends and the player is back at the menu, with [a
message](../playing/reporting-problems.md#a-match-doesnt-start-or-ends-by-itself). OCC goes on, and the next match gets
a new helper. [Finding the crash](../for-mod-authors/integrating-a-mod.md#if-your-dll-crashes) is on another page.

## Loading
**As OCC starts, it loads your DLL once to get to know it,** before the menu. `DllMain` runs there, and what your
globals do as they are made. OCC asks for [factions of your own](occ-exports.md#occ_get_factions) and [the text of
OCC's data files](occ-exports.md#occ_get_data), if you offer those calls, and lets that copy go. No match is played on
it. Close OCC before you put a new build of the DLL in its place, as it doesn't ask again.

**Each match, each restart and each load of a save gets a new helper, with a fresh copy of your DLL.** Every global and
static starts from its first value. No thread, timer or hook of the last match is left.

**Nothing tells your DLL that it goes.** OCC ends the helper without unloading the DLL, so `DllMain` gets no
`DLL_PROCESS_DETACH`, and the destructors of your globals don't run. Write and close your files as you go along. If the
player holds a building, an aim or a mode at a load into the match being played, the usual requests that give it up come
first. At a restart nothing more comes to the old copy.

**At the main menu** a DLL that [makes add-ons](../for-mod-authors/add-ons.md#an-add-on-your-dll-makes) is loaded in a
helper of the menu's own, in a copy that never plays. Before a match that copy gets a cancel for each add-on it was sent
a request for. Then it is unloaded, with a detach, and has up to 10 seconds to stop its work. A DLL with [key
commands](occ-exports.md#occ_get_key_commands) gets such a copy too, once the player opens the Bindings page there.

**Exports it must have**, or OCC refuses it and names what is missing: `CNC_Version`, `CNC_Init`, `CNC_Config`,
`CNC_Add_Mod_Path`, `CNC_Set_Multiplayer_Data`, `CNC_Start_Instance_Variation`, `CNC_Set_Difficulty`,
`CNC_Get_Start_Game_Info`, `CNC_Handle_Input`, `CNC_Handle_Sidebar_Request`, `CNC_Handle_Structure_Request`,
`CNC_Handle_SuperWeapon_Request`, `CNC_Handle_Unit_Request`, `CNC_Handle_ControlGroup_Request`,
`CNC_Clear_Object_Selection`, `CNC_Select_Object`, `CNC_Advance_Instance` and `CNC_Get_Game_State`.

**What goes without the others:**

| Export | Without it |
|---|---|
| `CNC_Save_Load` | Saving |
| `CNC_Start_Custom_Instance` | Custom maps, and [the player's own missions](../playing/own-missions.md) |
| `CNC_Get_Palette`, `CNC_Get_Visible_Page` | Classic graphics; without the first, beams too |
| `CNC_Handle_Game_Request` | Word that loading is done, and that a film is over |
| `CNC_Handle_Beacon_Request` | Beacons |
| `CNC_Restore_Carryover_Objects`, `CNC_Start_Mission_Timer` | Units and timers handed from mission to mission |
| OCC's own | [The calls OCC adds](occ-exports.md) |

EA's DLL has all but OCC's own. Never called: `CNC_Start_Instance`, as OCC uses only `CNC_Start_Instance_Variation`,
`CNC_Read_INI`, `CNC_Editor_…`, `CNC_Set_Home_Cell`, `CNC_Handle_Game_Settings_Request`,
`CNC_Handle_Player_Switch_To_AI` and `CNC_Handle_Human_Team_Wins`. `CNC_Handle_Debug_Request` comes only from a
development build.

## Starting a match
1. OCC's own [`OCC_Contract`](occ-exports.md#occ_contract), if you have it, then `CNC_Version(0x102)`. Any other answer
   ends the start.
2. `CNC_Add_Mod_Path` for each mod's `CCDATA`, [the winning mod's first](../for-mod-authors/how-mods-load.md), then the
   game's `COMMUNITY` folder.
3. OCC's own [`OCC_Set_Setting`](occ-exports.md#occ_set_setting), if you offer it, once for each setting.
4. `CNC_Init`, with a command line of `-CD` and the folder of the game's data that the map belongs to, such as
   `…\RED_ALERT\Aftermath`.
5. `CNC_Config`. For a skirmish every one of its multipliers for difficulty, the `Bias` fields, is at 1. For a mission
   they are EA's, [for the player's own house](../for-mod-authors/ai-difficulty.md#what-ai-difficulty-does-by-itself).
6. The match itself:
   - **A skirmish:** OCC's own `OCC_Get_Factions`, if one of your factions plays. `CNC_Set_Multiplayer_Data`, then
     `CNC_Start_Instance_Variation` with `GAME_GLYPHX_MULTIPLAYER`, or `CNC_Start_Custom_Instance` for an `.mpr`. Then
     OCC's own `OCC_Set_AI_Levels`, if you offer it.
   - **A campaign's mission:** `CNC_Restore_Carryover_Objects`, if units were carried over, then
     `CNC_Start_Instance_Variation` with the mission's house, its map file and `GAME_NORMAL`. If your DLL refuses that
     house, the same again with a side any DLL can start: Greece for a mod's campaign. Then `CNC_Start_Mission_Timer`,
     if a timer was carried over.
   - **[A mission of the player's own](../playing/own-missions.md):** `CNC_Start_Custom_Instance` alone, with 10 for the
     build level and false for multiplayer. Its data folder is `…\RED_ALERT\CUSTOMMAPS`, in `CNC_Init` too. Your DLL
     reads the player's house from the map.
7. `CNC_Set_Difficulty`, then `CNC_Get_Start_Game_Info` for each player, the human one last, as EA's DLL goes on as the
   player it was last asked about. Behind a loading screen each one's player info is asked for next, in the same order:
   [a skirmish's](../playing/skirmish-lobby.md#where-everyone-starts) marks where they start.
8. The static map, and one round of states, below.
9. `CNC_Handle_Game_Request` with loading done (`INPUT_GAME_LOADING_DONE`).
10. In the first frame, the held keys: `CNC_Handle_Input` with the special keys if Ctrl, Alt or Shift is down, then
   `CNC_Handle_Unit_Request` with queued movement on or off, once whichever it is. After that each comes as it changes.
   **Your first tick may come before them.**

**The first picture waits for its art,** two seconds at most, at a start, a restart and a load. No tick runs meanwhile,
and none is owed for it. At a start without a film or a briefing your first tick comes before the wait, else after it.

**A restart is a start like the first,** with every step above. **After a load into the match being played** step 9
comes before step 8, and the round before the static map. Rely on neither order.

## Each tick
`CNC_Advance_Instance`, then **one round of states, once**:
1. For the match: the dynamic map, the occupied cells, the objects.
2. For the player: the sidebar, the placement cells, the shroud, the player info.

Every frame is drawn from that round. **Drawing never asks your DLL**, so what you count by the request goes at the
speed of the game and not of the screen. While a match is paused, or a film or a briefing holds it, there are no ticks
and no rounds. The tick that ends the match has none.

**When ticks take too long** the match falls behind, by the rule of EA's match server:
- **Up to five seconds late,** OCC plays every tick it owes, close together, in order and each with its own round.
- **More than five seconds late,** it drops all it owes and goes on from there. Your DLL never gets those ticks: for it
  no time has passed. So the match runs slower than the speed chosen, and once its ticks are short again it races
  through five seconds at most.
- **A pause, a film or a briefing** drops what is owed, and so do a restart and a load.

The time a save keeps and the score shows is that of the ticks played. In [a scripted or timed
run](../for-mod-authors/running-occ.md) every tick that is due comes before a frame. [What it costs](#what-it-costs)
says how long a tick may take.

### While a tick runs
OCC goes on drawing while your DLL works on a tick, from the last round it has. The new round, with all its events,
shows once the tick is over. For your DLL nothing runs at the same time.

**You can count on this:**
- **No call comes during another.** All of them, OCC's own too, come one after another on one thread, so what the calls
  share needs no lock.
- **Nothing comes between a tick and its round,** and never a second tick before OCC has taken in the events of the
  last. So none comes right after one that ended the match or asked for a film.
- **An order given during a tick comes after its round** and before the next tick, in the order the player gave them.
- **A save, a load, a restart and the pause menu** wait until the tick is over.

**Don't count on this:**
- **A set number of calls between two ticks.** `OCC_Get_Pointer` and `OCC_Get_Cell_Action` aren't asked during a tick.
  The last answer stays until it is over, and then only the newest cell is asked about. Where an order goes by the
  cell's action, OCC waits for a new answer.
- **The player seeing the newest state.** The picture can be a tick behind what your DLL knows, so an order can name a
  unit that has just died. Check what an order names, as in EA's client.
- **The address of the buffer a state goes into,** or what is in it. OCC gives one of two in turn. Fill it anew each
  time, and keep no pointer to it.

**A thread of your own** is your own affair: OCC doesn't know of it, and it needs a lock for whatever it shares with the
calls. Send your events from within a call. One sent in between arrives only with the answer to the next call.

### Where a click lands
A click, each corner of a dragged box and a [mod command's
key](../for-mod-authors/build-keys.md#a-key-for-a-command-of-your-own) come through `CNC_Handle_Input` as a point in
pixels, 24 to a cell, from the playable area's corner:
- **It is the whole pixel that the pointer lies in,** rounded down. The pointer's own picture goes by the same one.
- **It is always on the played cells.** Past their edge it is the nearest point on them.

An aimed superweapon and a beacon get theirs in the same way.

So an order shows after the next tick, within 30 ms at Normal speed unless your ticks take longer.

A few things are asked outside a round. They must leave the match as it was:

| Asked | When |
|---|---|
| `OCC_Get_Pointer` | Every frame with the pointer over the map, but not during a tick, and over the radar at times: [when exactly](occ-exports.md#rules-for-all-of-them) |
| `OCC_Get_Cell_Action` | The same, but only on a large map with something selected, and at a click on the radar. There too for the free cells round a lone yard, at a [double click](../for-mod-authors/keys-and-superweapons.md#the-double-click) on it |
| `OCC_Get_Marks` | After each round, and when what the player holds changes |
| `OCC_Get_Requests`, `OCC_Get_Map_Tools` | After each start, restart and load |
| `CNC_Get_Palette` | After each round |
| `CNC_Get_Visible_Page` | After each round in classic graphics |
| The static map | Twice as a match starts from the menus or restarts, and once after a load into the match being played |
| The other players' info | In a skirmish as it starts, restarts, is loaded and is decided, the player's own too. Ten times a second while the list of players is open |
| The other players' sidebars | While the 1996 sidebar shows its list of players |
| Objects | Once for each selected unit at the deploy key, if your DLL doesn't take that request |

**A [double click](../playing/controls.md#double-click)** comes as other calls: `CNC_Clear_Object_Selection`, unless
Shift is held, and `CNC_Select_Object` for each thing of that kind in view. For a building with `is_factory` that is no
yard it is that building alone, if it wasn't selected, and one left click on it. For a lone unit that deploys and that
your DLL says is selected it is `INPUT_REQUEST_COMMAND_AT_POSITION` on it, and for a lone yard the same on a free cell
beside it: [which units and yards](../for-mod-authors/keys-and-superweapons.md#the-double-click).

### Where the pointer is
OCC tells your DLL with EA's own `INPUT_REQUEST_MOUSE_MOVE` through `CNC_Handle_Input`, in HD and classic graphics
alike. So a DLL that marks the map where the pointer is, such as with a placement grid of its own, **needs nothing extra
for OCC**. The point is counted as [a click's](#where-a-click-lands).
- **When:** the point has changed, by the pointer or because the view moved under it, or the pointer has come back to
  the map. At most once in 25 ms. Once more as the player takes a building in hand to place it, even if the pointer
  rests.
- **Not while** the pointer is over the sidebar, the top bar or the open list of players, or outside the window, nor
  while the match takes no orders.
- **Not with two or more human players,** as EA's code has one pointer for the whole match.

## Loading a save
A save is loaded on a fresh copy of your DLL, **on which no match was ever started**. That copy plays on. It is told, in
this order:
1. `OCC_Contract`, `CNC_Version`, `CNC_Add_Mod_Path`, `OCC_Set_Setting`, `CNC_Init` and `CNC_Config`, as at a start.
2. `CNC_Save_Load(false, …)`, with the save's file.
3. `OCC_Set_AI_Levels`, in a skirmish, if you offer it, with 0 for each AI [whose difficulty OCC doesn't
   know](occ-exports.md#occ_set_ai_levels).
4. The static map, one round of states, and `CNC_Handle_Game_Request` with loading done. In a load into the match being
   played, loading done comes first. Then the held keys, as at a start.

**Not called:** `CNC_Set_Multiplayer_Data`, `CNC_Start_Instance_Variation`, `CNC_Start_Custom_Instance`,
`CNC_Restore_Carryover_Objects`, `CNC_Start_Mission_Timer`, `CNC_Set_Difficulty` and `CNC_Get_Start_Game_Info`. What
those set has to come out of the save. The content folder that `CNC_Start_Instance_Variation` gives isn't in EA's own
saves; after a load only `-CD` in `CNC_Init` names it.

### What that asks of your code
- **Keep nothing in a global or a static that a save doesn't hold.** After a load it has its first value again. Write it
  into the save with the rest, or work it out anew once the save is read.
- **Beware of lists of your own that point at units or buildings.** The save can't restore what it doesn't know of.
- **Read your settings file in `CNC_Init`,** or have OCC [tell you the
  settings](../for-mod-authors/data-from-your-dll.md#be-told-the-players-settings) just before it. That comes before
  both a start and a load. Read where a match starts, the settings are missing after a load. One that is a rule of the
  match belongs in the save too, or a saved match plays on with whatever the file says today.
- **Don't save an address inside your DLL**, such as a function's or a table's. The next copy may lie elsewhere. EA's
  own code turns its pointers into numbers as it saves.
- **Do once-only work where a match starts,** such as handing out units or a greeting. A load doesn't pass there, and
  shouldn't.
- **To test it:** save, change something your DLL keeps, load, and look. Then quit OCC and load the same save from the
  main menu.

EA's client gives every load a new copy of the DLL too, so one that loads its saves well there should do so here.

**A save of another match,** or one loaded from the menus, first starts the match it was made in, for the map's own
ground. That copy of your DLL then goes and the save is loaded on a fresh one. So you may see a whole start that never
gets a tick. If that start fails, so does the load. A save of the match being played skips that start.

A failed load ends the match. [Saving and loading](../playing/saves.md) has the player's side.

## Buffers
OCC gives each state 4 MB. A static map may run on past EA's 16,384 cells, as a map over 128 by 128 does. OCC draws at
most three lines an object, whatever `num_lines` says.

## What it costs
**A tick and its round have 30 ms at Normal speed and 17 at the fastest**, or what [your own speed
steps](../playing/game-speed.md) leave. Beyond that the match runs slower than the speed chosen. OCC [draws on
meanwhile](#while-a-tick-runs), but orders wait for the tick under way. So stay well below it.

Try your heaviest battle at the fastest speed and read OCC's log:
- `the match didn't keep up` comes with how many ticks were asked for in the last five seconds, how many were played,
  and the most objects there were, their parts counted too. It is there when over a tenth of the ticks were missed, and
  more than five.
- **Which of your functions took the time** comes once a minute: [Where a slow match spends its
  time](../for-mod-authors/slow-matches.md).
- When a frame takes over 50 ms, a line says how much of it went by in waiting for your ticks.

## Memory
**Your DLL has up to 4 GB for its code and data,** less about 70 MB that it shares with OCC. None of the art, sound or
films is in there: they are in `occ_client.exe`, whose only limit is the PC's memory. So a big mod's art no longer takes
room from its game code.

Your DLL can be loaded above 2 GB, and so can what it allocates: **don't treat a pointer as a signed number**.

**OCC lets go of art to leave room,** for your DLL as for other programs. Once a picture is on the graphics card, its
copy in main memory goes; the file is read again if it is needed.

| When | A match lets go of |
|---|---|
| It holds over 384 MB of art in main memory, or 512 MB on the graphics card | What nothing has used for 10 minutes |
| The PC has 1 GB of memory free or less | What nothing has used for 30 seconds, then what wasn't drawn for a minute |
| 256 MB or less are left of what the graphics card gives OCC | What wasn't drawn for a minute |

Art in use stays, however much it is.

- **The log's `memory` line,** once a minute, has OCC's own use, `the game's own program` with yours and both together,
  the art held, and what the graphics card and the PC have left.
- **`OCC_LOW_MEMORY=n` and `OCC_LOW_CARD=n`** count n MB as low, to [see a match let go of art
  early](../for-mod-authors/running-occ.md#every-other-setting).
- What matches take in all is on [How OCC compares with EA's client](../getting-started/beside-eas-client.md#memory).

## How it was verified
The helper, its limits, loading and memory were read from OCC's code at 922f2634 (`src/host`, `src/platform`). Its tests
run a real helper with DLLs that crash, hang, end their program or leave a thread behind. What happens while a tick runs
was read at 820eb45d, whose tests cover when ticks, orders and questions go off. The rest was read at 4fc83142, whose
tests check the order of a start, a load and a round, and which late ticks are played and dropped. The advice for your
code follows from that order. Where a click lands was read at 3fcb3a07, whose tests cover it, what a restart does at
05f7dcf7, the double click at 22167d0f, when your DLL hears of the pointer at 3019fd28 with its tests, and the order in
which it is asked for the starts at 2fe3b176 with its tests.
