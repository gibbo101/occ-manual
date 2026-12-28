---
title: Sound
description: How OCC turns your DLL's sound events into sound - names and sets, where samples are found, how loud and to which side, how many at once, priorities, and why one isn't heard.
tags: [OCC, sound, SFXEVENTSNONLOCALIZED.XML, SFXEventFiles.xml, RAR_SFX, RAC_SFX, samples, volume, priority, Max2DInstances, announcer, ADPCM]
holds_for: OCC 231df76b
status: working
unproven: [distance and speech lowering compared by ear with EA's client]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Sound

## When you need this
Your mod's sound is missing, too loud, too quiet or cut off.

Music has [its own page](../playing/music.md), as have the [announcer's lines that OCC
says](../playing/announcer-lines.md) and [a map's ambience](ambience.md).

## From name to file
1. Your DLL sends a sound's name. OCC puts `RAR_SFX_` before it for the Remastered set, or `RAC_SFX_` for the Classic
   one, as the player chose. Voices have a set of their own.
2. That names an event in `SFXEVENTSNONLOCALIZED.XML` or `SFXEVENTSLOCALIZED.XML`, in `Data/XML/AUDIO`. The winning
   mod's copy is laid over the game's, event by event. Events in files of your own go in [a
   list](../contract/data-files.md#lists-of-more-files), and then two mods can both add some.
3. The event lists its samples. OCC looks for them in each mod's `Data/AUDIO`, the winning mod's first, then in the
   game. For an `.MP3` in the list it takes the `.WAV` of that name. Speech is in the folder `EN-US`, and in
   [other languages](languages.md#your-announcer-and-unit-lines) beside it.

- **Ship both sets**, or your sound is silent for players on the other. OCC never takes one from the other set.
- The game's samples are Microsoft ADPCM WAVs, mono, at 22 or 44 kHz. Yours may also be plain
  16-bit WAVs, or 32-bit floating point.

## How loud
**An event's volume × its slider × the master slider × 1.5.** `VolumeSlider` in the event or its preset says which
slider.

**On the map**, a sound in view is at full volume in the middle, at any zoom. Outside the view it fades in a straight
line and moves to its side: one view away in any direction it is at its faintest, 3%. One width to the side, it plays
from that side alone. A sound's place is taken as it starts.

**While someone speaks** (the announcer, a unit's reply), effects and music are held to 5% of full volume.
`MaxSFXVolumeDuringSpeech` and `MaxMusicVolumeDuringSpeech` in `AUDIO_SYSTEM_CONSTANTS.XML` set that; 1 turns it off.

## How many at once
- **Of one event**, as many as its `Max2DInstances`, 8 for the game's battle sounds. More are dropped. An event
  without the field has no limit.
- **In all**, 64. Then the one that matters least gives way, the oldest first: `Priority` runs from 1, the most, to
  5, and is 3 without the field. In the game, clicks
  are 1, voices 2, battle 4, ambience 5. Give yours the same, or a big battle can silence a reply.
- **Announcer lines** go one at a time. Two may wait; an older one is dropped.
- A sample is loaded as it is first wanted. One that takes over a quarter of a second isn't played that time.

## When it isn't heard
| In `occ_client.log` | Cause |
|---|---|
| `sound: nothing for <event>` | No such event, or the sample it picked is missing or in a format OCC can't read |
| `sound: <event> not played, …` | The reason follows: too many at once, still loading, for another player |
| `no sound: …` | No sound device, or no XAudio2 2.9. OCC then runs silent |
| Nothing | A volume is 0, or OCC is in the background with its sound off. `BUTTON` and `RAMENU1` never play, nor does `CASHTURN` under the shroud |

Each is said once. `OCC_SOUND_LOG=1` logs every sound asked for, and how loud.

## How it was verified
Read from OCC's code at 231df76b, whose tests cover each rule here. OCC's test notes have effects, voices and lines of
the game and of Tiberian Factions played. The rules for distance and for speech weren't compared by ear.
