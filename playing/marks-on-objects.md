---
title: Marks on objects
description: "What OCC draws over units and buildings from the DLL's object state: brackets, health bars, pips, group digits, the primary factory's star, the healer's cross, what a spy reads, FAKE, the repair wrench, the flash and the Iron Curtain; and which go by type name."
tags: [OCC, pips, health bars, control groups, formation, primary factory, medic, spy, fake, repair, flash, Iron Curtain, selection, Common_UI]
holds_for: OCC 4fc83142
status: working
unproven: [what a spy reads seen in a match, whether EA's client matches healers and spied buildings by type name]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Marks on objects

## When you need this
Your DLL fills in the object state's pips, group, primary, repairing, flashing or spied fields, or you see a mark in a
screenshot and want to know what it means.

## What is drawn, and from what
Every mark comes from the object list and player state that the DLL gives.

| Mark | From | Shown on |
|---|---|---|
| Corner brackets | `is_selected_mask` | What you selected |
| Health bar | `strength`, `max_strength` | What you selected; with Options, all that is damaged, or everything |
| Pips | `pips[]`, `num_pips` | Your and your allies' things when selected; a selected enemy you have spied on. With Options, always on your side's |
| Group digit | `control_group` | Your own, selected |
| Formation mark | `is_in_formation`, with a group | The same |
| Primary factory's star | `is_primary_factory` | The same |
| Healer's cross | The type name | Any selected medic or mechanic |
| Spied power | `spied_power_flags`, `spied_info` | A selected power plant of an ally or a house you spied on: five pips up its left side |
| Spied credits | `spied_money_flags`, `spied_info`, `spied_by_flags` | A refinery or silo you spied on, where its pips show |
| Spied factory | `is_factory`, `production_asset_name`, `spied_by_flags` | A selected factory you spied on: the icon of what it is building, about 65% as wide as its box, in the game's own frame |
| FAKE | `is_fake` | A selected fake of your own, or one you spied on |
| Repair wrench | `is_repairing` | The building's middle, for everyone who can see it |
| Flash | `flashing_flags` | The target of your order, grey for a thirtieth of a second, then off for another, and again |
| Red wash | `is_iron_curtain` | The whole object under the Iron Curtain |

- **Pips are the DLL's own numbers**: 0 empty, 1 green, 5 yellow, 6 white, 7 red. Fill `pips[]` as you like, for
  passengers, a load or ammunition. A number with no art leaves its place empty.
- **Pips of your own:** give `UI_PIP` more shapes, from 18 to 255, in your copy of `COMMON_UI.XML`, and send their
  numbers. 8 to 17 are the group digits.
- **Pointing at something** brings up neither its bar nor its pips.
- **Mines**, `MINP` and `MINV`, show a health bar only while selected.
- **Three marks go by type name**, as the DLL has no field for them: the cross on `MEDI` and `MECH`, spied power on
  `POWR` and `APWR`, spied credits on `PROC` and `SILO`. A mod's own healer, power plant or silo gets none of them.
- **What a spied factory builds goes by the type your DLL names,** so a mod's own factories and units work too. The icon
  is the sidebar's: `BuildIcon` of the object `RA_<type name>` in [an object
  file](../contract/data-files.md#lists-of-more-files). For a type without one, `<Missing>` and the type's name stand
  there in white. Your DLL has to mark the building with `is_factory`, as EA's does, which fills `production_asset_name`
  in skirmish and multiplayer, not in missions. The icon lies over the shroud and the other marks, but for FAKE and
  spied credits.
- **Each object is marked once.** The DLL numbers objects within each kind, so a unit and a building can share a number.
  OCC goes by kind and number together. An attached part (`sub_object`) has no marks of its own.
- **Bars and pips lie under the shroud**, and so does the wrench, as the DLL also lists buildings the player can't see.

## The art
All of it is the game's `Common_UI` tileset, `DATA\XML\TILESETS\COMMON_UI.XML`: `UI_PIP` shapes 0 to 7 for pips and 8 to
17 for the digits, `UI_FORMATION`, `UI_PRIMARY_FACTOR`, `UI_MEDIC` and `UI_REPAIRING`. A mod's copy of that file is laid
over the game's, so it needs only your own shapes.

## How it was verified
What a spied factory shows was read at 9d65393a, whose tests cover it. The rest was read at 4fc83142, whose tests cover
each mark's art, place, size and who sees it. OCC's test notes have brackets, bars, pips, digits, the star, the cross,
the formation mark, the wrench, FAKE and the flash seen with Tiberian Factions' DLL. What a spy reads is covered by
tests alone. It isn't known whether EA's client picks healers and spied buildings by name too.
