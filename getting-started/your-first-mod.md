---
title: "Your first mod in OCC"
description: "Make a mod of two small text files, load it in OCC and see it work - then where to go for the kind of mod you want to make."
tags: [OCC, first mod, tutorial, ccmod.json, Factions_Mod.xml, mod authors]
holds_for: OCC e3eba797
status: working
unproven: [the log of a match with the mod not loaded, the log of a match as another country]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Your first mod in OCC

## When you need this
You want to make a mod, or have one for EA's client, and want to see one work in OCC first. You need [OCC
installed](installing.md) and a text editor.

## Make it
This mod gives Spain the crest of Tiberian Dawn's GDI. The picture is already in the game.

1. In OCC, **Options > Mods > Mods Folder** opens `Documents\CnCRemastered\Mods\Red_Alert`. Make a folder `MyFirstMod`
   in it, with two files:

   ```
   MyFirstMod/
       ccmod.json
       Data/
           XML/
               Factions_Mod.xml
   ```
2. `ccmod.json` makes the folder a mod:

   ```json
   {
       "name": "My First Mod",
       "description": "Spain has GDI's crest.",
       "author": "you",
       "load_order": 1,
       "version_high": 1,
       "version_low": 0,
       "game_type": "RA"
   }
   ```
3. `Factions_Mod.xml` holds the change. `Faction3` is Spain:

   ```xml
   <?xml version="1.0"?>
   <ObjectTypeList>
       <ObjectTypeClass Name="Faction3">
           <EncyclopediaComponent>
               <DefaultIcons>
                   <LargeIconName>UI_SIDEBAR_FACTIONLOGO_GDI.tga</LargeIconName>
               </DefaultIcons>
           </EncyclopediaComponent>
       </ObjectTypeClass>
   </ObjectTypeList>
   ```

   **Copy the names exactly.** Capitals don't matter in this file, but spelling does.

## See it
1. Back in **Options > Mods**, click the round arrow beside **Mods Folder**. **My First Mod** appears under NOT LOADED.
   Click its own arrow to load it, press **OK**, and choose **Restart Now**.
2. Start a skirmish as Spain, with **Bases** on. The list of countries shows only flags: Spain's is the top one, and
   the mod doesn't change it.
3. If the match opens in the old 1996 graphics, press **Space**.
4. Click your construction vehicle, then click it again, to deploy it. In the box where the radar will be, you see GDI's
   round crest in place of the Allies' triangle. It goes when you have a radar.

## If it doesn't show
**If My First Mod isn't on the Mods page,** `ccmod.json` has the wrong name or place, a slip such as a missing comma, or
no `"RA"` in it. A mod that was already loaded drops off the page the same way.

Otherwise play the skirmish first, then open `occ_client.log`, before you start OCC again.
[It is in the `Data` folder of OCC's own mod](../playing/reporting-problems.md#the-logs).

**Go down this table and stop at the first row that fits.** Some mistakes write a `factions:` line and a `crest:` line,
and the `factions:` line is the one that names the mistake.

| In the log | It means |
|---|---|
| None of the lines that start `mod:` ends in `/MyFirstMod` | The mod isn't loaded |
| `factions: … is left out:` | A mistake in the XML. The line names a wrong outer element, or an element that isn't closed and its line in the file |
| `factions: … line … has no …` | An element inside the entry is misspelt. Often `did you mean` gives the right name |
| `factions: … the game has no faction …` | `Faction3` is misspelt |
| `crest: the scene's own, as the faction names none` | OCC found no crest for your country: you didn't play Spain, the XML file has the wrong name or place |
| `crest: the scene's own, as … is not found` | The picture's name is misspelt, or has no `.tga` |
| `crest: UI_SIDEBAR_FACTIONLOGO_GDI.TGA` | It worked. If you don't see it, you are in classic graphics: press Space |

Text editors on Windows often add `.txt` to a file's name. Turn on file name extensions in Explorer to see it.

## Next
| You want to | Go to |
|---|---|
| Bring a mod you already have | [Integrating a mod](../for-mod-authors/integrating-a-mod.md) |
| Do what your mod now patches EA's client to do | [Instead of a patch](../for-mod-authors/instead-of-a-patch.md) |
| Give a faction its name, sounds and art too | [Your factions, text and art in data](../for-mod-authors/faction-data.md) |
| Make missions | [Add a campaign](../for-mod-authors/campaign-mod.md) |
| Change the rules of the game, or build a game DLL | The [Field Manual](https://gibbo101.github.io/remastered-modding-field-manual/), as OCC takes the same rules and DLLs |
| Test faster than from the menu | [Running OCC by hand](../for-mod-authors/running-occ.md) |

**EA's client doesn't read this file**, so there the mod does nothing. Until OCC's public release its format [may still
change](../contract/rules.md). What works in both is in [Integrating a
mod](../for-mod-authors/integrating-a-mod.md#one-mod-for-both-clients).

## How it was verified
Followed step by step with OCC at 7aa9f927, started through Steam: the two files were copied from this page, the mod was
loaded on the Mods page, and Spain showed GDI's crest. Then the mistakes above were made one at a time, and the Mods
page or the log answered as this page says. Two were not made, and are read from OCC's code: playing with the mod not
loaded, and playing another country.

Checked against OCC's changes up to e3eba797.
