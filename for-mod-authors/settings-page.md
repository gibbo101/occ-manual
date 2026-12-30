---
title: A settings page
description: Let players change your mod's settings on a page of its own - Pages_Mod.xml, the scene and its widget names, how your DLL is told the choices or reads them, and the settings OCC carries out itself.
tags: [OCC, mod authors, settings, OCC_Set_Setting, Pages_Mod.xml, ModPages, SettingsPage, ini, SidebarScene, PowerMeter, Music, my-mod]
holds_for: OCC a891d694
status: working
unproven: [a DLL outside OCC's tests reading the file, a mod other than Tiberian Factions using it]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# A settings page

## When you need this
Your mod has rules or looks that players should be able to change, without editing a file.

You list the settings in one file and bring the page as a scene. OCC runs the page and writes the choices to an `.ini`
file. Your DLL is told them, or reads that file.

## Start from the example
[OCC's source](building-occ.md#get-the-source) has a whole mod: `docs/examples/my-mod`. Copy it to
`Documents\CnCRemastered\Mods\Red_Alert`, load it, restart, and press **Settings** on its row on the Mods page, or **My
settings** in its main menu. It has no DLL, so its choices are kept and change nothing.

| File | What it is |
|---|---|
| `Data/XML/Pages_Mod.xml` | The settings |
| `Data/ART/GUI/MY_SETTINGS.BUI` | The page |
| `Data/ART/GUI/RA_MAIN_MENU.BUI` | A plain main menu with a button to the page |
| `my_settings.json`, `my_menu.json` | What the two were [made from](scene-files.md) |
| `OCC_MENU_CREST.TGA`, `OCC_Icon.ico`, `my_pictures.py` | [A logo for the menu and a window icon](menu-logo-and-icon.md), and what draws them |

It also has [an add-on](add-ons.md) and [the lobby's lists](lobby-lists.md).

## The settings
```xml
<?xml version="1.0"?>
<ModPages>
    <SettingsPage Name="Settings" Title="My Mod" File="my_mod.ini" Scene="Art/GUI/My_Settings.bui">
        <Tab Text="Gameplay">
            <Category Text="Units" About="What units do by themselves" For="Match">
                <Setting Section="Harvester" Key="Flee" Text="Harvesters flee">
                    <Choice Value="1" Text="On" About="They drive home when shot at" Default="true"/>
                    <Choice Value="0" Text="Off" About="They keep harvesting"/>
                </Setting>
            </Category>
        </Tab>
    </SettingsPage>
</ModPages>
```

| Element | What to know |
|---|---|
| `SettingsPage` | `File` ends in `.ini` and doesn't start with `occ_`. Without a `Scene` the page isn't shown. `Folder` is explained below |
| `Tab` | Five at most. `Empty="Coming soon"` shows a tab with nothing in it |
| `Category` | `For="Match"` for what must be the same for every player, such as rules; `For="Player"` for looks. `Show="OneByOne"` picks one setting at a time |
| `Note` | A line under a category |
| `Setting` | 200 at most. `NeedsSection`, `NeedsKey` and `NeedsValue` make it depend on another; `NeedsMod` on a mod |
| `Choice` | Two or more. `Default="true"` marks the usual one, else the first |

Set `For` right even though OCC has no multiplayer yet: it will decide what every player must share.

A main menu scene of your own can open the page too: `<MenuButton Widget="My_Settings_Button" Opens="Settings"/>`,
beside the `SettingsPage`. A button of your own that no `MenuButton` names is grey, and its tooltip says "Not in OCC
yet". Without a scene of your own you can take [the game's Help button](../contract/pages-xml.md#the-help-button). A
setting that needs [an add-on of yours](add-ons.md#the-button-and-the-notice) can have a button to it.

## The scene
Lay it out as you like, with these names on what OCC fills. Numbers count from 0.

| Widget | |
|---|---|
| `Settings_Back`, `Settings_Defaults` | The buttons |
| `Settings_Tab<n>`, `Settings_Category<n>` | A button for each |
| `Settings_RowText<n>`, `Settings_RowAbout<n>` | A setting's name, and its line |
| `Settings_Choice<row>_<n>` | A button for each choice |
| `Settings_Title`, `Settings_Heading`, `Settings_Note<n>` | Words |
| `Settings_Need` | Why there is nothing to change |

- It must have `Settings_Back`, `Settings_Need`, and enough of the buttons and `Settings_RowText` for your longest tab,
  none of them inside something hidden, or inside another `Settings_` widget. `Settings_Plate` alone may hold others.
- For each button, `Settings_TabText<n>`, `Settings_TabOn<n>` and `Settings_TabGlow<n>` are its words, its words while
  picked and art shown while picked. The others follow the same pattern.
- Give no widget of your own a name that starts with `Settings_`.

The full list, with those for `OneByOne`, is on [Pages_Mod.xml](../contract/pages-xml.md#the-widgets).

## How your DLL gets the choices
**OCC can tell it:** export [`OCC_Set_Setting`](data-from-your-dll.md#be-told-the-players-settings), and each setting
comes before every match, those on their default too. Your DLL then reads no file in OCC.

**Or it reads the file,** as a DLL without that call does, and any DLL in EA's client.

### The file your DLL reads
```ini
[Harvester]
Flee=0
```

- **A setting on its default has no line.** Read it with the same default: `GetPrivateProfileIntA("Harvester", "Flee",
  1, path)`.
- **Read it in `CNC_Init`,** which comes before each match and before [each load of a
  save](../contract/how-occ-calls-your-dll.md#loading-a-save), and not as the DLL is loaded. The page opens only from
  the main menu, but the first match can use the copy of your DLL that OCC loaded before the menu opened.
- **The file is in the game's `CnCRemastered` folder**, such as `Documents\CnCRemastered\my_mod.ini`.
- **`Folder` must be the one your DLL reads.** With `Documents`, the usual one, that is `CnCRemastered` in the documents
  folder that Windows gives (`SHGetFolderPath`, `CSIDL_PERSONAL`). With `Profile` it is
  `%USERPROFILE%\Documents\CnCRemastered`. On most PCs they are the
  same, but not with OneDrive or moved documents, so a mistake doesn't show on yours.
- Other lines and comments in the file stay as they are.
- In EA's client there is no page. The player edits the file by hand there.

## Settings OCC carries out itself
A choice can name one of these, and your DLL has nothing to do:

| On the choice | What OCC does |
|---|---|
| `SidebarScene="Art/GUI/My_Dark_Tactical.bui"` | Draws the sidebar from that scene |
| `PowerMeter="Share"` or `"Fixed"` | A full meter is the power you make, or use if that is more; or 1500 as in EA's client |
| `Music="MY_MARCHES"` | Plays the event `RAR_MY_MARCHES` in skirmishes. The whole name works too. `NeedsTrack` names files it needs |

For the first and the last, the setting says for whom: `Factions="Faction6; Faction10"`, which is
England and Turkey. [All eight](faction-data.md), and [your DLL's own](own-factions.md) by their names.

## When something doesn't show
`mod pages:` lines in the log say what the file got wrong, by its line, and what the scene lacks. [Check your
mod](check-your-mod.md) says it without a start. A page that
lacks something has no Settings button.

## How it was verified
Read from OCC's code and its example at a891d694, whose tests read the example's own files. OCC's test notes have a page
of Tiberian Factions' used, and the example's main menu. The example's settings page hasn't been run for this page. A
DLL was told its settings [in another run](data-from-your-dll.md#how-it-was-verified).
