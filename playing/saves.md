---
title: Saving and loading
description: Quick saves and named saves, where OCC keeps them, when a save stops loading, which of EA's client's saves OCC loads, and what your DLL is asked to do.
tags: [OCC, save, load, quick save, CNC_Save_Load, occ_saves, UI_LoadGame, UI_SaveGamePopup, EA's saves, save_game, .sav, OverrideMapName]
holds_for: OCC 4fc83142
status: working
unproven: [a save loaded on a fresh copy in a match played by hand, a skirmish saved in EA's client, a mod's own Load or Save scene, a save taken to another PC]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Saving and loading

## When you need this
A save won't load, or players save matches of your mod and you want to know what your DLL is asked and when an old save
stops working.

## Saving
- **Ctrl+N** makes a new quick save each time. The newest five of each kind are kept: campaign, skirmish, and custom
  maps together with [missions of your own](own-missions.md).
- **Ctrl+L** loads the save made last, by the key or the menu; with none made since OCC started, the newest in the list.
- **The pause menu's Save** asks for a name. It asks again before it replaces a save.
- **Load** is in the pause menu, on the main menu and in the question after a lost mission.

**On the Load screen** a save's row has the colour of the side you played. A mission's save is called Allied or Soviet
Campaign by the country you played, or by the look of [a mod's own faction](../for-mod-authors/own-factions.md), and GDI
or Nod Campaign where the mission names one of those. **Introduction** plays its opening films, and shows only for a
mission that has any. A long mission name is in smaller letters, so that it fits.

Saving needs a DLL with `CNC_Save_Load` and exactly one human in the match. With too little space left on the drive OCC
saves nothing and says so.

## The units waiting to be built
**A save keeps the units waiting in your build queue,** in their order, and they go on being built once you load it.
That goes for [saves from EA's client](#saves-from-eas-client) too. A save made in OCC before 0.1.9 has none.

They come back only while **Unit queueing** is on in Options > Game Settings, as a loaded match goes by that and not by
its lobby.

## What a load puts back
**The sidebar and the radar start as in a new match,** whatever you had set in the match you load from:
- The list of players is closed.
- The radar shows the whole map, and the classic one its close-up.
- The classic sidebar is back if you had hidden it.
- The power meter climbs from empty.
- A superweapon that is ready in the save sounds once.

## When a save stops loading

A save is the game DLL's memory, so only the DLL that wrote it can read it. The Load screen dims a save when one of
these is so. Pick it and point at the Load button for the reason:
- it was made with another game DLL, or another build of the same one. OCC goes by the file's place, size and time, so
  copying the DLL again or moving the mod can dim a save too;
- it was made with other mods;
- it was made with the same mods in another order, [where the order counts](#when-the-order-of-your-mods-counts);
- its mission or map isn't in the game any more, or another mod now gives the mission a different map;
- its file or its note is damaged.

**So every new build of your DLL retires the saves made with the last one.** EA's client deletes those; OCC keeps them.

A save can also be refused by the game as it loads. That ends the match, as the copy of the game that played it is gone
by then. OCC then opens the Load screen, says so, and dims that save until it is next started.

### When the order of your mods counts
Only mods with a game DLL or a `CCDATA` folder, which holds rules and maps, have to keep their order among themselves.
**A mod with neither, such as one of art or sounds, can move anywhere,** and your saves still load, unless the move
gives a mission another map.

| The Load button says | What to do |
|---|---|
| "Made with these mods in another load order" | Put the mods back in the order they had |
| "This mission now has another map" | A mod gives the mission a different map than the one you saved on. Turn back what you changed in your mods since the save |
| "Missing Custom Map" | The mission or map isn't in the game any more. Load the mod it came from, or put the map back |

The units that a mission hands on to a later one go by the same rule. Saves that OCC 0.1.12 made still load.

## Where they are
`Documents\CnCRemastered\occ_saves`. Each save is three files of one name: `.sav`, the DLL's own; `.txt`, a note of how
the match started; `.tga`, the picture. Move or copy all three together. On another PC they are dimmed if the game or
the mods are in another place.

**A save made in OCC doesn't load in EA's client.**

## Saves from EA's client
They are in the list too, marked "(stock client)". OCC only reads them: it never writes to, renames or deletes them.
Tiberian Dawn's aren't listed.

One is dimmed when the DLL that made it isn't the one playing or is another build, when a mod it needs isn't loaded,
when its map or mission isn't there, or when it is of [a mission of your own](own-missions.md): start that one from
Mission Select, if it is still there. OCC's own saves of those load.

For your mod:
- **Give each map you add its own `OverrideMapName`** in `INSTANCES.XML`. A skirmish's save is matched to its map by
  that name, as the map's ID can be shared.
- OCC learns your DLL's build from the first save it makes with it. Until then it offers EA's client's saves of your mod
  and your DLL has to refuse one it can't read.

## What your DLL is asked
| Call | When |
|---|---|
| `CNC_Save_Load(true, …)` | To save, with a new file name each time; the third argument is null. Answer true for success. OCC then checks that the file is there and not empty too |
| `CNC_Save_Load(false, …)` | To load, on a [fresh copy of your DLL](../contract/how-occ-calls-your-dll.md#loading-a-save) on which no match was started. The game type is `GAME_NORMAL` for a mission, the player's own too, and `GAME_GLYPHX_MULTIPLAYER` for a skirmish |

**After a load your DLL's globals have their first values,** so whatever a match needs has to be in the save: [what that
asks of your code](../contract/how-occ-calls-your-dll.md#what-that-asks-of-your-code).

Before a load into the match being played, OCC puts back a building in hand, ends an aim and leaves any mode, each with
its request to the DLL.

## Your own screens
Name a scene under `GUIFileNames` in **`Faction5`'s entry** of `Factions_Mod.xml` or `FACTIONS.XML`, whichever country
is played: `RA/RA_UI_LoadGame` for Load and `RA/RA_UI_SaveGamePopup` for Save.

## How it was verified
The rule for the order of the mods, and for a mission with another map, was read at 187f3014 with its tests, and the
words for the latter at f9668488. A mission's save from OCC 0.1.12 was seen to load in 0.1.13; a skirmish's hasn't been
tried. The waiting units were read at 05f7dcf7, whose tests cover both kinds of save. What a load puts back was read at
59966566, whose tests cover all of it but the classic sidebar. The rest was read at 4fc83142, whose tests cover the
notes, the fresh copy, damaged and cut-off saves, a full drive, and which map, mods and DLL a save needs. From before
saves were loaded on a fresh copy, OCC's test notes have skirmishes and missions saved and loaded from each place, one
loaded from inside another, and a mission saved by EA's client loaded, with EA's files unchanged afterwards. A skirmish
saved in EA's client has only been tried with one made up from a mission's save.
