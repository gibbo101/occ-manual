---
title: Sound
description: How OCC turns your DLL's sound events into sound - names and sets, where samples are found, how loud and to which side, at what pitch, how many at once, priorities, the order of the announcer's lines, sounds that are never heard together, and why one isn't heard.
tags: [OCC, sound, SFXEVENTSNONLOCALIZED.XML, SFXEventFiles.xml, RAR_SFX, RAC_SFX, samples, volume, priority, Max2DInstances, MinPitch, MaxPitch, announcer, MinPredelay, MaxPredelay, SFXEventsLifetimeInQueueSeconds, OverlapTestName, QueueIfCantPlay, ADPCM]
holds_for: OCC da54e0bdc
status: working
unproven: [distance compared by ear with EA's client, the announcer's order and the change of pitch heard in a match, the click of a right click on a cameo and the refusal at the end of the sidebar's list heard, a mod's replies dropped while the announcer speaks]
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
line and moves to its side: one view away in any direction it is at its faintest, 3%. A higher
`AudioLand2DSaturationDistanceFactor` in your copy of `AUDIO_CONSTANTS.XML` makes it fade sooner; the game has 2. One
width to the side, it plays from that side alone. A sound's place is taken as it starts.

**Speech lowers nothing.** The announcer and the units' replies are heard over the music and the effects, which keep
their own volume. No setting changes that: OCC doesn't read `MaxSFXVolumeDuringSpeech` or `MaxMusicVolumeDuringSpeech`.

