---
title: "Instead of a patch"
description: "What modders patch in EA's client today, OCC's own way to do each, and whether it is there yet."
tags: [OCC, mod authors, ClientG patch, InstanceServerG, instead, gaps, extensions, table]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Instead of a patch

## When you need this
Your mod changes EA's client in memory, or would have to, and you want to know how OCC does it.

**In OCC:** it is there. **Part:** some of it is; the page says what isn't. **Being built:** not in OCC yet, and its
format may change. **Not yet:** OCC has no way.

**A DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header)** before OCC makes any of its own calls. Until
OCC's public release they [may still change](../contract/rules.md).

## In a match
| Patched in EA's client | In OCC | State |
|---|---|---|
| What the deploy and camera keys act on, select all | [Keys and superweapon clicks](keys-and-superweapons.md) | In OCC |
| A superweapon that fires on one click | [The same page](keys-and-superweapons.md#superweapons-on-one-click) | In OCC |
| The pointer for a superweapon, an action or a place out of range | [Mouse pointers](mouse-pointers.md). For a superweapon a [file](mouse-pointers.md#a-pointer-for-each-superweapon) is enough | In OCC |
| Range rings while a building is placed or a weapon aimed, and other pictures only one player sees | [Aiming and placing](aiming-and-placing.md) | In OCC |
| A button beside Repair and Sell, and its aim | [Sidebar buttons](sidebar-buttons.md) | In OCC |
| The power meter's fixed scale | [A settings page](settings-page.md#settings-occ-carries-out-itself) | In OCC |
| See-through cloaked units for their owner | [Cloaked objects](../playing/stealth.md#see-through-as-in-tiberian-sun) | In OCC |
| Maps over 128 by 128 cells | [Large maps](large-maps.md) | Part |
| Units drawn live from 3D models | | Not yet |
| Shaders of your own | | Not yet |

## A faction's look and sound
| Patched in EA's client | In OCC | State |
|---|---|---|
| The radar's crest and the name under it | [Your factions](faction-data.md#a-factions-look-dataxmlfactions_modxml) | In OCC |
| The sidebar's scene and tab icons, and a choice of sidebar | [The same page](faction-data.md#a-look-the-player-picks); the tab icons are the scene's own | In OCC |
| The radar's power-up film and static | [The radar's pictures](faction-data.md#the-radars-pictures) | In OCC |
| The announcer lines the client plays | [The announcer's own lines](faction-data.md#the-announcers-own-lines) | In OCC |
| Skirmish music by faction | [A settings page](settings-page.md#settings-occ-carries-out-itself) | In OCC: the choice marked `Default` plays without the player choosing |
| Team colours by house in a mission | [`OCC_Get_Faction_Data`](faction-data.md#a-look-the-player-picks), or a [campaign's look](campaign-mod.md#look) | In OCC |

## Menus and the lobby
| Patched in EA's client | In OCC | State |
|---|---|---|
| A settings page of your own | [A settings page](settings-page.md), with a button on the main menu | In OCC |
| A main menu button | OCC has one for the mods' settings and one for their changelogs. [A button of your own](settings-page.md#in-a-menu-of-your-own) can open those, your settings page or your add-ons, and nothing else | Part |
| Any other screen of your own | | Not yet |
| Each AI's own difficulty | [AI difficulty](ai-difficulty.md) | In OCC |
| Extra official skirmish maps | [Skirmish maps](skirmish-maps.md) | Part |
| Tabs and headings in the lobby's map list | [Tabs and headings](skirmish-maps.md#tabs-and-headings) | In OCC |
| Factions beside the eight countries | [Factions of your own](own-factions.md) | In OCC, with a DLL |
| The lobby's list of factions and colours | [Factions and colours in the lobby](lobby-lists.md) | In OCC |
| A list of add-ons to switch on and off, and a notice in the menu | [A list of your mod's add-ons](add-ons.md) | In OCC |
| A faction encyclopedia | | Being built |
| Your mod's name and version on the main menu | | Being built |
| Your mod's logo on the main menu | [Your logo and version on the menu, and a window icon](menu-logo-and-icon.md) | In OCC |
| What's new after an update | [Tell players what's new](mod-news.md) | In OCC |
| A changelog in the game | [A changelog for your players](mod-changelog.md) | In OCC |

## Campaigns
| Patched in EA's client | In OCC | State |
|---|---|---|
| Missions of your own, on their own map and house | [Add a campaign](campaign-mod.md) | In OCC |
| Tabs, labels, "coming soon" and a picker page | [The same page](campaign-mod.md#group-and-tab) | In OCC |
| Briefing and score backdrops, and the sides' names | [The campaign's look](campaign-mod.md#look) | In OCC |
| Films from Tiberian Dawn's folder | [The film's name says its folder](../playing/campaigns.md#films-and-briefings) | In OCC |
| Co-op missions | | Not yet |

## Other players
| Patched in EA's client | In OCC | State |
|---|---|---|
| Online play for a mod | | Not yet: OCC has no multiplayer |
| A joiner taking an AI's colour | | Not yet, for the same reason |

## No need in OCC
| Patched in EA's client | Why not in OCC |
|---|---|
| Art split over several ZIPs, kept loaded from the splash on | OCC opens each frame's ZIP when it is wanted |
| Sprite frames compressed to save video memory | OCC loads art as it is first used, and [lets it go](../contract/how-occ-calls-your-dll.md#memory) when memory runs low |
| Another map's entry borrowed to start yours | OCC starts the file that the map's own entry names: [Skirmish maps](skirmish-maps.md) |
| Keys for a mod's own commands, by name | Your DLL lists them: [Key commands](key-commands.md) |

A patch that isn't here? [Tell us](../playing/reporting-problems.md) what it does.

## How it was verified
The patches are those in the [Field
Manual](https://gibbo101.github.io/remastered-modding-field-manual/engine/what-the-launcher-owns) and in Tiberian
Factions. OCC's side was read from its code at b37ce1ff, and each page says how it was checked. "Being built" means that
work on it has begun.
