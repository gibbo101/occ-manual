---
title: Still open
description: What this manual hasn't checked, what would settle each, and the example mods that are missing.
tags: [OCC, manual, unchecked, examples, contributing]
holds_for: OCC 3c5e01a5f
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Still open

## When you need this
You want to help with this manual, or to know how far to trust it.

Each page names what on it is still unproven: read from OCC's code, but not seen to work. This page gathers what matters
most. If you try one of these, [tell us what you saw](CONTRIBUTING.md), also when it simply worked.

## Not checked
| What | What would settle it | Pages |
|---|---|---|
| Steam's overlay, Steam Input, a Deck's own controls | A run through Steam | [What OCC is](getting-started/what-occ-is.md) |
| A match in which a mod's DLL crashes by itself, seen on the screen; a debugger attached to the helper; a key read by a DLL in it | A match with a DLL that does each | [When something goes wrong](playing/reporting-problems.md), [integrating a mod](for-mod-authors/integrating-a-mod.md) |
| What the log says of a match that its own code makes too slow, and looking its places up with a `.pdb` or Visual Studio's `.map` | A late match with a mod that gets slow, and its DLL's names | [Where a slow match spends its time](for-mod-authors/slow-matches.md) |
| Memory with OCC as the 64-bit program it is now | The same matches measured again | [OCC and EA's client in figures](getting-started/beside-eas-client.md) |
| Every step of building OCC | Someone new following it | [Building OCC](for-mod-authors/building-occ.md) |
| Unsubscribing while OCC is ticked | Doing it once | [Turning OCC off](playing/turning-occ-off.md) |
| The example campaign won, lost and saved | One match each | [Add a campaign](for-mod-authors/campaign-mod.md) |
| The settings page of the example `my-mod`, and a mod with several pages | One run each | [A settings page](for-mod-authors/settings-page.md) |
| A match started from a mod's own faction list, or from its tab of maps | One match each | [Factions and colours](for-mod-authors/lobby-lists.md), [skirmish maps](for-mod-authors/skirmish-maps.md) |
| A mod's own faction with another number than 8, with its own scene, crest or voice, or played by an AI | A match with a DLL that has one | [Factions of your own](for-mod-authors/own-factions.md) |
| A data file from a DLL, other than `Pages_Mod.xml` and `changelog.txt` | A start with a DLL that gives one | [Data and settings from your DLL](for-mod-authors/data-from-your-dll.md) |
| A mod's own plate in the menu's slot, `MenuSlot` with `Plate`, a mod's icon in the taskbar, and news in a mod's own scene | A start with a mod that has them | [Your logo on the menu](for-mod-authors/menu-logo-and-icon.md), [what's new](for-mod-authors/mod-news.md) |
| A mark that moves with a unit, one in a team colour, and the code on these pages as it stands | A match with a DLL that has them | [Aiming and placing](for-mod-authors/aiming-and-placing.md), [the calls OCC adds](contract/occ-exports.md) |
| An add-on's Get button, and a real DLL that makes an add-on | A click with a Workshop item; a DLL with real work | [Add-ons](for-mod-authors/add-ons.md) |
| A save loaded on a fresh copy of the DLL, in a match played by hand | Save, load and play on, from each place | [Saving and loading](playing/saves.md), [how OCC drives your DLL](contract/how-occ-calls-your-dll.md) |
| A mod's own lists of object and sound event files | A match with a mod that has them, seen and heard | [Data files](contract/data-files.md) |
| The Spain example, last run on an older build | One run | [Your factions](for-mod-authors/faction-data.md) |
| The test script as written | One run | [Testing OCC](for-agents/testing-occ.md) |
| The short examples for fades, build keys, tilesets, theatres and ambience | A small mod for each | [What OCC adds](for-mod-authors/what-occ-adds.md) |
| Most published mods | A match with each | [What to expect](for-mod-authors/what-to-expect.md) |
| Sound distance, the order of the announcer's lines, the ambience under music, replies that keep quiet while the announcer speaks | Listening beside EA's client | [Sound](for-mod-authors/sound.md), [ambience](for-mod-authors/ambience.md) |
| Player colours picked on a settings page; Classic colours on other players' units and on the radar; Player Colours grey, as a mod sets them | A match with Classic, then one with the example `my-settings`, in violet | [Player colours the player picks](for-mod-authors/player-colours.md), [the options](playing/options.md#player-colours) |
| A match in any language but English | A match with the game set to German in Steam | [Languages](for-mod-authors/languages.md) |
| A campaign played from start to end | Playing one | [Campaigns](playing/campaigns.md) |

## Examples missing
If you make one of these, others would like to copy it.

OCC's source has four example mods: a campaign, the least that settings and a changelog need, a settings page in its own
scene, which also has an add-on, the lobby's lists, a logo and an icon, and [a DLL](for-mod-authors/example-dll-mod.md)
with a pointer and a ring. The pages on [a faction's look](for-mod-authors/faction-data.md), [factions of your
own](for-mod-authors/own-factions.md) and [data from your DLL](for-mod-authors/data-from-your-dll.md) have three more in
their text. None exists yet for:
- a DLL with OCC's other calls: buttons, key commands, a one-click superweapon, its own deploy, each AI's difficulty;
- a match scene of a faction's own with a radar sheet;
- a campaign with several missions, a choice on the campaign map, or a picker page;
- a mod's own tileset with a new unit, a new theatre, or a MEG archive;
- map fades, build keys, and an ambience of a mod's own;
- moving pictures and films in a screen;
- a list of a mod's own for the bonus gallery;
- a scene of a mod's own for its news;
- music on the loading screen, and music by faction from a settings page.

## How it was verified
Gathered from the other pages as they were written.
