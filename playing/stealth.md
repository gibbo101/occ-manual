---
title: Cloaked objects
description: "How OCC draws a cloaked object for its owner: a shadow and a moving distortion as in EA's client, or see-through as in Tiberian Sun, chosen by the mod's DLL draw by draw."
tags: [OCC, stealth, cloak, distortion, shadow, see-through, SHAPE_PREDATOR, SHAPE_FADING]
holds_for: OCC 7aa9f927
status: working
unproven: [an ally's view of a cloaked object]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Cloaked objects

## When you need this
Your DLL cloaks things (stealth tanks, submarines, a stealth generator's base) and you want to know what their owner
sees, or how to give them Tiberian Sun's see-through look.

Other houses never see a fully cloaked object. What the owner sees depends on the draws your DLL sends for it. A draw
is one entry of the object list, with an asset name and flags; one object can have several. So the look is the mod's
choice. OCC has no setting for it.

## The usual look
EA's DLL draws an owner's cloaked object twice, and OCC draws the pair as EA's client does:

| The DLL sends | OCC draws |
|---|---|
| `SHAPE_PREDATOR \| SHAPE_FADING` (`0x300`) | A shadow: black at half the art's alpha, that is its opacity. An aircraft's shadow has the same flags |
| `SHAPE_PREDATOR` (`0x200`) alone | A distortion in the art's shape: moving noise that bends and colours what is behind it |
| The first on a helicopter's rotor, `RROTOR` or `LROTOR` | The rotor's plain art |

The noise is the game's own `STEALTH` art, 120 pictures at 40 a second. It bends the ground and everything drawn up to
the last cloaked object. What stands in front of that, the marks and the shroud stay sharp.

## See-through, as in Tiberian Sun
Send each cloaked draw with **`~` before its asset name**, and leave out the predator draws. OCC then draws that art at
about half its alpha, in its house's colour. `~STNK` draws `STNK`.

Leave the object state's `cloak` off its full value, 2, or allies won't see it, and let `visible_flags` hold only the
houses that may. OCC ignores the draw flags on a `~` name. You can choose for each
house or each unit, so one faction can cloak one way and another the other way in the same match.

EA's client has no such draw; there a mod has to patch it:
[Stealth generator](https://gibbo101.github.io/remastered-modding-field-manual/behaviours/stealth-generator).

## How it was verified
Read from OCC's code at 7aa9f927, whose tests check the shadow, the bend and what stays sharp, on the processor and the
graphics card alike. OCC's test notes have the usual look compared with a recording and a capture of EA's client, with
Tiberian Factions' Stealth Tank. An ally's view hasn't been seen.
