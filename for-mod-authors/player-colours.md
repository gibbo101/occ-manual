---
title: "Player colours the player picks"
description: "Let the player change the players' colours on your mod's settings page: a choice names a small file of colours, which OCC puts on top of the game's, with a whole example, what each field does, and what happens with several mods."
tags: [OCC, mod authors, player colours, team colours, PlayerColours, Pages_Mod.xml, Choice, CNCRATEAMCOLORS.XML, TeamColorTypeClass, MULTI1, HSVShift, LowerBounds, UpperBounds, RadarMapColor, my-settings]
holds_for: OCC da54e0bdc
status: working
unproven: ["picked player colours seen in the lobby or in a match"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Player colours the player picks

## When you need this
You want to offer other player colours, such as softer ones or a violet, and leave it to the player.

A choice on your [settings page](settings-page.md) names a file of colours. OCC puts it on top of the game's while that
choice is picked. Your mod needs no DLL for it.

If your mod should always have its own colours, you need no setting: put them in
[`CNCRATEAMCOLORS.XML`](../contract/data-files.md#the-games-files-that-occ-reads-from-a-mod).

## An example
It is in [OCC's source](building-occ.md#get-the-source), in `docs/examples/my-settings`. In a page of its
`Data/XML/Pages_Mod.xml`:

```xml
<Category Text="Colours" For="Player">
    <Setting Section="Looks" Key="Colours" Text="Player colours">
        <Choice Value="own" Text="The game's" Default="true"/>
        <Choice Value="violet" Text="Violet for the first" PlayerColours="My_Colours.xml"/>
    </Setting>
</Category>
```

And the whole of `Data/XML/My_Colours.xml`:

```xml
<?xml version="1.0"?>
<CNCRATeamColors>
    <TeamColorTypeClass Name="MULTI1">
        <LowerBounds><R>0.26</R><G>1</G><B>0</B></LowerBounds>
        <UpperBounds><R>0</R><G>1</G><B>0.22</B></UpperBounds>
        <HSVShift><X>0.45</X><Y>-0.1</Y><Z>0</Z></HSVShift>
        <RadarMapColor><R>0.6</R><G>0.2</G><B>1</B></RadarMapColor>
    </TeamColorTypeClass>
</CNCRATeamColors>
```

The player in the lobby's first colour, yellow in the game, is then violet. The lobby has the new colours as soon as the
settings page closes, and every match reads them again as it loads.

## The file
- **Only the colours you change.** `MULTI1` to `MULTI8` are the lobby's eight, in its order. A mission's countries go by
  names such as `GOOD` and `BAD`: [which when](drawing.md#colours). The rest stay as they were.
- **Each colour whole.** Yours takes the place of the game's of that name, so a field you leave out isn't filled from
  there.
- **Its name** has plain letters, digits, spaces, `.`, `_` and `-`, no space at either end, and ends in `.xml`. The file
  stands straight in your mod's `Data/XML`.

| Field | What it does |
|---|---|
| `LowerBounds`, `UpperBounds` | Which part of the art takes the colour. The example's pick out the green of the game's art. Needed |
| `HSVShift` | What that green becomes. `X` turns it round the colour wheel: 0.45 is the example's violet, 0.689 the game's red. `Y` is for how strong the colour is, `Z` for how bright. Needed |
| `RadarMapColor` | The colour [apart from the art](drawing.md#colours), such as in the lobby and on the radar |

The format is that of the game's own `CNCRATEAMCOLORS.XML`, [which has more
fields](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/overriding-launcher-data#example-team-colours).

**A `Variant`** names another colour, and takes from it the fields it doesn't set itself. If one of the game's colours
is a `Variant` of one in your file, it takes them from yours.

## Good to know
- **Only this player sees them.** They go into no save either. So the category is `For="Player"`. Your DLL is told
  [which choice was picked](data-from-your-dll.md#be-told-the-players-settings), but not the colours.
- **`Factions` on the setting makes no difference.** The colours are for every match.
- **[Classic graphics](../playing/classic-graphics.md) keep the 1996 colours,** as your DLL draws that picture.
- **With several mods** every mod's choice counts, colour by colour. Where two change the same one, [the winning
  mod's](how-mods-load.md#the-order) is seen. Of two settings in one mod, it is the first one's.
- **It stays a file.** Your DLL can give the settings page with [`OCC_Get_Data`](data-from-your-dll.md), but not this.
- **EA's client** doesn't know `PlayerColours`.

## When a colour doesn't change
A file that is missing or can't be read changes nothing.

| In `occ_client.log` | |
|---|---|
| `mod settings: player colours from …` | The file that was picked |
| `mod settings: … gives no player colours: …` | It isn't there, or can't be read, and why |
| `mod pages: … PlayerColours="…" is no .xml file's name …` | [The name](#the-file) can't be used |

[`--check`](check-your-mod.md) finds more: a colour or a field that doesn't exist, a part that is no number, such as
`0,45` for `0.45`, and a colour without its bounds or its `HSVShift`.

## How it was verified
Read from OCC's code and its example at da54e0bdc. OCC's tests cover the file, the order of several, what `--check`
finds, and the example's settings page. No match with it has been seen yet. Until OCC's public release the format may
still change.
