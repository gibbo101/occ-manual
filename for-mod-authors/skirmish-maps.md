---
title: "Skirmish maps"
description: "Two ways to bring skirmish maps with a mod - as custom maps, which merge, or on the lobby's Official list, which takes a whole INSTANCES.XML - and how to sort the list into tabs with headings."
tags: [OCC, mod authors, skirmish maps, Data/Maps, INSTANCES.XML, CNCMAPPREVIEWDATA.XML, OverrideMapName, lobby, Pages_Mod.xml, MapTabs, MapGroup]
holds_for: OCC e3eba797
status: working
unproven: [a mod other than Tiberian Factions adding official maps, tabs of maps from a mod played with, a tab's button of a mod's own]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Skirmish maps

## When you need this
Your mod has skirmish maps, and in EA's client you [start them under another map's
entry](https://gibbo101.github.io/remastered-modding-field-manual/maps-and-lobby/new-maps-in-the-skirmish-list) or patch
the lobby.

## As custom maps
Put each `.mpr` in your mod's `Data/Maps`, with a `.tga` of the same name as its picture. They show on the lobby's
Custom tab, every mod's together. A map with fewer than two starts shows in red and can't be played. The other reasons,
and what leaves a map out, are on [Custom maps](../playing/custom-maps.md#what-the-list-shows).

For a map over 128 cells a side, set `NewINIFormat=4` or more in its `[Basic]` section, and its waypoints are read as
256 cells to a row.

## On the Official list
OCC lists what `INSTANCES.XML` lists, and **starts each map from its own file**:
1. Put the map in `CCDATA` as an `.INI`. Don't name it like the game's own, `SCM…EA.INI`: OCC can't tell when such a
   file is missing.
2. Add an entry to your copy of `Data/XML/INSTANCES.XML`:

   ```xml
   <Instance Name="Mobius_Red_Alert_Multiplayer_902_Map" Variant="Mobius_Red_Alert_Multiplayer_Base">
       <MaxPlayers>4</MaxPlayers>
       <LocationNameTextID>TEXT_MY_MAP</LocationNameTextID>
       <OverrideMapName>MYMAP.INI</OverrideMapName>
       <JSONDataText>{ "cnc_climate_text_id" : "TEXT_CNC_CLIMATE_DESERT",
                       "cnc_size_value" : 3306, "cnc_size_text_id" : "TEXT_CNC_SIZE_57X58" }</JSONDataText>
   </Instance>
   ```

   The `Variant` marks it as a skirmish map of Red Alert's. `OverrideMapName` is the file: letters, digits, `_`, `-` and
   dots, 64 at most. `JSONDataText` fills the list's climate and size.
3. Give `TEXT_MY_MAP` its words in a [`.csv` of yours](faction-data.md#text-any-csv-under-data). An entry without a
   `LocationNameTextID` isn't listed.
4. Add its starts to your copy of `Data/XML/CNCMAPPREVIEWDATA.XML`, under the entry's name, for the markers on the
   preview. The [Field
   Manual](https://gibbo101.github.io/remastered-modding-field-manual/maps-and-lobby/new-maps-in-the-skirmish-list) has
   the form.
5. Its picture is a texture with the entry's name.

**Both files replace the game's whole**, and only one mod's copy of each is read. So start from the game's, and expect
to clash with any other mod that has one.

**For a map with `NewINIFormat=4` or more,** give the starts at 256 cells to a row, as its waypoints are. OCC goes by
the map's own file.

An entry whose file is in no loaded mod's `CCDATA` is left out of the list, unless a mod has an archive there that OCC
can't read. The log then says `kept`.

## Tabs and headings
Your mod can sort the list into tabs of its own beside Official and Custom, with headings in them. Put this in your
`Data/XML/Pages_Mod.xml`:

```xml
<?xml version="1.0"?>
<ModPages>
    <Lobby>
        <MapTabs>
            <MapTab Name="Duels" Text="Duels">
                <MapGroup Header="Snow">
                    <Map Name="Mobius_Red_Alert_Multiplayer_2_Map"/>
                    <Map Name="Mobius_Red_Alert_Multiplayer_D9_Map"/>
                </MapGroup>
                <MapGroup Header="Grass">
                    <Map Name="Mobius_Red_Alert_Multiplayer_5_Map"/>
                </MapGroup>
            </MapTab>
        </MapTabs>
    </Lobby>
</ModPages>
```

![The lobby's map list with a tab of a mod's own](img/map-tabs.jpg)

- **A `Map`'s name is its entry's in `INSTANCES.XML`**, the game's or yours. The tab only sorts: a map that isn't on the
  Official list already must first [get there](#on-the-official-list). Custom maps can't be named.
- **A map is listed once.** One that a tab names leaves its place in Official.
- **To add to the end of Official**, use `<MapTab Name="Official">` with groups in it.
- **Mods share tabs by name.** Give `Name="Duels"` in a second mod, and its maps join the first's.
- **Keep the tab's text short.** OCC divides the row evenly between the buttons, and words too long end in dots.
- A map the lobby doesn't have is named in the log, and a tab with no map to show has no button.

The same `Lobby` can hold [the factions and colours](lobby-lists.md).

OCC's example mod, `docs/examples/my-mod`, has this tab. Every attribute, such as the tab's place or a button of your
own: [Pages_Mod.xml](../contract/pages-xml.md#tabs-of-maps). EA's client passes over the file, and lists the maps as
usual.

## State
Custom maps and tabs are in OCC. Until OCC's public release the tabs' format may still change. There is no file yet with
which several mods can each add official maps.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the list, both kinds of map, a missing file, and the tabs with their
merging and buttons. OCC's test notes have
custom maps from a folder and the Workshop played, and the example's tab seen in the lobby but not opened.