**Music lowers the ambience,** and any sound of yours on the `Ambient` slider with it: [how
much](ambience.md#while-music-plays).

## Pitch
Each time a sound starts, OCC picks its pitch at random between its event's `MinPitch` and `MaxPitch`, in percent. The
game has 95 to 105 for nearly all its battle effects, so that several of the same gun don't sound like one. Voices,
announcer lines and clicks have 100, which is unchanged. A sound at a higher pitch is over a little sooner.

## How many at once
- **Of one event**, as many as its `Max2DInstances`, 8 for the game's battle sounds. More are dropped. An event
  without the field has no limit.
- **In all**, 64. Then the one that matters least gives way, the oldest first: `Priority` runs from 1, the most, to
  5, and is 3 without the field. In the game, clicks
  are 1, voices 2, battle 4, ambience 5. Give yours the same, or a big battle can silence a reply.
- An effect's sample is loaded as it is first wanted. One that takes over a quarter of a second isn't played that time.

## Whose turn it is to speak
**Announcer lines go one at a time.** Your DLL can send several at once, and none is skipped for that:
- **The most urgent is next:** the one with the lowest `Priority`, and of equals the one sent first. In the game "Our
  base is under attack" and the enemy's launches have 1, most others 2. None cuts off a line being said.
- **There is a pause before each,** between its event's `MinPredelay` and `MaxPredelay`, in thousandths of a second. The
  game has 300.
- **A line waits 15 seconds at most,** then it is dropped. `SFXEventsLifetimeInQueueSeconds` in your copy of
  `AUDIO_SYSTEM_CONSTANTS.XML` changes that. The time stands still while the match is paused or a film plays.
- **The same line isn't queued twice.** One that is being said or waits already isn't taken again.
- **"Mission accomplished" and "Mission failed" don't wait their turn.** They start over a line being said, which goes
  on.
- **"Battle control terminated", "Mission saved" and "Mission loaded"** cut off the line being said, and drop those that
  wait.
- **"Silos needed"** is said at most once in two minutes of play, however often your DLL sends it. That is OCC's own
  choice. It goes by how the line's name ends, `SILOND1` or `SILOS1`, so a voice of your own such as `MY_SILOND1` counts
  too. A new, restarted or loaded match starts the time again.

**Units' replies don't wait for the announcer,** nor the announcer for them. Both are heard together, unless your mod
says otherwise:

## Sounds that are never heard together
Two sounds whose events have the same `OverlapTestName`, their own or else their preset's, are never heard together.
That is how announcer lines take turns: in the game all have `Preset_UR`, but for "Mission accomplished" and "Mission
failed", which have none.

What the later of the two does is up to its `QueueIfCantPlay`:

| `QueueIfCantPlay` | The later sound |
|---|---|
| `True`, as announcer lines have | Waits its turn, by [the announcer's rules](#whose-turn-it-is-to-speak): pause, `Priority`, 15 seconds at most |
| `False`, or left out | Is dropped |

**To keep your units quiet while the announcer speaks,** give the events of their replies the announcer's name:

```xml
<LocalizedSFXEvent Name="RAR_SFX_MYREPLY1" Preset="_PRESET_UR">
    <SampleNamesList><entry> MY_REPLY1.WAV </entry></SampleNamesList>
    <OverlapTestName> Preset_UR </OverlapTestName>
</LocalizedSFXEvent>
```

`_PRESET_UR` is the preset of the game's own replies, which has no `OverlapTestName`. To change one of the game's
replies, give your copy of its event all it had, as [the whole event](#from-name-to-file) is replaced.

- **It works both ways:** a line that comes during such a reply waits until the reply is over. And one such reply isn't
  heard over another.
- **The pause before a line counts as speaking,** so a reply is dropped in it too.
- **For two sounds that have nothing to do with the announcer** make up a name of your own. Its upper and lower case
  count.
- **An empty `OverlapTestName`** takes the sound out, whatever its preset says.
- **The clicks and samples that OCC plays itself** start all the same.

## The sounds of buttons and keys
OCC plays these itself, and a mod can change them:

| Name | When |
|---|---|
| `GUI_Common_Click` | Most clicks in the menus and on the sidebar |
| `GUI_SubMenu_Select` | A click on a cameo, and on the options' controls. A right click on a cameo only when it holds a build, cancels one or takes one from the queue |
| `GUI_Game_Command_GUI`, `GUI_Negative_Feedback` | A key that did something in a match, and one that couldn't |
| `GUI_Chat_Message_Displayed` | A new message in a match |
| `GUI_Dialog_Box_Yes_No_Confirmation_Alert` | A question opens. Silent in the game |
| `SFX_GUI_Repair_Mode_Activate`, `…_Deactivate`, `SFX_GUI_Sell_Mode_Activate`, `…_Deactivate` | Repair or Sell goes on or off |
| `SFX_GUI_RA_SUPERWEAPON_READY` | A superweapon is ready |
| `RAR_SFX_SCOLDY1`, `RAC_SFX_SCOLDY1` | The 1996 game's refusal, in the player's set: the wheel or a scroll key at either end of the sidebar's cameos, unless all of them show, and an arrow of the 1996 sidebar with nothing more its way. Once at a time |

Those that start with `GUI_` are looked up first, in the `SFXMap` of the block without a name in `AUDIO_GUI.XML`, in
`Data/XML/AUDIO`. The winning mod's copy takes the game's place. It gives each the name of an event, or nothing for
silence. The others are events themselves.

## When it isn't heard
| In `occ_client.log` | Cause |
|---|---|
| `sound: nothing for <event>` | No such event, or the sample it picked is missing or in a format OCC can't read |
| `front end: no sound <event> …`, `front end: <event> not played, …` | The same two, in the menus |
| `sound: <event> not played, …` | The reason follows: too many at once, one it mustn't overlap, still loading, for another player, or a line that waited too long for its turn |
| `no sound: …` | No sound device, or no XAudio2 2.9. OCC then runs silent |
| Nothing | An announcer line that was playing or waiting already, or "Silos needed" [too soon](#whose-turn-it-is-to-speak). A volume is 0, or OCC is in the background with its sound off. `BUTTON` and `RAMENU1` never play, nor does `CASHTURN` under the shroud |

Each is said once. `OCC_SOUND_LOG=1` logs every sound asked for, and how loud.

## How it was verified
Read from OCC's code at 3c5e01a5f, whose tests cover each rule here. OCC's test notes have effects, voices and lines of
the game and of Tiberian Factions played. The rule for distance wasn't compared by ear. The cameo's right click and the
refusal were read at e7befa54 and found in the log of a run through Steam, the refusal on the 1996 sidebar only. Nobody
has listened to them yet. Pitch, the announcer's turns and what the music lowers were read at da54e0bdc, whose tests
cover them, and the pauses, pitches and priorities in the game's own files. `OverlapTestName` was read at 820eb45d with
its tests, and the names in the game's own files. The example hasn't been tried in a mod.
