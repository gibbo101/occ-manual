---
title: Your factions, text and art in data
description: A small example mod for OCC in four data files, then what each can hold - a faction's crest, name, match scene, radar pictures and announcer lines in Factions_Mod.xml, a look the player picks through OCC_Get_Faction_Data, text in any .csv, and more tileset files, Tiberian Dawn's among them, in Tilesets_Mod.xml.
tags: [OCC, mod authors, example mod, Factions_Mod.xml, FACTIONS.XML, crest, EVA, SFXMap, ScoreBarSet, score screen, RadarOnSheet, RadarStaticSheet, radar, ANIM_RADARON, OCC_Get_Faction_Data, ModText.csv, Tilesets_Mod.xml]
holds_for: OCC 4fc83142
status: working
unproven: [a DLL's own answer for ScoreBarSet or the radar's sheets, a mod's own TEXTURELIBRARY.GTL entry, a faction's radar film as the radar comes up, the example in EA's client, the example's quit line by ear (the log only), listed effects and overlays on screen]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Your factions, text and art in data

## When you need this
Your mod turns Red Alert's countries into factions of its own, and you want each to have its crest, name, sidebar and
announcer. Or your mod uses art Red Alert doesn't have, and you want it drawn without copying it. In OCC, a mod
does all of this with a few text files. [What OCC is and how it
starts](../getting-started/what-occ-is.md) comes first if you have never run it.

## An example to copy
This mod makes Spain look like GDI: Tiberian Dawn's GDI crest and a name of its own on the sidebar, and Tiberian
Dawn's announcer when you quit. It also gives every country Tiberian Dawn's construction vehicle. It has no game DLL
and no art of its own. Everything it shows is in every install of the Remastered Collection.

Make this folder, with the files below in it:

```
MyFaction/
    ccmod.json
    CCDATA/
        mplayer.ini
    Data/
        ModText.csv
        XML/
            Factions_Mod.xml
            Tilesets_Mod.xml
```

`ccmod.json` names the mod. It is the same file EA's client reads:

```json
{
    "name": "My Faction",
    "description": "Spain plays as GDI.",
    "author": "you",
    "load_order": 1,
    "version_high": 1,
    "version_low": 0,
    "game_type": "RA"
}
```

`Data/XML/Factions_Mod.xml` says what Spain looks and sounds like. `Faction3` is Spain:

```xml
<?xml version="1.0"?>
<ObjectTypeList>
    <ObjectTypeClass Name="Faction3">
        <EncyclopediaComponent>
            <ObjectNameTextID>TEXT_MY_FACTION</ObjectNameTextID>
            <DefaultIcons>
                <LargeIconName>UI_SIDEBAR_FACTIONLOGO_GDI.tga</LargeIconName>
            </DefaultIcons>
        </EncyclopediaComponent>
        <FactionComponent>
            <SFXMap>
                <entry> <key> BCT1 </key> <value> TDR_SFX_BATLCON1 </value> </entry>
            </SFXMap>
        </FactionComponent>
    </ObjectTypeClass>
</ObjectTypeList>
```

`Data/ModText.csv` holds the words for `TEXT_MY_FACTION`. Save it as UTF-16 LE with a byte order mark, "UTF-16 LE" in
Notepad's Save As, or EA's client can't read it. Keep the commas, and end the last line with a line break:

```csv
"TEXT ID","AUDIO TAG","CHARACTER","ENGLISH"
"TEXT_MY_FACTION",,,"MY GDI",
```

`Data/XML/Tilesets_Mod.xml` adds the game's own Tiberian Dawn vehicles to the art OCC knows, each name with `TD` in
front, so its `MCV` becomes `TDMCV`:

```xml
<?xml version="1.0"?>
<TilesetFiles>
    <File Prefix="TD">Tilesets\TD_Units.xml</File>
</TilesetFiles>
```

`CCDATA/mplayer.ini` makes the game ask for that name. It is a rules file the game reads as a skirmish starts, when the
lobby's Aftermath units are on:

