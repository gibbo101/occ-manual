---
title: "Factions and colours in the lobby"
description: "Choose which factions the skirmish lobby offers, in which order, under which headings and with which tooltips, tie one to an add-on, and set the order of the players' colours, all in Pages_Mod.xml."
tags: [OCC, mod authors, lobby, factions, colours, Pages_Mod.xml, Factions, Heading, Unlisted, NeedsMod, Instead, Random, Colours]
holds_for: OCC 4fc83142
status: working
unproven: ["a match started from such a list", "a published mod using it"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Factions and colours in the lobby

## When you need this
Your mod turns Red Alert's countries into factions of its own, and the lobby should offer those alone, in your order.

![The lobby's faction list with headings and a tooltip](img/lobby-lists.jpg)

*The lists of two small mods, shown as one.*

## An example
In your mod's `Data/XML/Pages_Mod.xml`:

```xml
<?xml version="1.0"?>
<ModPages>
    <Lobby>
        <Factions Width="4">
            <Heading Text="THE OLD WAR"/>
            <Faction Name="Faction6"/>
            <Faction Name="Faction5" Tooltip="TEXT_MY_SOVIET_TIP"/>
            <Heading Text="THE NEW WAR"/>
            <Faction Name="Faction8" NeedsMod="My-HD-Art" Instead="Faction6"/>
            <Faction Name="Random"/>
            <Unlisted Name="Faction7" Instead="Faction5"/>
        </Factions>
        <Colours>
            <Colour Name="MULTI3"/>
            <Colour Name="MULTI1"/>
            <Colour Name="MULTI2"/>
        </Colours>
    </Lobby>
</ModPages>
```

- **Three colours mean three players at most.** List all eight for eight.
- **You list** the game's eight countries, [`Faction3` to
  `Faction10`](faction-data.md#a-factions-look-dataxmlfactions_modxml), `Random`, and [factions that your DLL
  adds](own-factions.md), by their names. A list alone can't add a ninth faction.
- **A row's picture** is the faction's `SmallIconName`, set in
  [`Factions_Mod.xml`](faction-data.md#a-factions-look-dataxmlfactions_modxml). The words of a `Heading` and a `Tooltip`
  are yours.
- **`Width`** makes the open list wider, up to 8 times. The game's is only as wide as an icon, so headings need it.
  One too long is written smaller.
- **`Rows`** makes it longer: how many rows it shows before it scrolls, up to 40. The game's shows nine. A list too tall
  for its place starts higher up, and is never taller than the window.
- **A faction from an add-on:** `NeedsMod` names the mod it comes with, by its folder or its name in `ccmod.json`. While
  that isn't loaded, the faction has no row.
- **`Instead`** is the faction it plays as meanwhile, for a player who had picked it before. Their pick comes back with
  its row. If that faction has no row either, its own `Instead` counts. Without any that has one, it is the first
  country in your list.
- **`Unlisted`** never has a row. A country you leave out needs no `Unlisted`, but a faction your DLL adds does: without
  it, it stands after the last faction of the list.

The same `Lobby` can [sort the maps into tabs](skirmish-maps.md#tabs-and-headings). Every attribute is on
[Pages_Mod.xml](../contract/pages-xml.md#factions-and-colours). OCC's example mod, `docs/examples/my-mod`, has such
lists too.

## What follows from your lists
- **Random** picks only among the factions with a row, those your DLL adds too.
- **The first colour** is the player's as the lobby opens.
- **How a colour looks** in the lobby comes from its [`RadarMapColor`](drawing.md#colours). A setting can let
  the player [change the colours](player-colours.md).
- **As many can play as you list colours**, since no two share one.
- **A computer player** starts as Russia, or as what Russia plays as in your list.

## Several mods with lists
The lists of all loaded mods are one:
- A faction stands where [the winning mod](how-mods-load.md#the-order) has it. Another mod's go under the heading of the
  same words, or under a new one at the end. Those without a heading go above the first one.
  Of two headings with the same words the first goes with the other mod's first, the second with its second.
- Its tooltip and `Instead`, and the list's `Width` and `Rows`, come from the first mod that gives them, from the
  winning one on.
- A faction with `NeedsMod` in one mod and none in another has a row. The first mod's tooltip then counts only if what
  it needs is there.
- `Unlisted` in the winning mod holds for all the others. In another mod it doesn't hide a faction that a mod before it
  lists.
- The colours are the winning mod's, then those that others add.

**A mod whose own game DLL doesn't play gives no factions and no colours**, and `NeedsMod` counts it as not loaded.

## When something doesn't show
`mod pages:` lines in `occ_client.log` say what was left out and why. `lobby: the factions and colours of … aren't
offered` names a mod whose DLL doesn't play. A list without any faction left gives the game's own.

## In EA's client
It passes over the file and offers its eight countries.

## How it was verified
Read from OCC's code at 4fc83142, whose tests cover the lists, their merging, needs and what plays instead, and the
finer points again at da54e0bdc. OCC's test notes have the lists of small mods seen in the lobby, with their tooltips.
Until OCC's public release the format may still change.
