---
title: "Pages_Mod.xml"
description: "Every element and attribute of Pages_Mod.xml, for a settings page, a list of add-ons, a mod's news, the main menu's slot and words, and the lobby's factions, colours and tabs of maps, every widget of the page's scene, and the rules of the file the choices are kept in."
tags: [OCC, contract, Pages_Mod.xml, SettingsPage, OneByOne, MenuButton, widgets, ini, AddOns, AddOn, Lobby, Factions, Colours, MapTabs, MapTab, MapGroup, News, Release, Note, MenuSlot, MenuText, ModsSettings, ModsChangelog, News_Changelog]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Pages_Mod.xml

## When you need this
You make a [settings page](../for-mod-authors/settings-page.md), a [list of add-ons](../for-mod-authors/add-ons.md),
[the lobby's factions and colours](../for-mod-authors/lobby-lists.md) or [tabs of maps
there](../for-mod-authors/skirmish-maps.md#tabs-and-headings), or write your mod's
[news](../for-mod-authors/mod-news.md), and need every attribute or widget.

## The elements
The outer element is `ModPages`. Texts are text IDs or plain words. [`AddOns`](#add-ons) and `Lobby`, with its [factions
and colours](#factions-and-colours) and [tabs of maps](#tabs-of-maps), are below, and so are [`News`](#news),
[`MenuSlot`](#the-menus-slot) and [`MenuText`](#words-on-the-main-menu).

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `MenuButton` | `Widget` | A button in your own main menu scene, not one of the game's own. Only `Button_Help` [may be named too](#the-help-button) | It does nothing |
| | `Opens` | The `Name` of a `SettingsPage` or of `AddOns` in this file. Or `ModsSettings`, every loaded mod's settings, or `ModsChangelog`, [OCC's changelog and theirs](../for-mod-authors/mod-changelog.md) | It does nothing, and is hidden |
| `SettingsPage` | `Name` | Its name in this file, once only. Not `ModsSettings` or `ModsChangelog` | Empty |
| | `Title` | Text | None, and the log says so |
| | `Scene` | Such as `Art/GUI/MyMod/Page.bui`, [written so](data-files.md#rules-for-every-xml-file) | The page is [OCC's own](../for-mod-authors/settings-page.md#on-occs-own-page) |
| | `File` | An `.ini` name: letters, digits, spaces, `.`, `_`, `-`, not starting with `occ_`, a dot or a space | Each category needs its own |
| | `Folder` | `Documents`, which is `Documents\CnCRemastered`, or `Profile`, which is `%USERPROFILE%\Documents\CnCRemastered`: [which one](../for-mod-authors/settings-page.md#the-file-your-dll-reads). It holds for the categories' files too | `Documents` |
| `Tab` | `Text` | Text | None, and the log says so |
| | `Empty` | Text for a tab with no categories | Such a tab is left out |
| `Category` | `Text`, `About` | Text | None |
| | `Heading` | Title over its settings. With `OneByOne` the picked setting's name follows it | `Text` |
| | `For` | `Match` or `Player` | `Match` |
| | `Show` | `All` or `OneByOne` | `All` |
| | `File` | An `.ini` name | The page's |
| `Note` | `Text` | A line under the category | For `Match`: "In multiplayer everyone plays on the default." |
| `Setting` | `Section`, `Key` | Its place in the file. No `[`, `]`, `=` or line break, no leading `;` | The setting is left out |
| | `Text` | Text | The setting is left out |
| | `NeedsSection`, `NeedsKey`, `NeedsValue` | The choice that another setting of the same file must be on | No need |
| | `NeedsMod` | Mods, `;` between them; one is enough. Each by its folder or by the `name` in its `ccmod.json`. `>= 1.2` after a name asks for `version_high` 1 and `version_low` 2 or newer. Both numbers are needed, and 1.10 is newer than 1.9 | No need |
| | `NeedsText` | Why it can't be used now | OCC's own words |
| | `Factions` | `Faction3` to `Faction10`, or names of [your DLL's own](../for-mod-authors/own-factions.md), `;` between them | Its `SidebarScene` and `Music` do nothing |
| `Choice` | `Value` | What the file holds. Different for each choice | Empty |
| | `Text` | Text | The setting is left out |
| | `About` | What it does | None |
| | `Default` | `true` on one choice | The first |
| | `SidebarScene` | A match scene, written as `Scene` is | The faction's |
| | `PowerMeter` | `Share` or `Fixed` | `Fixed` |
| | `Music` | A music event, whole or without `RAR_` | The game's |
| | `PlayerColours` | [A file of player colours](../for-mod-authors/player-colours.md#the-file) in the mod's `Data/XML`, such as `My_Colours.xml` | The colours stay as they are |
| | `NeedsMod` | As a setting's. A choice whose need isn't met isn't shown. The default can always be picked | No need |
| | `NeedsText` | With `OneByOne`: the choice is shown with these words, and can't be picked | It isn't shown |
| | `NeedsTrack` | Music files with their ending, such as `MY_MARCH.WAV`, `;` between them; one is enough. In a loaded mod's `Data/AUDIO/MUSIC` or in the game | No need |

**Limits:** 5 tabs, 200 settings a page, two choices or more in a setting.

**A setting is left out** if two of its choices have the same `Value` or are both the `Default`.

**A need is dropped,** with a line in the log, if the page has no such setting or value, or if needs go round in a ring.
It is met only while the setting it names can itself be used.

**Every page is behind Mods Settings** on the main menu, and behind the Settings button on the mod's row in the list of
mods: [where players find it](../for-mod-authors/settings-page.md#where-players-find-it). A `MenuButton` is only for a
button of your own.

**A button that opens nothing is grey,** with the tooltip "Not in OCC yet": one in your main menu scene that no
`MenuButton` names, and the game's own for what OCC hasn't got. One whose page was left out is hidden, as is one for
`ModsSettings` while no loaded mod has settings. In a menu laid out as the game's, the rows under it move up.

### The Help button
OCC hides the game's Help button, `Button_Help`, as EA's page behind it is out of date, and closes the gap. Name it in a
`MenuButton` and it stays, and opens what `Opens` says. It is in the game's own main menu, so you need no scene for it.
A [notice](#add-ons) can't name it.

## The widgets
These are for a page in a scene of your own.

`<n>` counts from 0 down the list.

| Widget | |
|---|---|
| `Settings_Back`, `Settings_Defaults` | Buttons. Defaults is for the open category alone, and doesn't ask |
| `Settings_Tab<n>`, `Settings_Category<n>` | Their buttons |
| `Settings_Choice<row>_<n>` | A choice of the setting in that row |
| `Settings_Setting<n>` | `OneByOne`: the button that picks a setting |
| `Settings_Row<n>`, `Settings_RowCheck<n>` | `OneByOne`: the button of a row that is a choice, and its check box |
| `Settings_RowText<n>`, `Settings_RowAbout<n>` | A row's name, and the line under it |
| `Settings_RowWarning<n>` | Why the row can't be used. Without it, `Settings_RowAbout<n>` says so |
| `Settings_CategoryAbout<n>`, `Settings_Note<n>` | A category's line; its notes, the last taking the rest |
| `Settings_Title`, `Settings_Heading` | The page's title, the open category's |
| `Settings_Need`, `Settings_Empty` | Why there are no rows, or that the file can't be read; an empty tab's words |
| `Settings_Plate` | Shown while a category is open. It may hold others |
| `Settings_AddOns` | The button to your [add-ons](#add-ons), shown beside `Settings_Need` while the setting picked in a `OneByOne` category needs one of them that is installed or has a `Workshop` number |
| `Settings_BackText`, `Settings_DefaultsText`, `Settings_AddOnsText` | Keep the scene's words |

Each button may have three more, with a word before the number: `Settings_TabText<n>` for its label, `Settings_TabOn<n>`
for the label while picked, `Settings_TabGlow<n>` for art while picked. A text button takes its words itself, so only an
icon button needs the label. With neither of the last two, a picked button is drawn with its set's `Toggled_On`, which
has to differ from its `Background`, or nothing shows that it is picked.

**Your scene is used only with** all of these, over all the page's tabs. Else the page is OCC's own. All but the texts
are buttons or icon buttons:
- `Settings_Back`, and the text `Settings_Need`;
- `Settings_Tab<n>` for each tab, and `Settings_Category<n>` for each category of the longest tab;
- for a category that shows all: the text `Settings_RowText<n>` for each setting, and a `Settings_Choice<row>_<n>` for
  each choice;
- for one with `OneByOne`: `Settings_Setting<n>` for each setting, and `Settings_Row<n>` with the text
  `Settings_RowText<n>` for each choice.

None may be inside a hidden group or another `Settings_` widget, except
`Settings_Plate`, which can't hold the tabs' buttons or `Settings_Back`.

## Add-ons
One `AddOns` in `ModPages`, with an `AddOn` for each:

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `AddOns` | `Name` | Its name in this file, not a `SettingsPage`'s | No button can open it |
| | `Title` | Text over the lists | None |
| | `Notice` | Widgets of your main menu scene, `;` between them, shown only while there is something to give notice of. None of the game's own buttons | No notice |
| | `File`, `Folder` | As a `SettingsPage`'s, for the notices the player stopped | No Stop Reminders button |
| | `Section` | The section in that file | The same |
| `AddOn` | `Name` | Used once, in any case, and fit for a key in an `.ini` | The add-on is left out |
| | `Mod` | Folder names of its mod, `;` between them. Of two installed, the loaded one counts, else the first named. Switching the add-on off unloads both, and what needs it stays while either is loaded | The add-on is left out, unless it has `MadeBy` |
| | `MadeBy` | `GameDLL`, in place of `Mod`: [your DLL makes it](../for-mod-authors/add-ons.md#an-add-on-your-dll-makes). `Workshop` and `Needs` don't go with it, and nothing can need it | It is a mod |
| | `Workshop` | The number of its Workshop item | No Get button, and it is listed only once installed |
| | `Text` | Its name for the player | The add-on is left out |
| | `About` | What it is, in two or three short lines | None |
| | `Logo` | A texture without its ending | None |
| | `Needs` | `Name`s of other add-ons here, `;` between them, in any case | None |

A stopped notice is kept as `<Name>=0`. No line means that the player wants it.

## Factions and colours
One `Lobby` in `ModPages`, with one `Factions` and one `Colours` in it:

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `Factions` | `Width` | 1 to 8, how many times its own width the open list is | 1 |
| | `Rows` | 1 to 40, how many rows the open list shows before it scrolls | As many as the scene has room for, nine in the game's |
| `Heading` | `Text` | Text in a row over the factions after it. Not shown without one | The heading is left out |
| `Faction` | `Name` | `Faction3` to `Faction10`, one of [your DLL's own](../for-mod-authors/own-factions.md), or `Random`, each once | The row is left out |
| | `Tooltip` | Text | The one that the DLL or [`Factions_Mod.xml`](factions-xml.md) gives, or else the country's own, `TEXT_FACTION_BONUS_…` |
| | `NeedsMod` | As a setting's. Without the mod there is no row | No need |
| | `Instead` | The faction it plays as while it has no row, which another mod may list. If that has no row either, its own `Instead` counts | The first country listed |
| `Unlisted` | `Name`, `Instead` | A faction that has no row, unless a mod before yours lists it, and what it plays as | As above |
| `Colour` | `Name` | `MULTI1` to `MULTI8`, each once | The colour is left out |

- **Left out whole, or with no faction left,** `Factions` gives the game's list. So does `Colours` with no colour in it.
- **A faction your DLL adds** has a row without being named here, after the last faction. `Unlisted` keeps it off.
- **No more can play** than there are colours.

## Tabs of maps
In the same `Lobby`, one `MapTabs`:

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `MapTab` | `Name` | Its name. `Official` adds groups to the end of the game's own tab; `Custom` can't be used, nor a name twice in one file | The tab is left out |
| | `Text` | Text on its button | The words your own `Button` has, or else the `Name` |
| | `After` | The tab to its left: `Official`, `Custom` or another `MapTab` | `Official`, as with a tab that isn't shown |
| | `Lobbies` | `Skirmish`, `Lan` or both, `;` between them. Where the tab isn't in the lobby, its maps are at the end of Official. Not for `Official` itself | Both |
| | `Button` | A button of your own lobby scene, in the row of the game's tabs, such as `My_Button` | As with one that your scene lacks or another tab has: OCC adds one, and divides the row evenly |
| `MapGroup` | `Header` | Text in a row over its maps | No heading |
| | `Name` | The group's name, for two mods to share it | Its `Header` |
| `Map` | `Name` | The map's entry in `INSTANCES.XML`, in any case | The map is left out |

- **A `Map` straight in a `MapTab`** has no heading and comes before the groups. Straight in `Official`, it keeps its
  usual place in the game's list.
- **A map named twice** stays where it was first named.
- **The sort buttons** sort each group by itself. The list opens sorted by players, and maps for as many keep your
  order.
- **A lobby scene of a mod's own** without an `Official_Button` gets no tabs, and all maps stay in Official.
- **A button of your own** takes its face and words along by name: `MyButtonDisabled_Quad` and `MyButton_Text` for
  `My_Button`. While each tab shown has its own button, all stand where your scene has them, whatever `After` says.
- OCC has no LAN games yet, so a tab with `Lobbies="Lan"` isn't seen today.

## News
One `News` in `ModPages`, with a `Release` for each version. When it shows is on [Tell players what's
new](../for-mod-authors/mod-news.md). A mod with a [changelog](../for-mod-authors/mod-changelog.md) needs none.

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `News` | `Name` | What the player's record is kept under: letters, digits, `_` and `-`, in any case. Not `OCC`, which is OCC's own | The news is left out |
| | `Title` | Text over the news | One mod's news has no title, and the log says so. In a message for several mods it is the `Name` |
| | `Workshop` | The number of the mod's Workshop item | No button to its page |
| | `Scene` | The mod's own scene, with [these widgets](../for-mod-authors/mod-news.md#in-a-scene-of-your-own) | The game's message box |
| `Release` | `Version` | Two or three whole numbers up to 9999, with points between them. `1.2` is `1.2.0` | The release is left out |
| `Note` | `Text` | Text on a line of its own. The first 12 of a release are kept. If the mod has a changelog too, its 12 newest show | The note is left out |

A release without notes is left out. Of two with one version the first is kept. Their order in the file doesn't matter.

## The menu's slot
One `MenuSlot` in `ModPages`, for [the plate under Westwood's](../for-mod-authors/menu-logo-and-icon.md) on the game's
main menu:

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `MenuSlot` | `Shows` | `All`, `Plate` or `Nothing`, in any case | It stays as it is, and the log says so |

## Words on the main menu
As many `MenuText` in `ModPages` as you like, one for each text of [your own main
menu](../for-mod-authors/menu-logo-and-icon.md#your-mods-name-and-version):

| Element | Attribute | Type | Left out |
|---|---|---|---|
| `MenuText` | `Widget` | The name of a text in the main menu's scene, capitals and all. Not `Version` or `Build`, which are OCC's own | The `MenuText` is left out |
| | `Text` | Text. `{high}` and `{low}` in it stand for the `version_high` and `version_low` of your `ccmod.json`, `{low/10}` and `{low%10}` for the tens and the ones of `version_low` | The `MenuText` is left out |

- **The version works in a text ID's words too.** A number that `ccmod.json` doesn't give is 0.
- **A `Widget` that the menu doesn't have** changes nothing, and the log says so. That happens too when another mod's
  menu shows, one without such a text.
- **A text ID without words** leaves the text as your scene has it. Only [a check](../for-mod-authors/check-your-mod.md)
  tells you.

## The `.ini` file

- OCC writes only the keys the page lists, and never one on its default. Other lines stay.
- A value matches a choice in any case. If every choice is a whole number, a value counts as the number it starts with.
- **Plain text only.** A file saved as UTF-16 or with a byte order mark is neither read nor written, so everything
  stands on its default.

## Several mods
Each mod has its own pages and its own list of add-ons. A `Widget` that several name in a `MenuButton` is the winning
mod's, and the log names the pages that don't open for it. Where two name one widget in their `Notice`, it shows while
either has something, and a button for add-ons then opens the list of the first mod that has. For a `SidebarScene`,
`PowerMeter` or `Music` that two mods set, the one [lower in the player's
list](../for-mod-authors/how-mods-load.md#the-order) counts. `PlayerColours` are joined [colour by
colour](../for-mod-authors/player-colours.md#good-to-know).

Tabs of maps with one `Name` are one tab, and so are groups with one `Name` in it. All their maps are listed. Where two
mods differ in the words or the button, the winning mod's count. For `After` and `Lobbies`, the first one counts that
isn't the usual.

Factions and colours are one list too: [how they are joined](../for-mod-authors/lobby-lists.md#several-mods-with-lists).

Each mod's news shows, in one message. Of two with one `Name` the winning mod's counts, and so does the winning mod's
`MenuSlot`. Where two name one text in a `MenuText`, the winning mod's words show, with that mod's version.

## In the log
- `mod pages:` names what the file got wrong, with its line, and why a page is on OCC's own and not in its scene. The
  smallest part that is wrong is left out, down to one setting.
- Of two `AddOns`, `Lobby`, `News` or `MenuSlot` elements, two pages with one name, two settings with one key or two
  `MenuText` for one `Widget`, the first is kept.
- `front end: a mod's map tab names` a map that the lobby doesn't have.
- `lobby: the factions and colours of … aren't offered` names a mod whose own game DLL doesn't play.
- `mod settings:` names what each match took.

## How it was verified
Read from OCC's code at b37ce1ff, whose tests cover the elements, limits, needs, widgets, the file, the add-ons, the
lobby's lists, the tabs of maps, the news and the menu's slot. OCC's test notes have each used or seen with small mods,
`MenuSlot` with `Nothing` alone. `MenuText` was read at 1f535fd1, whose tests cover it. The Help button opened a small
mod's add-ons from the game's own main menu. `Opens` with `ModsChangelog` was seen with Tiberian Factions' menu, and
with `ModsSettings` not yet.
