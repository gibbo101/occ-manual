---
title: Music
description: Which music event OCC plays where, in the Remastered, Classic or Bonus set; where tracks are found; the volumes; the jukebox; and a mod's own loading-screen and faction music.
tags: [OCC, music, MUSICEVENTS.XML, music set, RAR_, RAC_, RAB_, jukebox, MusicEventBattleLoadScreen, AmbientMusicEventName, volume]
holds_for: OCC 3c5e01a5f
status: working
unproven: [a jukebox playlist heard rather than read from the log, a mod's loading-screen music heard]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Music

## When you need this
Your mod ships music, or a track doesn't play and you want to know why. For how sounds in general are found and mixed,
see [Sound](../for-mod-authors/sound.md).

## What plays where
| Where | Event |
|---|---|
| Main menu and skirmish lobby | `MUS_RA_MAIN_MENU`, on from one to the other |
| Campaign map | `MUS_RA_MAP_THEME`, or a mod's [`MapMusic`](../for-mod-authors/campaign-mod.md#look) |
| Options, Mission Select, the side select | What was playing goes on |
| Credits | `RED_ALERT_CREDITS_MUSIC`. After a campaign's last win, a mod's [`CreditsMusic`](../for-mod-authors/campaign-mod.md#look) if it has one |
| Loading screen | None, or a mod's own, below |
| A skirmish | `MUS_RA_MULTIPLAYER_MODE`, or what a mod's settings page has for the faction |
| A campaign mission | Its instance's `AmbientMusicEventName` |
| Score screen | `MUS_RA_SCORE_SCREEN` |

The jukebox's playlist, when there is one, takes the place of a match's music. Music fades out over two seconds as a
match loads and at its result.

## Sets
Most events come in three sets, chosen in Options > Audio: Remastered (`RAR_` before the event's name), Classic (`RAC_`)
and Bonus (`RAB_`), the default. An event the set lacks plays its Remastered one.

## Your own music
- **Events:** `Data/XML/AUDIO/MUSICEVENTS.XML`, the first mod's. It needs only the events you change or add; each takes
  the place of the game's of that name.
- **Tracks:** `Data/AUDIO/MUSIC/`. A file with the name of one of the game's replaces it.
- **The loading screen:** name an event in `MusicEventBattleLoadScreen`, in your copy of
  `Data/XML/AUDIO/AUDIO_CONSTANTS.XML`. The game leaves it empty. It plays at a Restart too.
- **By faction, picked by the player:** a [settings page](../for-mod-authors/settings-page.md) can offer it.
- **The jukebox's list:** `<MusicJukeboxTracksList>` in your copy of `AUDIO_SYSTEM_CONSTANTS.XML`, in the
  same folder. A track with no file
  isn't listed.

An event's `FadeOutPrevSeconds` is how long the music before it takes to fade out. OCC plays no fade-ins. A track that
is missing or can't be decoded is skipped.

## Volume
A track plays at its event's volume, times the music slider, the master slider and 1.5. Speech doesn't lower it. The
map's ambience [steps back for it](../for-mod-authors/ambience.md#while-music-plays).

## The jukebox
In the pause menu, and on Options > Audio from the main menu. Tracks on the left, your playlist on the right.
- **Add, Remove**, or a right click on a row. A click on a row plays it, with a bar to jump within it.
- **Filters** pick tracks by game and kind. The classic ones start filtered out.
- **Shuffle** plays the list, of up to 203 tracks, in a random order.
- **Gap** is the silence after each track, up to a minute. **Volume** is the jukebox's own.
- **Apply** plays the list in place of every match's music from then on, missions too. An empty list brings the match's
  own back. **Cancel** or Escape leaves the list as it was.
- `=` and `-` go a track on or back in the playlist, during a match.

## How it was verified
Read from OCC's code at 3c5e01a5f, whose tests cover the events, sets, fallbacks, fades, volumes and the jukebox. OCC's
test notes have the menu's, a match's and the credits' music read from the log, and a playlist built, applied and
kept.
