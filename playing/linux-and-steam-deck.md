---
title: Linux and the Steam Deck
description: What is different when you play OCC on Linux or a Steam Deck - where its files are, the pointer, and touch.
tags: [OCC, Linux, Proton, Steam Deck, prefix, compatdata, touch]
holds_for: OCC e3eba797
status: working
unproven: [the Steam Deck's own controls]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Linux and the Steam Deck

## When you need this
You play or test OCC on Linux or a Steam Deck.

There is no Linux version of OCC. Proton, which runs the game, runs OCC with it: Steam starts EA's client in Proton, and
that hands over inside the same Proton folder. You set nothing up.

## Where things are
The `Documents` folder that this manual speaks of is, from the Steam library that holds the game:

```
steamapps/compatdata/1213210/pfx/drive_c/users/steamuser/Documents/CnCRemastered/
```

OCC from the Workshop, with its log, is in `steamapps/workshop/content/1213210/`.

**Deleting that `compatdata` folder deletes OCC's saves, settings and progress**, and the mods you put in `Documents`.
The saves of EA's client are elsewhere, in Steam's `userdata`.

## What differs from Windows
- **OCC draws the pointer itself.** Hardware mouse is off and grey in Options.
- **The screen may go off during a long match or film,** as your system has it set. On Windows [OCC keeps it
  on](screens.md#the-screen-stays-on).
- **Full Screen** is offered only where the system allows it. Window Frame, the usual mode, fills the screen.
- **A Steam Deck's own sticks and buttons** haven't been tried. OCC has no controller support, so they can only act as
  the mouse and keyboard that Steam makes of them.

## Touch
A tap works as a click. On the Mods page a swipe scrolls, and a row held for a moment can be dragged.

## How it was verified
Read from OCC's code at 7aa9f927. OCC's test notes have menus and skirmishes played, the hand-over from EA's client, OCC
turned off, and rows on the Mods page dragged by touch.

Checked against OCC's changes up to e3eba797. When the screen goes off was read at 59966566.
