---
title: Cloaked objects
description: "How OCC draws a cloaked object for its owner and their allies: a shadow and a moving distortion as in EA's client, or see-through as in Tiberian Sun, chosen by the mod's DLL draw by draw; and a cloak sound for each kind."
tags: [OCC, stealth, cloak, distortion, shadow, see-through, SHAPE_PREDATOR, SHAPE_FADING, cloak sound, VOC_IRON1, IRONCUR9]
holds_for: OCC e3eba797
status: working
unproven: [an ally's cloaked object on the radar and in the classic graphics, two kinds' sounds heard in one match]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Cloaked objects

## When you need this
Your DLL cloaks things (stealth tanks, submarines, a stealth generator's base) and you want to know what their owner and
their allies see, or how to give them Tiberian Sun's see-through look.

A fully cloaked object is hidden from enemies. Its owner sees it, and so do the owner's allies, as in EA's client: on
the map and the radar, with its name, and they can point at it and click it. An ally who turns enemy no longer does. In
the classic graphics the DLL draws the map itself, and EA's shows a cloaked object to its owner alone.

What it looks like depends on the draws your DLL sends for it. A draw is
one entry of the object list, with an asset name and flags; one object can have several. So the look is the mod's
choice. OCC has no setting for it.

## The usual look
EA's DLL draws a cloaked object twice, the same for its owner and their allies, and OCC draws the pair as EA's client
does:

| The DLL sends | OCC draws |
|---|---|
| `SHAPE_PREDATOR \| SHAPE_FADING` (`0x300`) | A shadow: black at half the art's alpha, that is its opacity. An aircraft's shadow and a flying helicopter's rotor have the same flags |
| `SHAPE_PREDATOR` (`0x200`) alone | A distortion in the art's shape: moving noise that bends and colours what is behind it |

The noise is the game's own `STEALTH` art, 120 pictures at 40 a second. It bends the ground and everything drawn up to
the last cloaked object. What stands in front of that, the marks and the shroud stay sharp.

## See-through, as in Tiberian Sun
Send each cloaked draw with **`~` before its asset name**, and leave out the predator draws. OCC then draws that art at
about half its alpha, in its house's colour. `~STNK` draws `STNK`.

Let `visible_flags` hold only the houses that may see it. With the object state's `cloak` at its full value, 2, OCC
hides it from enemies by itself. OCC ignores the draw flags on a `~` name. You can choose for each house or each unit,
so one faction can cloak one way and another the other way in the same match.

EA's client has no such draw; there a mod has to patch it:
[Stealth generator](https://gibbo101.github.io/remastered-modding-field-manual/behaviours/stealth-generator).

## A sound for each kind
The sound of cloaking and uncloaking is your DLL's choice too, and needs no patch: OCC plays whatever sound the DLL
names. EA's code names it in `Do_Cloak` and `Do_Uncloak`: `VOC_SUBSHOW` for ships and submarines and `VOC_IRON1` for all
else, whose events are `RAR_SFX_SUBSHOW1` and `RAR_SFX_IRONCUR9`. Choose the sound there, by unit type or by faction,
and each kind can have its own look and its own sound in one match.

A new sound needs its name in your DLL's list of sounds, `SoundEffectName` in EA's code, of at most 15 characters. It
also needs its two events, `RAR_SFX_<name>` and `RAC_SFX_<name>`, in [an event file that your mod
lists](../for-mod-authors/sound.md#from-name-to-file).

## How it was verified
Read from OCC's code at e3eba797, whose tests check the shadow, the bend and what stays sharp, on the processor and the
graphics card alike. OCC's test notes have the usual look compared with a recording and a capture of EA's client, with
Tiberian Factions' Stealth Tank. Who sees it was read at a801ee31, whose tests cover the owner, an ally, an ally who
turns enemy, and an enemy. By OCC's test notes an ally's cloaked transport and submarine look the same in both clients,
with their name, brackets, health bar and pips. Their dots on the radar and the classic graphics haven't been compared.

The sounds were read at f7bc9250, in EA's source and in Tiberian Factions' code, which chooses among four. With a DLL of
Tiberian Factions' that gives two kinds of tank a look and a sound each, both were in one match: one kind as a shadow,
the other see-through, side by side. By the log each kind played its own sound as the match began, and again as one of
them uncloaked and cloaked later. The sound was off in that match, so nobody has heard the two.
