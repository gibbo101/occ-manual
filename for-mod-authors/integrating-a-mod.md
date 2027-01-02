---
title: "Integrating a mod"
description: "The short path to OCC for each kind of mod - data only, a game DLL made for EA's client, a DLL that uses OCC's own calls, and a mod that patches EA's client - with what to change, how to test it, and how one mod serves both clients."
tags: [OCC, mod authors, integrate, stable, rely, data mod, RedAlert.dll, extensions, ClientG patch, both clients, test]
holds_for: OCC b37ce1ff
status: working
unproven: [most published mods, a debugger attached to the helper]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Integrating a mod

## When you need this
You have a mod for Red Alert Remastered, or are starting one, and want it to work in OCC.

**A mod made for EA's client works in OCC unchanged, unless it patches that client while it runs.** Find your kind:

| Your mod | Go to |
|---|---|
| Has art, sound, text, rules or maps, and no `RedAlert.dll` | [Data only](#data-only) |
| Has a `RedAlert.dll`, and touches nothing outside it | [A game DLL](#a-game-dll) |
| Should do what EA's client has no way for | [A DLL with OCC's calls](#a-dll-with-occs-calls) |
| Writes into `ClientG.exe` or `InstanceServerG.exe` | [A mod that patches EA's client](#a-mod-that-patches-eas-client) |

## What to build on today
Until OCC's public release, what it adds of its own may still change.

| | Build on it? |
|---|---|
| Art, sound, music, text, rules, maps and screens, where EA's client reads them | **Yes.** OCC follows EA's client here |
| A `RedAlert.dll` with EA's own functions | **Yes.** They stay as EA made them |
| The data files only OCC reads, such as `Factions_Mod.xml` | **Yes, if you can update your mod.** Their entries may still change |
| [The calls OCC adds](../contract/occ-exports.md) for a DLL | **Yes, if you can build your DLL again.** Calls and fields may still change. Those under names that start with `CNC_` [have to be renamed](../contract/occ-exports.md#the-old-names) |

In every case keep your mod working without OCC's own parts, and a change costs you a feature and not the mod. More on
this: [What a mod can rely on](../contract/rules.md).

## Data only
**Works unchanged:** textures, tilesets, sounds, music, films, `ModText.csv`, screens, `GameConstants_Mod.xml`, and
rules and maps in `CCDATA`, all in the places they have now.

Files of your own named in `SFXEventFiles.xml` and `GameObjectFiles.xml` [are read
too](../contract/data-files.md#lists-of-more-files).

**Change nothing, but check** your mod's place among others: [How mods load and merge](how-mods-load.md).

**Then, if you like,** add what only OCC reads, such as [campaigns](campaign-mod.md) or
[a faction's look](faction-data.md). EA's client passes over those files.

## A game DLL
**Works unchanged:** a 32-bit DLL built from EA's source. It runs in OCC's helper, `occ_game.exe`, which makes the same
calls as EA's match server: [How OCC drives your DLL](../contract/how-occ-calls-your-dll.md).

**Check these in your code:**
- **It is loaded afresh for each match, restart and load of a save.** [Keep nothing in a global that a save doesn't
  hold](../contract/how-occ-calls-your-dll.md#loading-a-save).
- **It is alone in its program.** The game's window, its art and its menus are in another, `occ_client.exe`. A DLL that
  looks for EA's client's window, or searches its memory, [finds
  nothing](../contract/how-occ-calls-your-dll.md#where-your-dll-runs), and has to go on without.
- **Nothing tells it that it goes.** `DllMain` gets no detach after a match, so clean-up there never runs. Write and
  close your files as you go along.
- **No call may take over 15 seconds in a match,** or 60 as it starts, saves or loads. So open no message box.
- **A pointer may be above 2 GB.** Don't treat one as a signed number.
- **Drawing doesn't ask for EA's states.** Each comes once after a tick. A DLL that counts requests to tell the
  time should count ticks.
- **Keys it reads itself**, with `GetAsyncKeyState`, work. A [build key](build-keys.md) or a [key
  command](key-commands.md) is better.

## A DLL with OCC's calls
Your DLL can export a few more functions, and OCC calls them. Start with the thing you want in
[Instead of a patch](instead-of-a-patch.md). In short:
1. Copy [the header `occ_mod.h`](../contract/occ-exports.md#the-header) and export `OCC_Contract`.
2. Export the calls you want, such as `OCC_Get_Pointer`.
3. For the deploy and camera keys and superweapon clicks, list them in `OCC_Get_Requests` and answer each in EA's own
   function, before its `switch`.

**What OCC's data files do, your DLL can do too,** by giving their text: [Data and settings from your
DLL](data-from-your-dll.md). The two ways are equal, and a mod without a DLL uses the files.

Every signature, size and rule is in [The calls OCC adds](../contract/occ-exports.md). A whole mod that builds with one
line: [An example mod with a DLL](example-dll-mod.md).

## A mod that patches EA's client
**In OCC the patch does nothing, and one that doesn't check for its target can crash your DLL**, which ends the match.
Neither `ClientG.exe` nor `InstanceServerG.exe` is running, and your DLL can't reach OCC's own memory: it is in another
program. The rest of your mod works.

1. **Make the patch check where it is.** Your DLL runs in OCC too, where what it looks for isn't there:

   ```cpp
   // True inside EA's client or its match server, the only programs a patch is for.
   static bool In_EAs_Client()
   {
       return GetModuleHandleA("ClientG.exe") != nullptr || GetModuleHandleA("InstanceServerG.exe") != nullptr;
   }
   ```

   Return before any patch, scan or thread when this is false.
2. **Look up each patch** in [Instead of a patch](instead-of-a-patch.md) and add OCC's way beside it.
3. **Leave the patch in** for players in EA's client.

What has no way in OCC yet is marked there. Please [tell us](../playing/reporting-problems.md) what you miss.

## One mod for both clients
You need one mod, not two:
- **EA's client never calls OCC's exports**, and never sends a request numbered `0x100` or higher.
- **EA's client doesn't read OCC's files:** `Factions_Mod.xml`, `Campaigns_Mod.xml`, `Pages_Mod.xml`,
  `Tilesets_Mod.xml`, `MapFades_Mod.xml`, `WeaponPointers_Mod.xml` and `changelog.txt`.
- **What EA's client needs, keep.** Art that only `Tilesets_Mod.xml` names isn't there in EA's client, so a unit that
  must show in both has its tiles in your copies of the game's tilesets as well.
- **Files that OCC lays over the game's, EA's client takes whole**, such as `MOUSEPOINTERS.XML`. For both, ship full
  copies: [How mods load](how-mods-load.md#what-comes-from-one-mod).
- **Don't switch rules by client.** Players of one game should play by the same rules, whichever client they use.

To send players to OCC, see [Asking your players for OCC](plugging-occ-in.md#asking-your-players-for-occ).

## Test it
First let OCC [check your mod](check-your-mod.md): it finds misspelt names and missing files without a start. Then:
1. Put the mod in `Documents\CnCRemastered\Mods\Red_Alert`, load it on [Options > Mods](../playing/mods.md) and
   restart. Or [start OCC by hand](running-occ.md), which is quicker while you work.
2. Play a skirmish as each of your sides: build one of everything, and use each superweapon.
3. After that match, read `occ_client.log`: `mod:` names each mod, in lines that come only once a match has started.
   Look for `no such folder`, `no tileset has`, `nothing for` and `left out`.
4. Save, load and restart. Quit, and start a second match.
5. Switch to classic graphics and back with Space.
6. If you have missions, win one and lose one.
7. Play the same in EA's client before you report a difference.

## If your DLL crashes
The crash ends `occ_game.exe` alone. The match ends, OCC goes back to the menu and says "The game stopped working, so
the match has ended."

1. **Read `occ_client.log`**, before you start OCC again. Nothing has to be turned on for this. Numbers are in hex:

   ```
   the match ends, as the game's own program has gone: it ended by itself, exit code c0000005, fault c0000005 at RedAlert.dll+169c3
     it read address 00000010
     registers: eax 00000000, ebx 0a3c51f0, ...
     called from, the nearest first; one with a ? may be left over from an earlier call:
       RedAlert.dll+161db
       RedAlert.dll+1623d
       ntdll.dll+285fb ?
   ```

   - **The first line** names the kind of crash, the file it was in and the place in that file.
   - **What it touched:** `it read`, `it wrote to` or `it ran code at`, with the address. A small one, such as
     `00000010`, is most often a null pointer, and the number is the field's place in the object.
   - **`called from`** has the calls that led there, 32 at most. Pass over those with a `?` that make no sense between
     their neighbours.

   Under these come lines that start with `crash:`, on what the match was about:

   ```
     crash: the game DLL is RedAlert.dll, 3145728 bytes, CRC-32 5d0c11a7, time stamp 6b008b99, 2026-11-20 18:04:09 UTC
     crash: it was at tick 5210 of SCMX0EA.INI, difficulty 2, player 1 (human), player 2 (computer)
     crash: it was in CNC_Advance_Instance
     crash: ebx: 3TNK, id 4, of player 2 (computer), at cell 51,30, strength 12 of 400, first seen at tick 912, gone: last seen 3 ticks before the crash
     crash: the player's last orders: tick 5188 units: stop; tick 5201 sidebar: place type 6 id 9 at cell 10,12
   ```

   - **Which build of the DLL it was:** its size, CRC-32 and time stamp. 7-Zip shows a file's CRC-32.
   - **The match and the call:** the tick, the map, the players by number, or by house in a match you loaded, and never
     by name; and which of your DLL's calls it was in.
   - **The units, buildings and shots involved:** those that the address it touched, the registers or the top of the
     stack point to, each as OCC was last shown it. `near` means that the address lies inside the object. `gone` means
     destroyed or out of sight, as in a transport.
   - **The player's last ten orders,** with their ticks. `(not sent yet)` marks one your DLL never got.
   - **What there was** of each kind, and what had gone in the last 167 ticks, 5 seconds at Normal speed.

   After a hang these lines are there too, but without the call and the units involved.
2. **Find the places in your code,** with the debugging names of exactly that build: the `.pdb`, or with MinGW a DLL
   that wasn't stripped. The first `crash:` line tells you which build. If the file is one of Windows', your DLL called
   into it with something wrong: start from the first place in `RedAlert.dll` under it.
   - **Visual Studio:** the usual way is WinDbg, with the DLL opened as if it were a dump and its `.pdb` beside it:
     `windbg -z RedAlert.dll`. Then `ln RedAlert+169c3`, without the `.dll`, names the function.
   - **MinGW:** add the DLL's image base to the place, and look the sum up. The place alone gives nothing. With a base
     of 62400000:

     ```bash
     i686-w64-mingw32-objdump -p RedAlert.dll | grep ImageBase
     ```

     ```bash
     i686-w64-mingw32-addr2line -f -e RedAlert.dll 0x624169c3
     ```

   - **A place under `called from` is just behind its call.** Take 1 off it, or you may get the next line.
   - **For the next crash,** keep the `.pdb` or the unstripped DLL of every build you give out. And build with frame
     pointers, `/Oy-` in Visual Studio or `-fno-omit-frame-pointer` in GCC: fewer places then have a `?`.
3. **Or attach a debugger** to `occ_game.exe`, once the match runs: each match has a new one. **Stopped for 15 seconds,
   it counts as hung**, and OCC ends it. If you [build OCC yourself](building-occ.md#3-the-two-windows-builds), start
   the 32-bit build's `occ_client.exe` instead: it runs your DLL in its own program and waits as long as you like.
4. **Try the same in EA's client.** If it crashes there too, the fault is in the mod. The Field Manual has more on
   [finding a crash](https://gibbo101.github.io/remastered-modding-field-manual/troubleshooting/crash-triage).

| Other words in that line | What happened |
|---|---|
| `it gave no answer for 15 seconds`, or `60` | A call of yours hung or took that long |
| `it ended by itself`, with no `fault` | Your DLL ended its program, or damaged it too badly to tell |
| `fault e0cc0003` | It called `abort`, as a C++ exception that nothing catches does. Of the lines below it there are only the calls |
| `the game's own program went as it loaded the DLL` | The crash was in `DllMain`, or as your globals were made |

Windows shows no box about it, and its Event Viewer should have nothing either, as `occ_game.exe` catches the crash
itself.

A crash just after a load is often [something that the save doesn't
hold](../contract/how-occ-calls-your-dll.md#loading-a-save).

**If a match only gets slow,** the log says [where your code spent its time](slow-matches.md). That page also has how to
find a place with a `.map` from Visual Studio.

**If OCC itself closes,** the fault is most likely OCC's: please [report it](../playing/reporting-problems.md).

## How it was verified
Read from OCC's code at e3eba797, and what concerns the helper and a crash at 922f2634, whose tests crash and hang a DLL
in a real helper and check what OCC says. The lines under a crash were read at 2a5e0a23, and those that start with
`crash:` at a801ee31, whose tests cover them; the example is put together from their words, not from a crash. The two
MinGW commands were tried on a small DLL, and named the right line. The ones for WinDbg haven't been tried. OCC's test
notes have matches with the stock DLL; [Tiberian
Factions](https://steamcommunity.com/sharedfiles/filedetails/?id=3729834253), a large mod by OCC's own maker, which
patches EA's client and uses each of OCC's calls made for a match; CFE Patch Redux; and one short match each, with a
save and a load, of seven more published mods. For the first three, whole skirmishes and a save and a load were played
both with the DLL in OCC's own program, as it used to be, and in the helper: every tick was the same. One of those seven
can crash after a load, by a fault of its own that it has in EA's client too. Most published mods haven't been played in
OCC. The code above has been built into [Vanilla Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit
Red Alert DLL. In OCC at d42c6b6a it said it wasn't in EA's client; it hasn't been run there.
