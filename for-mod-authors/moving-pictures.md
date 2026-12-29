---
title: Moving pictures
description: Change the game's moving pictures, such as the loading spinner and the radar's sheets, and the small films on the score screens - TEXTURELIBRARY.GTL entries and movie widgets.
tags: [OCC, mod authors, animation, TEXTURELIBRARY.GTL, movie widget, BK2, scene, loading spinner]
holds_for: OCC e3eba797
status: working
unproven: [a mod's own sheet or film in a screen]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Moving pictures

## When you need this
Your mod changes the loading spinner, the radar's picture, or the score screens, and wants its own to move.

**There is no example mod for this yet**, and OCC's `make_scene.py` makes neither kind of widget.

## A picture sheet
One texture with all the frames in a grid. **Only these play**; any other texture is drawn whole, as a still picture:
- the loading spinner;
- the radar powering up, and its static;
- the coins on the campaign's score screen;
- the bonus gallery's mark for something new.

`TEXTURELIBRARY.GTL` says how many frames go
across and down, and how many play a second. Your own `Data/ART/GUI/TEXTURELIBRARY.GTL` needs only the sheets you add or
change; in OCC every mod's is read. It is a binary file of the game's own kind, and OCC has no tool that
makes one. If your sheet has the same grid and speed as the game's, you need no such file.

A grid is 1 to 64 each way, and the speed up to 1000 frames a second.

## A film
On the score screens, a movie widget plays the film it names, as the fans there do. The widget's own settings say
whether it loops, has sound and lets the background show through. **Other screens don't play them.**
- Its name is a path under `Art\Movies`, such as `UI_RA_Score_TopFans`. Yours is a `.BK2` in `Data/ART/MOVIES`.
- To change one of the game's, ship a film of the same name.
- At most eight play in one screen.
- They need a build of OCC with its movie decoder.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the sheets, and films in a scene. OCC's test notes have the game's
own of both kinds seen. No mod's has been tried.