```ini
[MCV]
Image=TDMCV
```

The rules know no countries, so every player's vehicle changes; a DLL can send a different name for each. Your file also
takes the place of the game's whole `mplayer.ini`, so the example loses the skirmish rules in it. In a real mod, add
these lines to a copy of the game's.

### Try it
Start OCC from a command prompt in the folder of `occ_client.exe`, with your own two paths:

```bat
set GAME=C:\Program Files (x86)\Steam\steamapps\common\CnCRemastered
set OCC_MENU=0
set OCC_MODS=C:\MyMods\MyFaction
set OCC_HOUSE=0
occ_client.exe "%GAME%" "%GAME%" SCM105EA.INI
```

`OCC_MENU=0` starts a match at once, `OCC_HOUSE=0` is Spain, and the first path is the folder of the game DLL, here the
stock one. [Running OCC](running-occ.md) has the rest of the command line.

- The construction vehicle in the middle is Tiberian Dawn's, a grey box with hazard stripes, not Red Alert's truck.
- Click it, then click it again, to deploy it. The sidebar slides in with the GDI crest, and `MY GDI` under it.
- Press Escape and quit from the menu. Tiberian Dawn's announcer says "Battle control terminated".

`occ_client.log`, beside the program, then has these lines:

```
mod: C:\MyMods\MyFaction
crest: UI_SIDEBAR_FACTIONLOGO_GDI.TGA
country name: MY GDI (TEXT_MY_FACTION)
launcher lines: 1 of the faction's own
```

To play it from the menus, put `MyFaction` in `Documents\CnCRemastered\Mods\Red_Alert` and start OCC from
a new command prompt, without the `OCC_` settings. Load it on the Mods page (Options, then Mods), press OK,
choose Restart Now and pick Spain in the lobby. If the match opens in the 1996 graphics, press Space.

> [!WARNING]
> Don't tick this example in EA's client. It doesn't read the two `_Mod.xml` files, so it has no art for
> `TDMCV`. A mod played in both keeps its tiles in copies of Red Alert's tilesets as well.

## A faction's look: `Data/XML/Factions_Mod.xml`
The file has the format of the game's own `FACTIONS.XML` and holds only what you change. Its entries go by
lobby country, or by the name of [a faction your DLL adds](own-factions.md):

| `Faction3` | `Faction4` | `Faction5` | `Faction6` | `Faction7` | `Faction8` | `Faction9` | `Faction10` |
|---|---|---|---|---|---|---|---|
| Spain | Greece | Russia | England | Ukraine | Germany | France | Turkey |

