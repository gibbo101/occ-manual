---
title: Screens and windows
description: How OCC fills any screen or window, ultrawide included; the three window modes; when the screen stays on; how the sidebar and map share the width; and how much map a zoom step shows.
tags: [OCC, ultrawide, window, resolution, screen saver, sleep, full screen, borderless, sidebar, zoom, CNCZoomFactors]
holds_for: OCC 4fc83142
status: working
unproven: [frame rate and the mouse on an ultrawide monitor, exclusive full screen, the screen staying on in a long match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Screens and windows

## When you need this
You play on an ultrawide or an unusual screen, choose a window mode, wonder when your screen goes off, or place things
in a match scene of your own.

## Window modes
Options > Graphics sets the display. OCC opens as it was last kept. The first time
it copies EA's client's display, or opens as a window frame when it can't read that.

| Mode | What it is |
|---|---|
| Window frame | No border, over the whole monitor at its own resolution |
| Windowed | A window with a border, its inside exactly the resolution chosen |
| Full screen | Takes the monitor at the resolution chosen. The only mode where Gamma does anything |

- After a change OCC asks whether to keep it, and puts the old display back after 15 seconds without an answer.
- A monitor or size that is gone at the next start gives way to one that shows, and is kept for its return.
- The display can't be changed during a match, only from the main menu.

## The screen stays on
There is no setting for this:
- **On Windows the screen doesn't go off by itself** while a match runs or a film plays, as long as OCC is in front. In
  the menus, in a paused match and on the score screen it goes off as you have set it in Windows. On Linux and the Steam
  Deck it always goes off as the system has it.
- **No screen saver starts** while OCC is in front, in a match or not.

## The map takes the whole width

- **No bars.** The map is drawn across the whole screen, with the sidebar at the right. EA's client puts black bars on
  an ultrawide screen:
  [What the launcher owns](https://gibbo101.github.io/remastered-modding-field-manual/engine/what-the-launcher-owns).
- **The sidebar is as wide as on a 16:9 screen** of the same height, whatever the width beyond that. The classic
  sidebar is as wide as the remastered one.
- **The menus** keep their shape in the middle and their background fills the rest.

## How much map you see
The zoom steps are the game's `CNCZoomFactors`, or a mod's ([Mouse, keys and scrolling](controls.md#zoom)). A factor of
one shows 29.6 by 16.7 cells of a 16:9 screen, sidebar included, at any resolution: 64.8 pixels a cell at 1920 by 1080.
A wider screen shows more cells at the sides, a taller one more above and below.

## The map's edges
- The view stops at the last cells played on. Above the first row is a black strip as tall as the top bar, for the
  bar and messages.
- **On a small map you can't zoom out past it.** The zoom is held where a 16:9 view, sidebar included, just fits the
  map's width or height, whichever comes first. Turns of the wheel that would show nothing are skipped.
- On a wider or taller screen what lies past a small map is black.
- A click on that black acts on the nearest cell of the map.

## How it was verified
Read from OCC's code at 7aa9f927. OCC's tests check the sidebar's width from 800x1280 to 5120x1440, the zoom's sizes and
where the view stops. OCC's test notes have matches at 1280x800, 1920x1080, 2560x1080, 3440x1440 and 5120x1440.
Unproven: frame rate and the mouse on an ultrawide monitor, and exclusive full screen.

Checked against OCC's changes up to e3eba797. The zoom on a small map was read at 4fc83142, and tests cover it. The
screen that stays on was read at 59966566. A test covers when OCC asks for it. It hasn't been watched through a long
match.
