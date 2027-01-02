---
title: OCC manual
description: How OpenConquerClient (OCC), an open-source client for C&C Remastered, works - for players, mod authors, people who build it, and agents.
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# OCC manual

OpenConquerClient, OCC for short, is an open-source client for the Command & Conquer Remastered Collection. It takes
the place of EA's closed client: it draws the game, plays Red Alert's skirmishes and campaigns, and runs the mods
made for EA's client.

**OCC isn't out yet:** neither its Workshop page nor its source is public. This manual is here ahead of it, for people
who want to see what is coming or get a mod ready.

![A fight in the first Allied mission, played in OCC](img/match.jpg)

This manual is for players, for people who make mods, for people who build OCC, and for agents that work with it.

- **New to OCC?** [Why use OCC?](getting-started/why-use-occ.md)
- **Want to play?** [Installing OCC](getting-started/installing.md)
- **Have a mod?** [Integrating a mod](for-mod-authors/integrating-a-mod.md)

There is no LAN or online play yet: [What isn't in OCC yet](playing/what-doesnt-work.md).

**This manual is for OCC itself:** playing in it, its options and mod order, and what a mod can do in it that the usual
game doesn't allow. **For making a mod**, and for anything about EA's own client, see the
[Red Alert Remastered Modding Field Manual](https://gibbo101.github.io/remastered-modding-field-manual/).

> [!IMPORTANT]
> **AI tooling, and using what's here**
>
> This manual is written and kept up to date with an AI assistant (Anthropic's Claude). It drafts each page from OCC's
> own notes and code. As work on OCC turns up new lessons, it adds them here and revises the pages they affect. Gibbo101
> reviews every change, and every claim is checked against OCC or the game's source before it goes in. Even so, mistakes
> can get through. If something here is wrong, please [open an issue](https://github.com/gibbo101/occ-manual/issues);
> [Contributing](CONTRIBUTING.md) says what helps, and how to add a finding of your own.
>
> Everything here is provided as-is, with no warranty. Back up your game and saves before you try anything. You use these
> techniques at your own risk.

## How to read a page
- **"Holds for OCC e3eba797"** names the version of OCC's source that a page was checked against, by the first letters
  of its commit. The same letters stand under Exit Game on OCC's main menu.
- **"Unproven"** lists what was read from OCC's code but not yet seen to work. The most important are on
  [Still open](still-open.md).
- **"How it was verified"**, at the end, says what each claim rests on. OCC's test notes are the record its maker keeps
  of what was run and seen. They aren't public.

Found a mistake, or tried something unproven? [How to tell us](CONTRIBUTING.md).

## Pages

### Getting started
- [Why use OCC?](getting-started/why-use-occ.md)
- [What OCC is and how it starts](getting-started/what-occ-is.md)
- [How OCC compares with EA's client, in figures](getting-started/beside-eas-client.md)
- [Installing OCC](getting-started/installing.md)
- [Your first mod in OCC](getting-started/your-first-mod.md)

### For mod authors
- [Integrating a mod](for-mod-authors/integrating-a-mod.md)
- [An example mod with a DLL](for-mod-authors/example-dll-mod.md)
- [Check your mod](for-mod-authors/check-your-mod.md)
- [Where a slow match spends its time](for-mod-authors/slow-matches.md)
- [Instead of a patch](for-mod-authors/instead-of-a-patch.md)
- [What your mod can expect in OCC](for-mod-authors/what-to-expect.md)
- [How mods load and merge](for-mod-authors/how-mods-load.md)
- [How OCC and your mod fit together](for-mod-authors/plugging-occ-in.md)

### The contract
What a mod may code against.
- [What a mod can rely on](contract/rules.md)
- [How OCC drives your DLL](contract/how-occ-calls-your-dll.md)
- [The calls OCC adds](contract/occ-exports.md)
- [A mod's folder](contract/mod-folder.md)
- [Data files](contract/data-files.md)
- [Factions_Mod.xml](contract/factions-xml.md)
- [Campaigns_Mod.xml](contract/campaigns-xml.md)
- [Pages_Mod.xml](contract/pages-xml.md)

### For mod authors: what OCC adds, page by page
- [What OCC adds for mods](for-mod-authors/what-occ-adds.md)
- [Add a campaign](for-mod-authors/campaign-mod.md)
- [A settings page](for-mod-authors/settings-page.md)
- [A list of your mod's add-ons](for-mod-authors/add-ons.md)
- [Your logo and version on the menu, and a window icon](for-mod-authors/menu-logo-and-icon.md)
- [A changelog for your players](for-mod-authors/mod-changelog.md)
- [Tell players what's new](for-mod-authors/mod-news.md)
- [Your factions, text and art in data](for-mod-authors/faction-data.md)
- [Factions of your own](for-mod-authors/own-factions.md)
- [Data and settings from your DLL](for-mod-authors/data-from-your-dll.md)
- [Keys and superweapon clicks](for-mod-authors/keys-and-superweapons.md)
- [Key commands](for-mod-authors/key-commands.md)
- [Mouse pointers](for-mod-authors/mouse-pointers.md)
- [Aiming and placing](for-mod-authors/aiming-and-placing.md)
- [Sidebar buttons](for-mod-authors/sidebar-buttons.md)
- [Your own match scene](for-mod-authors/match-scene.md)
- [AI difficulty](for-mod-authors/ai-difficulty.md)
- [Large maps](for-mod-authors/large-maps.md)
- [Skirmish maps](for-mod-authors/skirmish-maps.md)
- [Factions and colours in the lobby](for-mod-authors/lobby-lists.md)
- [Player colours the player picks](for-mod-authors/player-colours.md)
- [More art](for-mod-authors/more-art.md)
- [Fades of the map](for-mod-authors/map-fades.md)
- [Build keys](for-mod-authors/build-keys.md)
- [Moving pictures](for-mod-authors/moving-pictures.md)
- [Ambience](for-mod-authors/ambience.md)
- [Make a scene file](for-mod-authors/scene-files.md)
- [How the map is drawn](for-mod-authors/drawing.md)
- [Sound](for-mod-authors/sound.md)
- [Languages](for-mod-authors/languages.md)

### For mod authors: running and building
- [Running OCC by hand](for-mod-authors/running-occ.md)
- [Building OCC](for-mod-authors/building-occ.md)

### Playing
- [Mouse, keys and scrolling](playing/controls.md)
- [The skirmish lobby](playing/skirmish-lobby.md)
- [The options, page by page](playing/options.md)
- [Accessibility mode and the word filter](playing/accessibility.md)
- [Mods and their order](playing/mods.md)
- [Screens and windows](playing/screens.md)
- [Classic graphics](playing/classic-graphics.md)
- [Game speed](playing/game-speed.md)
- [The pause menu](playing/pause-menu.md)
- [Saving and loading](playing/saves.md)
- [Campaigns](playing/campaigns.md)
- [Custom and Workshop maps](playing/custom-maps.md)
- [Missions of your own](playing/own-missions.md)
- [The bonus gallery](playing/bonus-gallery.md)
- [Music](playing/music.md)
- [Tooltips](playing/tooltips.md)
- [Messages and the match's end](playing/messages-and-game-over.md)
- [Announcer lines OCC says itself](playing/announcer-lines.md)
- [Marks on objects](playing/marks-on-objects.md)
- [Cloaked objects](playing/stealth.md)
- [Linux and the Steam Deck](playing/linux-and-steam-deck.md)
- [Turning OCC off](playing/turning-occ-off.md)
- [What isn't in OCC yet](playing/what-doesnt-work.md)
- [When something goes wrong](playing/reporting-problems.md)

### For agents
- [Testing OCC without a person at the screen](for-agents/testing-occ.md)

### About this manual
- [Still open](still-open.md)
- [Contributing](CONTRIBUTING.md)

## Licence
The text is licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/): use it as you like, as long as you
credit the OCC manual. OCC itself is under the GPL v3. Command & Conquer is a trademark of Electronic Arts.
