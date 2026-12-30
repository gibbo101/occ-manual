---
title: Mods and their order
description: Loading, unloading and ordering mods on OCC's Mods page, which mod wins when two change the same thing, why only one mod's game code can play, the mods' settings and changelogs on the main menu, what's new after an update, and a mod's own add-ons.
tags: [OCC, players, mods, load order, Options, Mods, Authors' Order, Workshop, game DLL, Settings, add-ons, Get, Stop Reminders]
holds_for: OCC b37ce1ff
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Mods and their order

## When you need this
You want to play with mods in OCC, or two of them don't work together.

Open **Options > Mods**. Installed mods that are off are on the left, under NOT LOADED. Those that are on are on the
right, under LOADED.

## Load, unload and order
- **The arrow** on a row loads or unloads the mod. You can also drag a row to the other list.
- **Drag** a row up or down in the loaded list to change the order.
- **Authors' Order** puts them back in the order their makers chose.
- **Default** unloads them all. **Mods Folder** opens your own mod folder, and the
  round arrow beside it looks for new mods.

**A change needs a restart.** OCC offers one as you leave Options with **OK**: Restart Now, or Later. Leave with
Escape and the change is kept, without a word, for the next start. During a match, Restart Now
leaves the match **without saving it**.

The first two rows, OCC and Red Alert, always stay on top. OCC's row holds [Turn off](turning-occ-off.md).

## Which mod wins
**The lowest mod in the list wins** where two change the same thing. Put a small mod that changes a big one below it.

Point at a loaded mod to see which others share files with it, and whose are used.

## Only one mod's game code can play
Some mods bring game code of their own, a file called `RedAlert.dll`. Only one can run at a time, the lowest in the
list. Its row says "Its game code plays".

Every other mod with game code is orange and says "Will not work: its game code isn't used". **None of that mod is
used**, not its art or sound either. Move it to the bottom to play it instead, or unload it. Mods of art, sound or maps
alone work together with any of them.

## What's new after an update
A mod can tell you what an update brought. The next time you start OCC, a box called **What's New** opens over the main
menu, with the news of every mod that was updated. A mod can have a screen of its own for it. OK, Enter or Escape closes
it, and it doesn't come back. **Full changelog** closes it too, and opens the whole list of changes. A mod you load for
the first time shows nothing. OCC tells you about its own updates there too.

## What each release changed
**Mods Changelog** on the main menu lists OCC and each of your mods that has a changelog. Click one to read it: its
releases are on the left, and a click on one goes to it. Mods that have none aren't in the list, so with none at all the
button opens OCC's own.

## A mod's own settings
Some mods have settings. Once such a mod has been loaded and OCC restarted, **Mods Settings** is on the main menu. With
one such mod it opens its settings, with more a list of them. The mod's row on the Mods page has a **Settings** button
too.

- **A click on a choice** is kept at once.
- **Default** puts the open tab back as the mod has it, after a question. A mod's page of its own look has its own
  button for that, such as **Defaults**, which is for the open group of settings and doesn't ask.
- **Escape** and **Enter** close the page.
- **Between matches only.** Mods Settings isn't in the pause menu.

A few mods have a main menu of their own, which may lack these buttons. The Mods page still has the settings.

## A mod's own add-ons
A mod can have a list of the add-ons made for it. A button in its main menu then opens this page with **those alone**.
Click the Mods tab to see every mod again.

- **The arrow** switches one on, with whatever it needs, or off, with whatever needs it. As with any mod, it counts
  after a restart.
- **Get** opens the Workshop page of one you don't have. Subscribe there, wait for Steam, then press the round arrow.
- **Some are made on your PC**, such as music from another game you own. Its arrow starts the work, and **Cancel** stops
  it. You may play meanwhile: the work stops for the match and goes on after it.
- **Stop Reminders** puts away the main menu's notice of add-ons that are off, and **Remind Me** brings it back. One you
  load later and take off again is noticed anew.
- **Default** switches all of them off, and leaves your other mods alone.
- **The order** can be changed only in the full list.

## Where mods come from
| Place | How |
|---|---|
| Steam's Workshop | Subscribe on Steam. The page's own Workshop button isn't built yet |
| `Documents\CnCRemastered\Mods\Red_Alert` | One folder for each mod |

A mod that is gone for a while keeps its place for its return. Two copies of one mod with the same version can't both be
loaded.

## Do my mods work in OCC?
Most should, unchanged. One that reaches into EA's client while it runs may lose that part. See
[What isn't in OCC yet](what-doesnt-work.md#mods).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the order, the game code rule, the kept list and the add-ons. OCC's
test notes have the page used by mouse and by touch, and add-ons switched on and off. The Get button hasn't been tried.

What's new after an update, the changelogs and the settings were read at b37ce1ff, and seen from the main menu in builds
that led up to it.
