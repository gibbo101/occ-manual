---
title: "Data and settings from your DLL"
description: "Two calls that spare a mod with a game DLL its data files - OCC_Get_Data gives OCC the text of Pages_Mod.xml or another of its data files, and OCC_Set_Setting tells the DLL what the player chose on the mod's settings page - with a small example that builds, when each call comes, and what the log says."
tags: [OCC, mod authors, OCC_Get_Data, occ_put_data, OCC_Set_Setting, data files, Pages_Mod.xml, changelog.txt, settings, ini, DLL]
holds_for: OCC b37ce1ff
status: working
unproven: ["any file but Pages_Mod.xml and changelog.txt from a DLL in a run", "the example's DLL in a match"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Data and settings from your DLL

## When you need this
Your mod has a game DLL, and you want it to say what OCC's data files say, or to know what the player chose on your
settings page without reading a file.

**Files and calls are equal ways.** What a [data file](../contract/data-files.md#the-files-only-occ-reads) of OCC's can
do, the same text from your DLL does too. **A mod without a DLL uses the files,** and needs nothing on this page. With
a DLL, take what suits you, file by file:

| | A file | Your DLL |
|---|---|---|
| To change a word | Edit it and start OCC again | Build the DLL again |
| [OCC's check](check-your-mod.md) | Reads it | Can't, as it never runs a DLL |
| The text | Is the same for everyone | Can be put together by your code |

The two calls don't need each other. A settings page from a file can have its choices told to the DLL, too.

## An example to copy
This DLL has a settings page with one choice, and does what the player chose: over open ground the pointer is the arrow
or a target. Save it as `my_settings.c` in `examples/dll-mod` of [OCC's source](building-occ.md#get-the-source):

```cpp
#include "occ_mod.h"

#include <string.h>

/* What would stand in Data/XML/Pages_Mod.xml. */
static const char PAGES[] =
    "<ModPages>\n"
    "  <SettingsPage Name=\"Settings\" Title=\"My Mod\" File=\"my_mod.ini\">\n"
    "    <Tab Text=\"Looks\">\n"
    "      <Category Text=\"Pointer\" For=\"Player\">\n"
    "        <Setting Section=\"MyMod\" Key=\"Pointer\" Text=\"Over open ground\">\n"
    "          <Choice Value=\"arrow\" Text=\"Arrow\" Default=\"true\"/>\n"
    "          <Choice Value=\"target\" Text=\"Target\"/>\n"
    "        </Setting>\n"
    "      </Category>\n"
    "    </Tab>\n"
    "  </SettingsPage>\n"
    "</ModPages>\n";

static int shows_target = 0;

OCC_API uint32_t OCC_CALL OCC_Contract(uint32_t client_version)
{
    return OCC_CONTRACT;
}

OCC_API int32_t OCC_CALL OCC_Get_Data(const char* name, int32_t from, char* answer, int32_t room)
{
    if (strcmp(name, "Pages_Mod.xml") == 0) {
        return occ_put_data(answer, room, PAGES, from);
    }
    return 0; /* no text for this one, so its file counts */
}

OCC_API void OCC_CALL OCC_Set_Setting(const char* section, const char* key, const char* value)
{
    if (strcmp(section, "MyMod") == 0 && strcmp(key, "Pointer") == 0) {
        shows_target = strcmp(value, "target") == 0;
    }
}

OCC_API int32_t OCC_CALL OCC_Get_Pointer(const OccHeld* held, int32_t cell_x, int32_t cell_y,
                                         const char* client_pointer, char* answer, int32_t room)
{
    if (shows_target && strcmp(client_pointer, "POINTER_NORMAL") == 0) {
        return occ_put_text(answer, room, "POINTER_PLAYER_SUPERWEAPON");
    }
    return 0;
}
```

1. Make a folder `My_Settings` there, with a `ccmod.json` [like this one](own-factions.md#an-example-to-copy).
2. Build it, with MinGW:

   ```bash
   i686-w64-mingw32-gcc -O2 -s -shared -I../../include my_settings.c pass_on.c -o My_Settings/Data/RedAlert.dll
   ```

3. Copy `My_Settings` to `Documents\CnCRemastered\Mods\Red_Alert`, tick it on [Options > Mods](../playing/mods.md) and
   restart. **Mods Settings** in the main menu opens its page, which is [OCC's own](settings-page.md#on-occs-own-page).
   A [scene](settings-page.md#a-scene-of-your-own) for it would stay a file.

`pass_on.c` hands EA's calls to the game's own DLL: [An example mod with a DLL](example-dll-mod.md). In a DLL built from
EA's source, leave it out.

## Give a data file's text
Export `OCC_Get_Data`. OCC asks for each of its seven files by name:

| `name` | |
|---|---|
| `Pages_Mod.xml` | [Settings](settings-page.md), [add-ons](add-ons.md), [the lobby's lists](lobby-lists.md) and [tabs of maps](skirmish-maps.md#tabs-and-headings) |
| `Factions_Mod.xml` | [A faction's look and sound](faction-data.md) |
| `Campaigns_Mod.xml` | [Campaigns](campaign-mod.md) |
| `Tilesets_Mod.xml` | [More tileset files](more-art.md) |
| `MapFades_Mod.xml` | [Fades of the map](map-fades.md) |
| `WeaponPointers_Mod.xml` | [A pointer for each superweapon](mouse-pointers.md#a-pointer-for-each-superweapon) |
| `changelog.txt` | [The mod's changelog](mod-changelog.md), which is plain text. A file in the player's language comes before it |

- **Return the text in the file's own format.** `occ_put_data(answer, room, text, from)` does the copying: OCC asks for
  a long text in parts, and `from` says where the next begins. Return 0 for a name you give no text for.
- **Your text takes the place of that file in your own mod.** A copy on the disk isn't read then. Among [other
  mods](how-mods-load.md) nothing changes: yours counts where your mod stands.
- **Only OCC's own seven.** EA's files, and the pictures, scenes, sounds and maps that a text names, stay files.
- **OCC asks once, as it starts,** before `CNC_Init` and before any `CNC_Add_Mod_Path`. So have the text ready in your
  code, and don't make it depend on a setting: none has been told yet.
- **At most 1 MB,** as UTF-8, and sound XML for the six that are. If it isn't, the log says why and the mod's own file
  counts.

**While you write it, keep it as a file.** [`--check`](check-your-mod.md) then finds the misspelt names. Once it is
right, move it into the DLL. Visual C++ takes no single string over 65,535 bytes, so put a longer text in an array of
characters with a 0 at its end.

## Be told the player's settings
Export `OCC_Set_Setting`. OCC calls it **once for each setting on your mod's page**, with the setting's `Section` and
`Key` and the `Value` of the choice.

- **Before each match starts, restarts or is loaded,** skirmish or mission, on the fresh copy of your DLL that plays it.
  The choices are those of that moment.
- **Settings on their default come too,** and so does one that can't be used now, such as for want of an add-on, with
  its default. So you need no defaults of your own in a match.
- **It comes before `CNC_Init`,** so nothing of the game is set up yet. Note the value, and use it once the rules are
  read.
- **Give each setting a section and key of its own.** They are all your DLL gets. Of two with the same pair only the
  first on the page is told.
- **After a load it is today's choice,** and not that of the day the match was saved. A rule of the match [belongs in
  the save](../contract/how-occ-calls-your-dll.md#what-that-asks-of-your-code) too.
- **Copy what you keep.** The three texts are there only during the call.
- **Not at the main menu.** The copies of your DLL that answer there are told nothing, and hold your code's first
  values.

**OCC still writes the `.ini` file,** and `File` is still needed on the page. A DLL without the call [reads that
file](settings-page.md#the-file-your-dll-reads).

**In EA's client** neither call is made, and there is no page. If your mod is for both, read the `.ini` in `CNC_Init`
when no setting was told before it.

## When something doesn't show
| `occ_client.log` says | It means |
|---|---|
| `data: the game DLL's Pages_Mod.xml, 406 bytes, is read in place of any in …` | Your text is used |
| `data: the game DLL's … isn't taken, as it can't be read: …` | It isn't sound XML. The rest says why, and on which line |
| `… isn't taken, as it has … bytes, more than the 1048576 there is room for` | It is too long |
| `… isn't taken, as its length changed from one part to the next` | You returned something else than the whole text's length each time |
| `… isn't taken, as there is a 0 in the middle of it` | As it says. One at the end does no harm |
| `data: … isn't read, as the DLL is in none of the loaded mods` | OCC was started with a DLL outside a loaded mod's `Data` folder |
| `settings: 1 told to the game DLL` | How many settings came, at each start, restart and load |
| `mod pages: … the page Settings shows on OCC's own page, as …` | The page names [a scene](settings-page.md#a-scene-of-your-own) that isn't there or lacks something. Its settings are told all the same |

No `data:` line at all means that OCC has no text from you: check that the DLL exports
[`OCC_Contract`](../contract/occ-exports.md#the-header), and the file's name in your code.

What is wrong inside the text is in the log as for a file: [`mod pages:`](settings-page.md#when-something-doesnt-show)
and the like, with its line.

## How it was verified
Read from OCC's code and header at 4fc83142, whose tests cover the parts of a text, what isn't taken, which mod it
counts for, which settings are told, and when. A DLL with both calls was run in a build that led up to that commit. The
lobby's list was the one in its text, and at a start, a restart and a load it was told the choice in the `.ini` file and
the other setting's default. In later builds, up to one shortly before b37ce1ff, the settings a DLL gave were seen on
OCC's own page, with a choice changed there, and another DLL's changelog was told under What's New.

The example was built with the line above, and OCC's own code read its text without a slip. Its calls were tried by
themselves with OCC's own reader, in one part and in many. It hasn't been played.
