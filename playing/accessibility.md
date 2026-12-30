---
title: Accessibility mode and the word filter
description: What OCC's accessibility mode reads aloud and makes easier to see, what the profanity filter covers in map names, and what your mod can supply for both.
tags: [OCC, players, mod authors, accessibility, text-to-speech, voice, TEXT_TTS, profanity filter, _Accessibility, chat scene]
holds_for: OCC e3eba797
status: working
unproven: [heard on a computer with a voice installed, compared with EA's client]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Accessibility mode and the word filter

## When you need this
You want OCC to read its screens aloud, or map names without swear words, or your mod should work well with either.

Both are in Options > Game Settings. The word filter is on until you turn it off.

## Accessibility mode
**It is there only while the game's text is US English,** as in EA's client. In any other language its box is hidden and
it does nothing.

**Every message in a match is white,** on a wider list with larger letters and a dark back. It changes at once. In the
game's own scene the list always has room for three rows, and a fourth brings its scroll bar.

**OCC reads the menus aloud,** with the text-to-speech voice Windows is set to. Its speed and volume are set in Windows
too: the volumes in Options don't change it.

| Where | What is read as the pointer goes onto it |
|---|---|
| The skirmish lobby, side select, the pause menu, message boxes | Buttons, but not greyed ones in the lobby or the pause menu |
| A player's row in the lobby, and its lists | The name or the AI's difficulty, the faction, the colour and the team. An open row says so |
| The lobby's map list | Maps, folders, and what the list is sorted by |
| Starts on the map preview | Whose start it is. After a click, whose was set or taken back |
| A message box that opens | Its question |
| The mods' settings on OCC's own page, and the mods' changelogs | A setting with the choice under the pointer. A changelog's whole release |
| The pause menu when it opens | How to go back to the game |

- **Moving on drops what still waits,** except a message box's question. The line being read is finished.
- **Not read:** the main menu, the sidebar, tooltips and briefings. EA's client doesn't read them either.
- **With no voice installed, nothing is read,** and OCC's log says so once. That is usual under Proton.

## The profanity filter
It puts stars in place of the words on the game's own list, a star for each letter. It covers what other players
named:
- custom maps, their authors and their folders, in the lobby and on the loading screen;
- [missions of your own](own-missions.md) on Mission Select: names, authors, briefings and folders;
- the same names on the Load and Save screens.

Only the picture changes: maps, saves and the log keep the names. The game's own text and the names you give
your saves are never filtered.

- **Letter case, signs and spaces between letters don't hide a word.** Common stand-ins count as their letters, such as
  `@` for A, `3` for E and `$` for S.
- **Only whole words are starred.** EA's client also stars them inside longer, harmless words. In Chinese, Japanese and
  Korean, which have no spaces, OCC matches them anywhere too.

## For your mod
- **The spoken words** are the text entries that start with `TEXT_TTS_`. You can change them like
  [any other text](../for-mod-authors/faction-data.md#text-any-csv-under-data). In them `##0` is where the name or word
  goes.
- **Your factions** are read with the names your mod gives them.
- **Your own message list:** put a second scene beside your chat scene, its name ending in `_Accessibility`:
  `MY_CHAT.BUI` and `MY_CHAT_Accessibility.BUI`. OCC uses it in this mode. Without one your scene stays, with white
  lines. If your scene has the name of one of the game's, the game's accessible one takes its place.

## Testing it
With `OCC_VOICE=0` nothing is spoken, and each line goes to the log after `voice:`.
[Running OCC](../for-mod-authors/running-occ.md#every-other-setting) says how to set it.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the spoken lines, their order, the filter's matching and the white
list. In a run with `OCC_VOICE=0` the log had the lines for the lobby, its lists, a start picked and the pause menu, and
none for the greyed buttons. The voice hasn't been heard on a computer that has one.
The mods' settings and changelogs were read at b37ce1ff.
