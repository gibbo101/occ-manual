---
title: Make a scene file
description: Write a .BUI screen for OCC from a plain JSON list with OCC's make_scene.py - the fields, a short example, and its limits.
tags: [OCC, mod authors, BUI, scene, make_scene.py, JSON, GUITEXTURESETS, settings page, picker]
holds_for: OCC e3eba797
status: working
unproven: [the short example on this page run as it is]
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
| `at` | Left, top, width and height, each a share of the screen or of the group |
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
- **A page needs a backdrop**, as it covers the screen.
- **In a main menu**, put everything but the backdrop in a group named `ScreenFitter_Group`. The screens that open over
  the menu hide that group and keep the rest behind them.
- The file holds plain English letters only. For anything else use a text ID, with the words in your `ModText.csv`.
- Name the game's textures; never put copies of them in your mod.

The example mod has two full lists in `docs/examples/my-mod`: `my_settings.json`, a settings page, and `my_menu.json`, a
main menu.

## How it was verified
Read from `make_scene.py` and its test at OCC e3eba797, which makes the example's scene again and compares the two, and
from OCC's drawing of words. Which kind of set each button takes was read at da54e0bdc and in the game's own file.
