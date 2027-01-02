---
title: What OCC adds for mods
description: Every way OCC gives a mod to add something, with its page and whether there is an example to copy; and what a mod had to patch in EA's client before.
tags: [OCC, mod authors, index, extensions, examples, campaigns, settings page, factions, tilesets, patches]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# What OCC adds for mods

## When you need this
You want your mod to do something that EA's client has no way for, or you patch that client today and look for a way
without.

EA's client ignores most of these, so a mod that uses them still loads there, without that part. Each page says where
that is different.

| You want | Page | Example to copy |
|---|---|---|
| Campaigns of your own on Mission Select | [Add a campaign](campaign-mod.md) | Whole mod, in OCC's source |
| Settings for the player, with a button on the main menu | [A settings page](settings-page.md) | Two whole mods, in OCC's source |
| A changelog the player can read in the game | [A changelog for your players](mod-changelog.md) | File on the page; in OCC's source |
| A DLL that is told the player's settings, or holds OCC's data files itself | [Data and settings from your DLL](data-from-your-dll.md) | Code on the page |
| A list of your mod's add-ons, with a notice in the menu | [A list of your mod's add-ons](add-ons.md) | In the settings page's mod; code on the page |
| Your mod's logo on the main menu, and its icon in the taskbar | [Your logo and version on the menu, and a window icon](menu-logo-and-icon.md) | In the settings page's mod |
| A word to your players about what an update brought | [The changelog](mod-changelog.md#whats-new) does it; or [News](mod-news.md) | File on the page |
| A faction's crest, name, sidebar, radar and announcer | [Your factions, text and art in data](faction-data.md) | Whole mod, on the page |
| Your mod's name and version on its own main menu | [Your mod's name and version](menu-logo-and-icon.md#your-mods-name-and-version) | Both lines on the page |
| Factions beside the eight countries | [Factions of your own](own-factions.md) | Whole mod, on the page |
| A look the player picks, or your DLL decides | [The same page](faction-data.md#a-look-the-player-picks) | Code on the page |
| Your own deploy and camera keys, one-click superweapons | [Keys and superweapon clicks](keys-and-superweapons.md) | Code on the page |
| A pointer for each superweapon, without a DLL | [Mouse pointers](mouse-pointers.md#a-pointer-for-each-superweapon) | File on the page |
| Mouse pointers of your own | [Mouse pointers](mouse-pointers.md) | [Whole mod](example-dll-mod.md), in OCC's source; code on the page |
| Range rings while placing or aiming, and other marks for one player | [Aiming and placing](aiming-and-placing.md) | [Whole mod](example-dll-mod.md), in OCC's source |
| Buttons beside Repair and Sell | [Sidebar buttons](sidebar-buttons.md) | Code on the page |
| A sidebar of your own, and the names to keep in its scene | [Your own match scene](match-scene.md) | Names on the page |
| Each AI's own difficulty | [AI difficulty](ai-difficulty.md) | Code on the page |
| Maps over 128 cells a side, skirmish maps | [Large maps](large-maps.md), [skirmish maps](skirmish-maps.md) | Code on the page |
| Which factions and colours the lobby offers | [Factions and colours in the lobby](lobby-lists.md) | In the settings page's mod |
| Player colours the player can change | [Player colours the player picks](player-colours.md) | In the settings page's mod; whole file on the page |
| Tabs and headings for maps in the lobby | [Tabs and headings](skirmish-maps.md#tabs-and-headings) | In the settings page's mod |
| Tileset files of your own, Tiberian Dawn's art, art larger than 255 pixels, new theatres, packed art, see-through units | [More art](more-art.md) | Parts on the page |
| Another fade, or none, when a sound plays | [Fades of the map](map-fades.md) | One file, on the page |
| Commands of your own with a key, and other keys for the game's | [Key commands](key-commands.md) | Code on the page |
| Keys for your own buildings and units | [Build keys](build-keys.md) | Parts, on the page |
| Moving pictures of your own in place of the game's, and films on the score screens | [Moving pictures](moving-pictures.md) | None yet |
| An ambience for a map | [Ambience](ambience.md) | Parts, on the page |
| Lines at set times in a mission | [Campaigns](../playing/campaigns.md#lines-at-set-times) | Part, on the page |
| Your own list for the bonus gallery | [The bonus gallery](../playing/bonus-gallery.md#a-list-of-your-mods-own) | None yet |
| Music on the loading screen | [Music](../playing/music.md#your-own-music) | None yet |
| To know which part of your DLL makes a match slow | [Where a slow match spends its time](slow-matches.md) | Nothing to do: OCC's log says it |
| A screen made without a scene editor | [Make a scene file](scene-files.md) | In the settings page's mod |

The whole mods are in [OCC's source](building-occ.md#get-the-source), which OCC's Workshop copy holds as a zip.

Parts and single files on these pages show the format. Unless a page says otherwise, they haven't been run as written.

**The formats and calls may still change** until OCC's public release. To find mistakes without a start: [Check your
mod](check-your-mod.md). If something is missing or unclear, that is worth [reporting](../playing/reporting-problems.md)
as much as a fault.

## How it was verified
The list was gathered from OCC's code and design notes at b37ce1ff.
