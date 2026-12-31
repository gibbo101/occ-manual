---
title: Your logo and version on the menu, and a window icon
description: Put your mod's logo in the slot under Westwood's on OCC's main menu, show only its plate or nothing there, place the slot in a menu of your own, put your mod's name and version there from its ccmod.json, and give the window and the taskbar your mod's icon. None of it needs a DLL.
tags: [OCC, mod authors, logo, crest, main menu, MenuSlot, MenuText, version, ccmod.json, OCC_MENU_CREST, OCC_MENU_PLATE, OCC_MENU_METAL, OCC_Icon.ico, icon, taskbar, RA_MAIN_MENU, RA_MAINMENUBG_02]
holds_for: OCC b37ce1ff
status: working
unproven: ["a mod's own plate or metal seen on the screen", "MenuSlot with Plate seen on the screen", "a mod's icon seen in the taskbar", "the page's own MenuText example on the screen"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Your logo and version on the menu, and a window icon

## When you need this
Your mod should be known by its own logo on the main menu, or by its own icon in the taskbar. Or your mod has a menu of
its own and you want to know what happens to OCC's logo there, or how to show your mod's version on it.

## The slot
On the game's main menu OCC has a plate of its own under Westwood's, in place of the first four vents. On it stand
"Powered by" and OCC's crest. This manual calls the place **the slot**. It belongs to the menu's background, so it
grows and moves with that, and stays when another screen opens over the menu.

A mod can put its own pictures there, show less of it, or build it into a menu of its own.

## Put your logo there
1. Draw your logo 654 pixels wide and 191 high, clear round its shape.
2. Save it as `Data/ART/TEXTURES/SRGB/OCC_MENU_CREST.TGA` in your mod, 32 bits with alpha. A `.DDS` works too.
3. Load the mod and start OCC again.

That is all: OCC takes a picture with that name before its own. "Powered by" is on the plate, not on the crest, so
change the plate too if it doesn't suit your logo.

| File | What it is | Shape |
|---|---|---|
| `OCC_MENU_CREST` | The logo | 654 by 191 |
| `OCC_MENU_PLATE` | The plate behind it, with "Powered by" and its gold lines | 848 by 272 |
| `OCC_MENU_METAL` | Bare metal over the vents that the plate stands in place of. OCC makes it from the game's own picture, so you seldom need one | 430 by 152 |

- **The logo and the plate are twice as large as they are drawn** on a screen of 1920 by 1080. There the logo is 327
  pixels wide.
- **The logo lies on the plate** 38 pixels from its left edge and 52 from its top, measured in the plate's picture.
- **A picture of another shape** is stretched to fit.
- **One that can't be read** gives way to the next mod's, or else OCC's, and `art: trouble with …` in the log names it.
- **Of several mods the winning one's picture shows,** file by file: [how mods load](how-mods-load.md#art-and-sound).

## Show less of it
One line in [`Data/XML/Pages_Mod.xml`](../contract/pages-xml.md#the-menus-slot):

```xml
<?xml version="1.0"?>
<ModPages>
    <MenuSlot Shows="Plate"/>
</ModPages>
```

| `Shows` | On the menu |
|---|---|
| `All` | The logo on its plate, as without the line |
| `Plate` | The plate alone |
| `Nothing` | No slot. The vents are there, as the game has them |

Of several mods the winning one that has the line decides. A DLL can [give the same text](data-from-your-dll.md), but
the pictures are always files.

## With a menu of your own
**The slot is only for the game's own menu over the game's own picture.** If a loaded mod has its own
`RA_MAIN_MENU.BUI`, or its own `RA_MAINMENUBG_02` for the background, there is no slot, whatever `Shows` says. Your menu
stays as you made it. A copy of the game's scene with nothing changed counts as the game's.

To have the slot in your own menu, place it yourself: two images in your scene, the plate first, as the later one lies
on top. In [the list a scene is made from](scene-files.md):

```json
{"kind": "image", "name": "My_Crest_Plate", "at": [0.03, 0.04, 0.22, 0.126], "texture": "OCC_MENU_PLATE"},
{"kind": "image", "name": "My_Crest", "at": [0.04, 0.064, 0.17, 0.088], "texture": "OCC_MENU_CREST"}
```

This is the size the slot has on the game's menu, on a 16:9 screen. The names are yours to choose. The pictures are your
mod's where it has them, and OCC's where it doesn't.

**Your own menu needs its own buttons** for the mods' settings and changelogs:
[how](settings-page.md#in-a-menu-of-your-own).

**EA's client doesn't have these pictures.** If your menu shows there too, bring both files in your mod.

## Your mod's name and version
In a menu of your own you can show your mod's name and version, and never touch the menu again for a new release. OCC
takes the numbers from your `ccmod.json`.

1. **Put a text in your menu's scene,** `RA_MAIN_MENU.BUI`, under a name of your own. In [the list a scene is made
   from](scene-files.md):

   ```json
   {"kind": "text", "name": "Toy_Version", "at": [0.05, 0.92, 0.3, 0.04], "text": "TOY SOLDIERS"}
   ```

2. **Write one line in `Data/XML/Pages_Mod.xml`,** straight under `ModPages`:

   ```xml
   <ModPages>
       <MenuText Widget="Toy_Version" Text="TOY SOLDIERS {high}.{low}"/>
   </ModPages>
   ```

With `version_high` 1 and `version_low` 2 the menu reads TOY SOLDIERS 1.2. For the next release you change `ccmod.json`
alone.

**For a version of three numbers,** keep the last two in `version_low`, as tens and ones, and write
`{high}.{low/10}.{low%10}`. A `version_high` of 6 with a `version_low` of 54 then reads 6.5.4. The last number can't go
over 9.

[Every rule of `MenuText`](../contract/pages-xml.md#words-on-the-main-menu) is in the reference.

## The window's icon

Put an icon at `Data/OCC_Icon.ico` in your mod. While the mod is loaded, OCC's window and its place in the taskbar have
it.

- **A usual `.ico` file,** 8 MB at most, lying loose at that place. Each picture in it is square, and a PNG or a plain
  bitmap.
- **Have 16, 24, 32, 48 and 256 pixels in it,** so that it is sharp at every size. For a size it lacks, the next larger
  picture is made smaller.
- **If one picture in it is wrong, the whole file is left out.** The next mod's icon shows, or else OCC's. A line that
  starts with `icon:` in the log says why.
- **The program file keeps OCC's icon.** `occ_client.exe` shows it in its folder, and so may a taskbar that has the
  program pinned, until OCC is started.

## An example to copy
[OCC's source](building-occ.md#get-the-source) has all of it in `examples/my-mod`, [one of the settings
page's mods](settings-page.md#start-from-an-example): a logo, a menu of its own with the slot in it, and an icon.
`my_pictures.py` beside them draws the logo and the icon. It needs Python 3 and Pillow. Change the words and colours in
it, or draw your own.

To see your logo in the game's own menu, leave out the example's `RA_MAIN_MENU.BUI`.

## When it doesn't show
[Check your mod](check-your-mod.md) says it without a start: a picture or an icon that can't be read, a `Shows` that
isn't one of the three, or a `MenuText` whose text your menu doesn't have. If nothing is wrong there, look whether a
loaded mod has a menu of its own.

## How it was verified
Read from OCC's code at b37ce1ff, whose tests cover the slot's places, the three choices, a mod's own menu and
picture, and good and broken icons.

These were seen in runs of cb792d2f. In 3fcb3a07 only one pixel of the metal's edge is different:
- OCC's logo in the slot, at four sizes of screen;
- a mod's logo there on the game's menu, with OCC's plate, as the mod's couldn't be read and the log said so;
- the menu without the slot, with `Shows="Nothing"`;
- the example's own menu with its logo in the slot;
- the example's icon on OCC's window, at 16 and 32 pixels, and OCC's own where a mod's file was broken.

A mod's own plate, `Shows="Plate"` and an icon in the taskbar itself haven't been seen.

`MenuText` was read at 1f535fd1, whose tests cover the names, the version and what is left out. `make_scene.py` made a
scene with the text above in it. The two together haven't been seen on the screen.

OCC's own code read the `MenuSlot` line above from a file, and an icon with the five sizes. The two images are the
example's own.
