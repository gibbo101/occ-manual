---
title: "Integrating a mod"
description: "The short path to OCC for each kind of mod - data only, a game DLL made for EA's client, a DLL that uses OCC's own calls, and a mod that patches EA's client - with what to change, how to test it, and how one mod serves both clients."
tags: [OCC, mod authors, integrate, stable, rely, data mod, RedAlert.dll, extensions, ClientG patch, both clients, test]
holds_for: OCC 4fc83142
status: working
unproven: [most published mods, a crash report in Event Viewer]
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
**Works unchanged:** a DLL built from EA's source. OCC loads it itself and makes the same calls as EA's match server:
[How OCC calls your DLL](../contract/how-occ-calls-your-dll.md).

**Check these in your code:**
- **It is loaded afresh for each match, restart and load of a save**, in one program with everything OCC draws and
  plays. [Keep nothing in a global that a save doesn't hold](../contract/how-occ-calls-your-dll.md#loading-a-save).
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
**In OCC the patch does nothing, and one that doesn't check for its target can crash the game**, as neither
`ClientG.exe` nor `InstanceServerG.exe` is running. The rest of your mod works.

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
  `Tilesets_Mod.xml`, `MapFades_Mod.xml` and `WeaponPointers_Mod.xml`.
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
Your DLL runs inside `occ_client.exe`, so a crash in it closes OCC.

1. **Read the end of `occ_client.log`**, before you start OCC again. Its last lines say what OCC was doing. A few kinds
   of crash, such as damaged memory, can lose the last of them.
2. **Find the place.** Windows' Event Viewer, under Windows Logs > Application, should name the module that crashed and
   the offset in it. If that is your DLL, add the DLL's preferred image base to the offset, and look the sum up in the
   same build with its debugging names. The offset alone gives a wrong line or none.
3. **Or attach a debugger** to `occ_client.exe` while it runs, and do again what crashed it.
4. **Try the same in EA's client.** If it crashes there too, the fault is in the mod. The Field Manual has more on
   [finding a crash](https://gibbo101.github.io/remastered-modding-field-manual/troubleshooting/crash-triage).

A crash just after a load is often [something that the save doesn't
hold](../contract/how-occ-calls-your-dll.md#loading-a-save). One at a load, a restart or the next match can also be a
thread, timer or hook of yours that was [still running in the old copy](../contract/how-occ-calls-your-dll.md#loading).

## How it was verified
Read from OCC's code at e3eba797. OCC's test notes have matches with the stock DLL; [Tiberian
Factions](https://steamcommunity.com/sharedfiles/filedetails/?id=3729834253), a large mod by OCC's own maker, which
patches EA's client and uses each of OCC's calls made for a match; CFE Patch Redux; and one short match each, with a
save and a load, of seven more published mods. One of those seven can crash after a load, by a fault of its own that it
has in EA's client too. Most published mods haven't been played in OCC. The code above has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL. In OCC at d42c6b6a it said it
wasn't in EA's client; it hasn't been run there.