| Field | What it sets | Left out |
|---|---|---|
| `LargeIconName` | The crest over the radar: a loose texture in `Data/ART/TEXTURES/SRGB`, or a region of the UI atlas as in the example | The scene's own logo |
| `ObjectNameTextID` | The name under the crest, in the scenes that show one, and on the sidebar of [classic graphics](../playing/classic-graphics.md) as far as the old font has its letters | The country's name |
| `SmallIconName` | The icon in the lobby, the player list and the score screen | The country's flag |
| `Tooltip` | The tooltip of its row in the lobby, unless [the lobby's list](lobby-lists.md) has one | The country's |
| `TopLevelGUIListAlt` | The match scene, its entry marked `PrimaryScene`, and the scene the match's messages are drawn in, as `FACTIONS.XML` names them | The country's scenes |
| `SFXMap` | The faction's recordings of the lines OCC says itself, below | The stock lines |
| `ScoreBarSet` | The art of the faction's bars on a skirmish's score screen, below | Red for the Soviet countries, yellow for the rest |
| `RadarOnSheet`, `RadarStaticSheet` | What the radar plays as it comes up and goes down, and while it is jammed, below | The match scene's own, which are the game's unless a mod changed them |

Three more names under `GUIFileNames` in a `FactionComponent` give a faction scenes of its own: `DialogBox` for its
message box in a match, [`TacticalPauseMenu`](../playing/pause-menu.md#your-own-art) and `UI_LoadingScreen`. Each entry
is `<Entry><Key>DialogBox</Key><Value>MyMod/MyBox</Value></Entry>`, for `Data/ART/GUI/MyMod/MyBox.BUI`.

### In a campaign mission
A mission has one faction's look from its first screen to its last: the scene, crest, pause menu, briefing, score screen
and announcer. That is the one your DLL names, below, or else `Faction6`, England, for a mission played as an Allied
country and `Faction5`, Russia, for the USSR or Ukraine. The country's name isn't shown. Its loading screen is always
`Faction5`'s. A player who is no country, such as `GoodGuy`, takes the look of the side their campaign is on.

**[A mission of the player's own](../playing/own-missions.md)** looks like the country its map names in `Player`: that
country's own entry for Spain, Greece, USSR, England, Ukraine and France, and England's for Germany. A name that starts
with `Good` has Greece's look. One that starts with `Bad`, and any other, has the USSR's. A `Faction` from your DLL
comes before that here too.

### The names in your scene
OCC finds the parts of a match scene by their widgets' names: the radar, tabs, cameos, mission timer and the rest. Which
to keep is on [Your own match scene](match-scene.md).

### The announcer's own lines
Most announcer lines come from your DLL, which already picks their voice. These nine are the client's, and `SFXMap`
names a sound for each by its code:

| Code | The line |
|---|---|
| `MISNWON1`, `MISNLST1` | mission accomplished, mission failed |
| `BCT1` | battle control terminated |
| `SLCTTGT1` | select target |
| `NODEPLY1` | cannot deploy here |
| `REPAIR1` | repairing |
| `NOPOWR1` | insufficient power |
| `SAVE1`, `LOAD1` | a game saved, a game loaded |

The value is a sound event from the game's sound tables or your mod's: its whole name, as in the example, or its name
without `RAR_SFX_` or `RAC_SFX_` to follow the player's choice of voices. An empty value is silence. An event the tables
lack, or whose sample can't be found, plays the stock line. When OCC says each is on [Announcer lines OCC says
itself](../playing/announcer-lines.md).

### Score screen bars
`ScoreBarSet` goes in the `FactionComponent`, beside `SFXMap`, and names an art set in the game's `GUITEXTURESETS.XML`.
It matters when a faction plays as a country of the other side, such as a red one on Greece:

```
<FactionComponent>
    <ScoreBarSet>ScoreProgressBar_Red</ScoreBarSet>
</FactionComponent>
```

The game's own two are `ScoreProgressBar_Red` and `ScoreProgressBar_Yellow`. Any other set has to be of the
`Progress_Bar` kind with a `Filled_Middle`; one that isn't, or isn't there, gives the country's own bars. Every player's
row goes by their own faction.

### The radar's pictures
As a radar comes up, it plays a short film over its box; as it goes down, the same film plays backward. A jammed radar
loops a film of static. A faction can have its own of each, in its `FactionComponent`, and keeps them whichever sidebar
the player picks:

```
<FactionComponent>
    <RadarOnSheet>MY_RADAR_ON.tga</RadarOnSheet>
    <RadarStaticSheet>MY_RADAR_STATIC.tga</RadarStaticSheet>
</FactionComponent>
```

Each names one texture in `Data/ART/TEXTURES/SRGB`, a `.tga` or a `.dds` of that name, with every picture of the film
in a grid, left to right and then down. Leave one out to keep the usual film.

| Sheet | Grid | Pictures a second |
|---|---|---|
| `RadarOnSheet` | 4 across, 4 down | 24 |
| `RadarStaticSheet` | 2 across, 2 down | 24 |

To try it on the example above, add the first line to Spain's `FactionComponent` and make its sheet with this script
(Python with Pillow 10.1 or later), run in `Data/ART/TEXTURES/SRGB`, a folder you make first. Its pictures are numbered
0 to 15 on blue:

```python
from PIL import Image, ImageDraw

ACROSS, DOWN, WIDTH, HEIGHT = 4, 4, 416, 360
sheet = Image.new("RGBA", (ACROSS * WIDTH, DOWN * HEIGHT))
for n in range(ACROSS * DOWN):
    seen = 255 if n < 12 else 255 * (16 - n) // 5
    picture = Image.new("RGBA", (WIDTH, HEIGHT), (20, 60, 160, seen))
    ImageDraw.Draw(picture).text((130, 100), str(n), (255, 255, 255, seen), font_size=140)
    sheet.paste(picture, (n % ACROSS * WIDTH, n // ACROSS * HEIGHT))
sheet.save("MY_RADAR_ON.tga")
```

- **The map appears under the picture numbered 11**, so the pictures from there on should fade out, as the script's do.
- **The size is yours.** Each picture is stretched over the scene's place for it; the game's own are 830 by 720.
- **Another grid or speed** goes in your mod's `Data/ART/GUI/TEXTURELIBRARY.GTL`, in the format of the game's own file
  of that name in `CONFIG.MEG`, with only your sheets in it.
- **A sheet that isn't there**, or is too small for its grid, gives way to the scene's own, then to the game's.

### A look the player picks
If your mod has a setting for it, such as a choice of sidebar, your DLL answers instead of the file:

```cpp
#include "occ_mod.h"

OCC_API int32_t OCC_CALL OCC_Get_Faction_Data(int32_t house, const char* field, char* answer, int32_t room)
{
    if (house == 0 && strcmp(field, OCC_FACTION_SCENE) == 0 && My_Dark_Sidebar_Picked()) {
        return occ_put_text(answer, room, "Art/GUI/MY_Tactical.bui"); // Spain's
    }
    return 0; // the files decide
}
```

It needs [`OCC_Contract`](../contract/occ-exports.md#the-header) beside it, and the header `occ_mod.h` from there.

OCC asks for one field at a time, most of them as each match loads:

| Field | Asked for | Your answer |
|---|---|---|
| `Faction` | A mission, with the house the player has in it, 0 for Spain to 9 for Bad Guy | Whose look it has, such as `Faction4`, or a faction of your own by its name |
| `SceneName` | The faction whose look the match has, 0 for Spain to 7 for Turkey, or [your own](own-factions.md) by its number | The match scene, such as `Art/GUI/MY_Tactical.bui` |
| `LargeIconName`, `ObjectNameTextID`, `RadarOnSheet`, `RadarStaticSheet` | The same | As in the file |
| `DialogBox` | The same | The scene of the match's message boxes, such as `MyMod/MyBox` |
| `SFXMap.` with a code after it, such as `SFXMap.BCT1` | The same, for each of [the nine lines](#the-announcers-own-lines) | A sound event |
| `SmallIconName`, `ObjectNameTextID`, `Tooltip` | Every faction, once, as OCC starts, for the lobby | As in the file |
| `UnitTeamColor`, `StructureTeamColor` | Every house from 0 to 11 | A name from `CNCRATEAMCOLORS.XML` |
| `ScoreBarSet` | Every faction, as a skirmish ends | As in the file |

A setting on a [settings page](settings-page.md) can name the match scene without any code, and comes before the DLL.
Your answer comes before every file's, but for the colours a campaign's own [`TeamColours`](campaign-mod.md#look) give.
Return 0 for a field you leave to the files, and for any you don't know, as OCC may ask for more later. A 0 can't make a
line silent; an empty value in the file can.

## Text: any `.csv` under `Data`
OCC reads the same files as EA's client, merged by text ID across every mod, in the [player's
language](languages.md#your-text). The Field Manual has the format: [New text
strings](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/new-text-strings). OCC is more
forgiving: it shows rows that EA's client would lose or cut, and names each in its log's `text:` lines, by file and
line. Read them before you publish:

| The log says | Write |
|---|---|
| `its ID has no quotes`, `its text has no quotes` | Quotes round both |
| `its ID isn't in capitals` | `TEXT_MY_TANK`. OCC finds an ID in any case |
| `an empty column in quotes comes before its text` | `"TEXT_X",,,"Tank",`, with nothing at all for an empty column |
| `stock shows another column's text` | No quotes in the columns before the English one |
| `stock ends its text at the first quote inside it`, `its text opens with a quote` | No double quote inside a text |
| `nothing follows its last quote, where stock needs a comma or a Windows line end` | A comma at the end of each row |

**A line break** in a text is written `\n`. **To leave a row out,** delete it: in OCC a line that starts with `//` or
`;` is a comment, but EA's client still reads one whose ID is in quotes.

**Two rows with one ID** in your mod: the first counts, your files taken from A to Z. A row that EA's client would lose
gives way to any good one, another mod's too.

**A file isn't read** if it is over 16 MB, isn't UTF-16, or has a letter in its name that the player's Windows has no
code for, so name it in plain English letters.

"Stock" is EA's client. A file with more than 200 such rows has the first 200 named, then how many more there are.

## Art: `Data/XML/Tilesets_Mod.xml`
A tileset file ties a name and frame number to a texture. EA's client finds an object's art only in the files it
loads for Red Alert, so a mod has to add its tiles to copies of those. For OCC a mod can list files of its own, the
game's Tiberian Dawn ones, or both:

```
<TilesetFiles>
    <File Prefix="TD">Tilesets\TD_Units.xml</File>
    <File>Tilesets\My_Units.xml</File>
</TilesetFiles>
```

- **The path** is from `Data/XML`, and can't leave it: a mod's file, else the game's in `CONFIG.MEG`. A mod's file
  stands in for the whole of the game's file of that name.
- **`Prefix`** goes in front of each name in the file. Without one the names stay as they are.
- **A tile in Red Alert's own tilesets wins** over a listed one, a mod's copies of those included, so you can repaint a
  few and list the rest. That is why the example needs `TD`: Red Alert has an `MCV` too.
- **Everything** is drawn from it: the ground, smudges, overlays, objects and effects.
- **At most 64 files** are read, over all the mods.
- **Art of 256 pixels or more** needs [its name in the same file](drawing.md#how-big).

## Several mods at once
OCC takes each field, line, text and tile from the first mod that gives it, from the lowest `load_order` in `ccmod.json`
up, equal numbers by name, unless the player has set an order of their own. So an add-on can fill in one faction and
leave the rest alone.

## When something doesn't show
OCC skips what it can't use and falls back to the next source. `occ_client.log`, beside `occ_client.exe`, says so:

| The line starts | It is about |
|---|---|
| `mod:` | Each mod's folder, and whether it is there |
| `factions:` | A broken `Factions_Mod.xml` or an unknown faction |
| `crest:`, `country name:` | What the match shows |
| `radar movie:`, `radar static:` | The sheet each plays, whose it is, and any that couldn't be used |
| `launcher lines:` | The faction's announcer lines, and a code that is no line |
| `score:` | Among the score screen's other lines, the bars each player got, and why |
| `text:` | Rows in a `.csv` |

A tileset file that isn't there, or won't read, has a line with its name.

## How it was verified
Checked against OCC's code at 4fc83142, whose tests cover the entries by country, which mod's value wins, the DLL's
answers, the path rules and the rows of text. The log's words for a row were read at da54e0bdc. OCC's test notes have
the example above built from this page's own blocks and run with the stock DLL, both ways it describes: the vehicle,
crest and name showed, and the log named the quit line. The radar's example and a `RadarStaticSheet` were run the same
way. Those runs were on earlier builds. Tiberian Factions' own file gave the score bars. The C++ above has been built
into [Vanilla Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL and played in OCC at
d42c6b6a: Spain's sidebar was drawn from the scene it named.
