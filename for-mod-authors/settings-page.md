---
title: A settings page
description: "Let players change your mod's settings under Mods Settings on OCC's main menu: one file, Pages_Mod.xml, for a page OCC draws itself, or a scene of your own, a button in your own menu, how your DLL is told the choices or reads them, and the settings OCC carries out itself."
tags: [OCC, mod authors, settings, OCC_Set_Setting, Pages_Mod.xml, ModPages, SettingsPage, ini, SidebarScene, PowerMeter, Music, PlayerColours, Mods Settings, MenuButton, ModsSettings, ModsChangelog, my-settings, my-mod]
holds_for: OCC 3c5e01a5f
status: working
unproven: ["a DLL outside OCC's tests reading the file", "the page of the example my-mod on the screen", "a mod with several pages on the screen"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# A settings page

## When you need this
Your mod has rules or looks that players should be able to change, without editing a file.

You list the settings in one file. OCC then has a **Mods Settings** button on the main menu, shows your settings on a
page of its own, and writes the choices to an `.ini` file. Your DLL is told them, or reads that file. If you want the
page to have your own look, you bring it as a scene.

## Start from an example
[OCC's source](building-occ.md#get-the-source) has two whole mods. Copy one to
`Documents\CnCRemastered\Mods\Red_Alert`, load it on the Mods page and restart. Neither has a DLL, so the choices are
kept and change nothing, but for the player colours of `my-settings`, which OCC changes itself.

| | `docs/examples/my-settings` | `docs/examples/my-mod` |
|---|---|---|
| What it shows | The least that settings need | A page in a scene of its own |
| To open it | **Mods Settings** in the main menu | **My settings** in its own main menu, or **Settings** on its row on the Mods page |
| The settings | `Data/XML/Pages_Mod.xml` | `Data/XML/Pages_Mod.xml` |
| Its scenes | None | `Data/ART/GUI/MY_SETTINGS.BUI`, the page, and `RA_MAIN_MENU.BUI`, a plain main menu with a button to it. `my_settings.json` and `my_menu.json` are what the two were [made from](scene-files.md) |
| What else is in it | [A changelog](mod-changelog.md), and [a file of player colours](player-colours.md) | [A logo for the menu and a window icon](menu-logo-and-icon.md), with `my_pictures.py` that draws them, [an add-on](add-ons.md) and [the lobby's lists](lobby-lists.md) |

## The settings
This is a whole `Data/XML/Pages_Mod.xml`, and all a mod needs beside its `ccmod.json`:

```xml
<?xml version="1.0"?>
<ModPages>
    <SettingsPage Name="Settings" Title="My Mod" File="my_mod.ini">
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
| `SettingsPage` | `File` ends in `.ini` and doesn't start with `occ_`. `Scene` names [a scene of your own](#a-scene-of-your-own). `Folder` is explained [below](#the-file-your-dll-reads) |
| `Tab` | Five at most. `Empty="Coming soon"` shows a tab with nothing in it |
| `Category` | `For="Match"` for what must be the same for every player, such as rules; `For="Player"` for looks. `Show="OneByOne"` picks one setting at a time |
| `Note` | A line under a category |
| `Setting` | 200 at most. `NeedsSection`, `NeedsKey` and `NeedsValue` make it depend on another; `NeedsMod` on a mod |
| `Choice` | Two or more. `Default="true"` marks the usual one, else the first |

Set `For` right even though OCC has no multiplayer yet: it will decide what every player must share.

## Where players find it
**Mods Settings** is on the main menu, over Exit Game, while a loaded mod has settings.

- **With one such mod** it opens that mod's page, and Back leads to the menu.
- **With several** it opens a list of them, each with its number of settings. Back leads from a page to the list, and
  from there to the menu.
- **Your mod's row on the [Mods page](../playing/mods.md)** has a **Settings** button too, which leads back there. If
  yours has several rows in the list, that button opens a list of those alone.
- **If your mod has several pages,** each with a `Scene` has a row of its own in the list, with its `Title` under the
  mod's name. Those without one share a row and a page. The list then shows even if yours is the only mod.

The list has the `name` from your `ccmod.json`, and the page its `Title`. Best give both the same words.

**It opens only from the main menu,** not during a match.

## On OCC's own page
Without a `Scene` your settings are on a page that OCC makes in the look of the Options screen. If your mod has an
Options screen of its own, it takes that look.

- **Your tabs** are across the top. A single one isn't shown.
- **All of the open tab** is one list that scrolls: each category under its name, with its `About` and notes, then its
  settings.
- **A setting** has its choices beside its name, two to a line, with a round mark at each, and under it what the
  picked one does. There is always room for the longest of these lines, so what is below stays in place whichever is
  picked. A click is kept at once. One that can't be used now is faint and says why.
- **`Show="OneByOne"`** makes no difference: all of the category's settings are there.
- **Default** puts the open tab back on its defaults, and asks first.
- **Several pages without a `Scene`** are one page here, with all their tabs. A page with a single tab gives it the
  page's title.
- **A name or choice too long** for its place is written smaller. A note that several categories have shows once.
- It has no button to your [add-ons](add-ons.md). Those are on the Mods page.

Your mod's players see a page of your own wherever you have one. If its scene can't show the settings, they get OCC's.

## In a menu of your own
OCC can add its **Mods Settings** and **Mods Changelog** buttons only to a menu laid out as the game's: one column of
buttons in the game's panel, with Exit Game last. If your mod has [another main menu](scene-files.md), give it buttons
of its own and name them in `Pages_Mod.xml`:

```xml
<MenuButton Widget="My_Settings_Button" Opens="ModsSettings"/>
<MenuButton Widget="My_Changelog_Button" Opens="ModsChangelog"/>
```

| `Opens` | Leads to |
|---|---|
| `ModsSettings` | The settings of every loaded mod, as OCC's button does |
| `ModsChangelog` | [The changelogs](mod-changelog.md) of OCC and every loaded mod |
| A `SettingsPage`'s `Name`, such as `Settings` | That page alone |
| Your `AddOns`' `Name` | [Your add-ons](add-ons.md#the-button-and-the-notice) |

- **Where your menu has a button for one of the first two, OCC adds none for it.** Without either, players still reach
  the settings from the Mods page. The changelog they can then open only from What's New, and the log says so.
- **A button with nothing to open is hidden,** such as `ModsSettings` while no loaded mod has settings. Put its label in
  the button or inside it, so that it goes too.
- **A button of your own that no `MenuButton` names** is grey, and its tooltip says "Not in OCC yet".
- **In the game's own menu** you can take [the Help button](../contract/pages-xml.md#the-help-button).

## A scene of your own
Name it in the `SettingsPage`: `Scene="Art/GUI/My_Settings.bui"`. The page then always opens in it.

Lay it out as you like, with these names on what OCC fills. Numbers count from 0. [A whole page to
copy](scene-files.md#a-whole-page) shows how.

| Widget | |
|---|---|
| `Settings_Back`, `Settings_Defaults` | The buttons |
| `Settings_Tab<n>`, `Settings_Category<n>` | A button for each |
| `Settings_RowText<n>`, `Settings_RowAbout<n>` | A setting's name, and its line |
| `Settings_Choice<row>_<n>` | A button for each choice |
| `Settings_Title`, `Settings_Heading`, `Settings_Note<n>` | Words |
| `Settings_Need` | Why there is nothing to change |

- A setting that needs [an add-on of yours](add-ons.md#the-button-and-the-notice) can have a button to it.
- It must have `Settings_Back`, `Settings_Need`, and enough of the buttons and `Settings_RowText` for your longest tab,
  none of them inside something hidden, or inside another `Settings_` widget. `Settings_Plate` alone may hold others.
- For each button, `Settings_TabText<n>`, `Settings_TabOn<n>` and `Settings_TabGlow<n>` are its words, its words while
  picked and art shown while picked. The others follow the same pattern.
- **A picked button** with neither `On` nor `Glow` is drawn with its set's `Toggled_On` picture. That shows only if the
  set has a `Background` too and the two differ, as the game's `Option_Menu_TextButton` does for a `button`. [The
  check](check-your-mod.md) names the buttons that look the same picked or not.
- **`Settings_Defaults`** puts the open category alone back on its defaults, and doesn't ask first.
- **A setting that can't be used** has its name and the reason. Its choices are hidden.
- **With `OneByOne`** a row of buttons picks the setting, and its choices are rows with check boxes. The heading has the
  picked setting's name after its own, such as `Fog: Allies`. In the next such category the same place in the row stays
  picked.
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
  1, path)`. A later version of your mod can then change the default for everyone who never chose.
- **Only settings that can be used count.** The file keeps a choice whose mod or music is gone, and OCC's page shows the
  default meanwhile. So should your DLL play it.
- **Read it in `CNC_Init`,** which comes before each match and before [each load of a
  save](../contract/how-occ-calls-your-dll.md#loading-a-save), and not as the DLL is loaded.
- **The file is in the game's `CnCRemastered` folder**, such as `Documents\CnCRemastered\my_mod.ini`.
- **`Folder` must be the one your DLL reads.** With `Documents`, the usual one, that is `CnCRemastered` in the documents
  folder that Windows gives (`SHGetFolderPath`, `CSIDL_PERSONAL`). With `Profile` it is
  `%USERPROFILE%\Documents\CnCRemastered`. On most PCs they are the same, but not with OneDrive or moved documents, so a
  mistake doesn't show on yours.
- Other lines and comments in the file stay as they are.
- In EA's client there is no page. The player edits the file by hand there.

## Settings OCC carries out itself
A choice can name one of these, and your DLL has nothing to do:

| On the choice | What OCC does |
|---|---|
| `SidebarScene="Art/GUI/My_Dark_Tactical.bui"` | Draws the sidebar from that scene |
| `PowerMeter="Share"` or `"Fixed"` | A full meter is the power you make, or use if that is more; or 1500 as in EA's client |
| `Music="MY_MARCHES"` | Plays the event `RAR_MY_MARCHES` in skirmishes, or `RAC_…` or `RAB_…` if there is one for the player's Classic or Bonus music. The whole name works too. `NeedsTrack` names files it needs |
| `PlayerColours="My_Colours.xml"` | Puts your file's colours on top of the game's: [Player colours the player picks](player-colours.md) |

**OCC reads them as each match loads.** Of several loaded mods with the same look or music the [winning
mod](how-mods-load.md#the-order) decides, and in one mod the first such setting.

**Music that isn't there** gives the game's skirmish music: an event with no such name, or without a track whose file
the player has.

For `SidebarScene` and `Music`, the setting says for whom: `Factions="Faction6; Faction10"`, which is
England and Turkey. [All eight](faction-data.md), and [your DLL's own](own-factions.md) by their names.

## When something doesn't show
`mod pages:` lines in the log say what the file got wrong, by its line, and what the scene lacks. [Check your
mod](check-your-mod.md) says it without a start. If your scene lacks something, the settings are on OCC's own page. A
slip in a setting leaves out that setting, and a mod with none left has no settings button.

## How it was verified
Read from OCC's code and its examples at 3c5e01a5f, whose tests read the examples' own files. What a scene shows by
itself, and what happens to music that isn't there, was read at da54e0bdc. The room under a setting, and
when a button looks picked, were read with their tests at 820eb45d.

These were seen on the screen in builds that led up to it: the Mods Settings button, with one mod and with two, the
list, OCC's own page with `my-settings` and with a mod whose DLL gave the file, a choice changed, and the question
before Default. Tiberian Factions' page was used in its own scene. `my-mod`'s main menu was seen, but not its settings
page. A DLL was told its settings [in another run](data-from-your-dll.md#how-it-was-verified).

The file above was read with OCC's own code, without a slip. The player colours were read from OCC's code at da54e0bdc.
