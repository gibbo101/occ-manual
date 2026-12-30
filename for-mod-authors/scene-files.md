---
title: Make a scene file
description: Write a .BUI screen for OCC from a plain JSON list with OCC's make_scene.py - the fields, rows and columns that work the places out, a whole settings page to copy, and the limits.
tags: [OCC, mod authors, BUI, scene, make_scene.py, JSON, GUITEXTURESETS, layout, row, column, gap, padding, share, repeat, settings page, picker]
holds_for: OCC 08c17bde
status: working
unproven: [the whole page on the screen]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Make a scene file

## When you need this
OCC asks your mod for a page of its own, for [settings](settings-page.md) or [campaigns](campaign-mod.md#a-picker-page),
and you have no scene to start from.

Screens in Remastered are `.BUI` files. The Field Manual has [the
format](https://gibbo101.github.io/remastered-modding-field-manual/front-end/bui-screens) and how to change the game's
own. [OCC's source](building-occ.md#get-the-source) has `tools/make_scene.py`, which writes a new one from a list. It
needs Python 3 and nothing else:

```bash
python3 make_scene.py my_settings.json Data/ART/GUI/MY_SETTINGS.BUI
```

## The list
One entry for each widget, drawn in order, so what lies behind comes first:

```json
[
    {"kind": "image", "name": "Backdrop", "at": [0, 0, 1, 1], "texture": "MY_PLAIN", "tint": [0.1, 0.11, 0.13, 1]},
    {"kind": "button", "name": "Settings_Back", "at": [0.05, 0.9, 0.18, 0.05],
     "set": "Option_Menu_TextButton", "text": "Back"}
]
```

| Field | |
|---|---|
| `kind` | `image`, `text`, `button` (with words), `icon_button` (art alone), or `group`, which holds others in `widgets` |
| `name` | The names OCC looks for are on each page's guide. Any other is yours |
| `at` | Left, top, width and height, each a share of the screen or of the group. Without it, all of it. [Rows and columns](#rows-and-columns) can work it out for you |
| `texture`, `tint` | A picture, yours or the game's, without its ending; and red, green, blue and alpha from 0 to 1 |
| `set` | A button's pictures: the name of a set in `GUITEXTURESETS.XML`. A `button` needs one whose `GUIType` is `Text_Button`, such as `Option_Menu_TextButton`; an `icon_button` one of `Icon_Button`, such as `Option_Menu_Button`. With one of the other kind it has no picture |
| `text`, `style` | Words or a text ID, and a font style such as `18 Point Regular` |
| `across` | Where a text sits in its box: `left`, as without it, `centre` or `right` |
| `down` | The same up and down: `top`, `middle`, as without it, or `bottom` |
| `wrap` | `true` breaks the text into lines |
| `hidden` | `true` starts it hidden |

- **The list above shows the format alone.** Each page's guide names the widgets it must have.
- **Dark tints come out darker than you write them**, as in EA's client: 0.08 and under is black. From about 0.45 up
  they show as written.
- **Words too long for their place** come out smaller in a text, unless it wraps, and widen a button's picture over what
  is beside it. Leave room, as other languages have longer words.
- The folder you write to must exist.
- The file holds plain English letters only. For anything else use a text ID, with the words in your `ModText.csv`.
- Name the game's textures; never put copies of them in your mod.

## Rows and columns
You needn't work out each `at` yourself. A layout, a `row` or a `column`, places what is in it. Put one in the list, or
in a group's `widgets`, wherever a widget could stand:

```json
{"at": [0.4, 0.2, 0.3, 0.5], "padding": 16, "gap": 12, "column": [
    {"kind": "text", "name": "Settings_Heading", "size": 54},
    {"repeat": {"row": 4}, "size": 50, "gap": 12, "row": [
        {"kind": "icon_button", "name": "Settings_Row{row}", "size": 50, "set": "Option_Menu_Button"},
        {"kind": "text", "name": "Settings_RowText{row}"}
    ]}
]}
```

This is a column a little right of the middle of the screen: a heading, then four rows, each a square button with words
beside it.

| Field | |
|---|---|
| `row`, `column` | What the layout holds, widgets and other layouts: side by side from the left, or one under another from the top |
| `size` | On what is in a layout: how wide it is in a row, or how tall in a column. The other way it fills the layout |
| `share` | Without a `size`, a thing gets this share of the room the others leave: more than 0, and 1 unless you say so |
| `gap` | The room between them |
| `padding` | The room kept free round what the layout holds: one number, or four for left, top, right and bottom. A widget in a layout can have it too |
| `panel` | An image behind the whole layout, its padding included |
| `repeat` | `{"row": 4}` puts the entry there four times, with 0, 1, 2 and 3 in place of `{row}` in its texts. An entry in it can repeat too, under another name |

- **Lengths are pixels of a screen of 1920 by 1080.** On any other the whole page is stretched to fit, as the game's own
  screens are.
- **Only the outermost layout has an `at`.** It has no `size` or `share`, and nothing in it has an `at`.
- **`{}` is an empty place.** It takes the room that is left, so it pushes what is after it to the far side.
- **Give a text a place as tall as you want it.** The tool doesn't know how large the letters are.

The tool stops with a message, and writes nothing, when something doesn't fit:

| It says | What to do |
|---|---|
| `a layout of … pixels has … too many in it: …` | The sizes and gaps add up to more than the room. It names the widgets in that layout: make some smaller |
| `a place of … by … pixels has no room for its padding of …` | Make the padding smaller, or the place larger |
| `widget … is in a layout, which gives it its place, and has an "at" too` | Take the `at` out |
| `a layout in no other takes the place its "at" says, and has a size or a share` | Use `at` on the outermost layout |
| `a share is more than 0` | Take that entry out, or give it a larger `share` |
| `an entry repeats by one name, and these are …` | Put one `repeat` inside another instead |

## A whole page
Here is a [settings page](settings-page.md#a-scene-of-your-own) from beginning to end. It is for one tab with one
category of up to six settings, two choices each. From the top it has the title, a button each for the tab and the
category, the settings on a dark panel with their choices beside them, and Back and Defaults. `MY_PLAIN` is a small
white picture of your own, `Data/ART/TEXTURES/SRGB/MY_PLAIN.TGA`. [OCC's source](building-occ.md#get-the-source) has
the list as a file, `docs/examples/settings_page.json`.

```json
[
    {"kind": "image", "name": "Backdrop", "at": [0, 0, 1, 1], "texture": "MY_PLAIN", "tint": [0.1, 0.11, 0.13, 1]},
    {"at": [0.15, 0.08, 0.7, 0.84], "gap": 20, "column": [
        {"kind": "text", "name": "Settings_Title", "size": 60, "style": "30 Point Regular"},
        {"size": 54, "gap": 20, "row": [
            {"kind": "button", "name": "Settings_Tab0", "size": 346, "set": "Option_Menu_TextButton"},
            {"kind": "button", "name": "Settings_Category0", "size": 346, "set": "Option_Menu_TextButton"},
            {}
        ]},
        {
            "panel": {"kind": "image", "name": "Panel", "texture": "MY_PLAIN", "tint": [0.12, 0.14, 0.18, 1]},
            "padding": 24, "gap": 12, "column": [
                {"repeat": {"row": 6}, "size": 80, "column": [
                    {"size": 54, "gap": 16, "row": [
                        {"kind": "text", "name": "Settings_RowText{row}"},
                        {"repeat": {"choice": 2}, "kind": "button", "name": "Settings_Choice{row}_{choice}",
                         "size": 220, "set": "Option_Menu_TextButton"}
                    ]},
                    {"kind": "text", "name": "Settings_RowAbout{row}", "style": "18 Point Regular"}
                ]},
                {}
            ]
        },
        {"size": 54, "row": [
            {"kind": "button", "name": "Settings_Back", "size": 346,
             "set": "Option_Menu_TextButton", "text": "TEXT_BACK"},
            {},
            {"kind": "button", "name": "Settings_Defaults", "size": 346,
             "set": "Option_Menu_TextButton", "text": "Defaults"}
        ]}
    ]},
    {"kind": "text", "name": "Settings_Need", "at": [0.2, 0.4, 0.6, 0.1], "wrap": true, "across": "centre"}
]
```

- **The outermost column** says with `at` where the page is on the screen. All that is in it says only how tall or wide
  it is.
- **The tab and the category have a button each,** though there is only one of either. Without them [OCC's own
  page](settings-page.md#on-occs-own-page) shows in place of yours.
- **The panel has no `size`,** so it takes what the title and the buttons leave. `Settings_RowText{row}` has none
  either, so a setting's name takes what its two buttons leave.
- **The `{}` between Back and Defaults** keeps them at the two sides. The one under the rows keeps those at the top.
- **`Settings_Need` lies over the panel,** as it shows in place of the rows.
- **For more settings or choices** raise the numbers in the two `repeat`s, and make the rows less tall or the buttons
  less wide. The tool tells you when they no longer fit.

The example mod has a larger one in `docs/examples/my-mod`: `my_settings.json` has three tabs, and a category whose
settings show one at a time. Its `my_menu.json` is a main menu.

## A page's backdrop
**A page covers the screen, so its scene needs a backdrop:** an image over all of it, first in the list.

**In a main menu's scene** put everything but the backdrop in a group named `ScreenFitter_Group`. The screens that open
over the menu hide that group and keep the rest behind them.

## How it was verified
Read from `make_scene.py` and its tests at OCC 08c17bde. They make the example mod's scenes again and compare them, and
check that the whole page has the widgets it must have. All three lists on this page were put through the tool. Nobody
has seen the whole page on the screen yet. How words are drawn was read in OCC's code at e3eba797. Which kind of set
each button takes was read at da54e0bdc and in the game's own file.
