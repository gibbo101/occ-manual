---
title: Languages
description: "Which language OCC runs in and how to try another, and how a mod brings its text, announcer lines, films and subtitles in more than one."
tags: [OCC, mod authors, language, translation, localisation, LANGUAGE, OCC_LANGUAGE, ModText.csv, DE-DE, FR-FR, speech, subtitles, MOVIEAUDIOEVENTFILES_GERMAN.XML, typeface, font, TEXT_MOD_FROM_FONT_A_NAME]
holds_for: OCC d40584d7
status: working
unproven: [OCC seen and heard in a language other than English, a mod with text or speech in two languages played]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Languages

## When you need this
You play in another language than English, or your mod has text or speech and you want players to get it in theirs.

## Which language OCC runs in
OCC takes the first of these that names a language Remastered has a code for:
1. **A start option:** `LANGUAGE=DE-DE` on OCC's command line, or the setting `OCC_LANGUAGE=DE-DE`. An option that EA's
   client was started with is passed on.
2. **The language chosen for the game in Steam.** This is how a player changes it.
3. **Windows' own.**

**Text and voices are chosen apart.** What the game doesn't have in that language is English: a Polish player reads
Polish and hears English. With Steam set to Italian both are English, whatever Windows is in.

| | Languages |
|---|---|
| Text | `EN-US`, `DE-DE`, `FR-FR`, `ES-ES`, `PL-PL`, `RU-RU`, `KO-KR`, `ZH-CN`, `ZH-TW` |
| Voices | `EN-US`, `DE-DE`, `FR-FR` |

- **To try your mod in one**, start OCC [by hand](running-occ.md) with `LANGUAGE=DE-DE` at the end of the line.
- The `language:` line in `occ_client.log` says which text and voices were chosen, and what was asked for.
- **OCC's own words,** such as **Turn off** on the Mods page and "Not in OCC yet", are in all nine too. No native
  speaker has read the translations yet, so [corrections are welcome](../playing/reporting-problems.md). The help boxes
  of [the 1996 sidebar](../playing/classic-graphics.md) are English for everyone, and so is the log.
- **The letters, dates and times follow the text's language**: [Letters](#letters).

## Your text
Give each language a column in your [`.csv`](faction-data.md#text-any-csv-under-data), named in its first line:

```csv
"TEXT ID","AUDIO TAG","CHARACTER","ENGLISH","GERMAN"
"TEXT_MY_TANK",,,"My Tank","Mein Panzer",
```

- **The columns:** `ENGLISH`, `GERMAN`, `FRENCH`, `SPANISH`, `POLISH`, `RUSSIAN`, `KOREAN`, `CHINESE` and
  `CHINESE_TAIWAN`.
- **Save it as UTF-16 LE** with a byte order mark. OCC leaves out a file in UTF-8 whole.
- **Keep `ENGLISH` the first language, and always fill it.** EA's client shows the first text in the row to everyone, so
  there the other columns do nothing. In OCC it shows for every language you leave empty. A row with
  neither shows the first text in quotes, unless EA's client would drop that row. `CHINESE_TAIWAN` falls back to
  `CHINESE` first.
- **In your XML files and scenes use text IDs**, not plain words, which are the same for everyone.
- **Your [changelog](mod-changelog.md#in-other-languages)** has a file for each language instead.

**The game's own misspelt lines.** OCC puts some of them right, such as "Toggle Sidebar Visbility" on the Bindings page
and the map names "Leipzip" and "Dougout Isle". It does so only where the whole line is the one the game shipped, so
your own text for the same ID stays as you wrote it, and so do translated lines.

**OCC's own words can be yours too.** A row for one of their IDs in your `.csv` takes the place of OCC's, as with the
game's:

```csv
"TEXT ID","AUDIO TAG","CHARACTER","ENGLISH","GERMAN"
"TEXT_OCC_WHATS_NEW",,,"News from the front","Neues von der Front",
```

- **Fill all nine columns,** or the languages you leave empty show your English in place of OCC's translation.
- **Keep `##0` and `##1`** where OCC's text has them. They stand for a name or a number.
- **The IDs** start with `TEXT_OCC_`. All are in [OCC's source](building-occ.md#get-the-source), in
  `src/assets/game_data/own_text.csv`.

## Letters

As in EA's client, some languages have smaller letters, so that longer words fit. The points come off every font style,
yours too, and no file sets them:

| | A style under 20 points | Of 20 | Over 20 |
|---|---|---|---|
| German, French | 2 less | 2 less | 4 less |
| Russian | 1 less | 1 less | 2 less |
| Chinese, both | The same | 2 less | The same |
| The others | The same | The same | The same |

**Another typeface for a language.** The text of a language can swap up to three typefaces for others. The game's own
does so for Spanish, Polish, Russian and Chinese. Your `.csv` can do the same, for a font of yours that lacks a
language's letters:

| Text ID | Its text |
|---|---|
| `TEXT_MOD_FROM_FONT_A_NAME` | The typeface to replace, as the font library names it, such as `RussellSquare` |
| `TEXT_MOD_TO_FONT_A_NAME` | The one to draw instead, by the name Windows knows it by |
| `TEXT_MOD_TO_FONT_A_BOLD` | `BOLD` for bold letters; anything else is plain, also for a style that is bold itself |

The other two have `B` and `C` for `A`. The first that names a style's typeface counts, and a style is swapped once.
**Use `C`.** The game's `A` and `B` give Spanish, Polish, Russian and Chinese their letters, and your row takes the
place of the game's in every language, those you leave empty included. This swaps `My Font` for the game's own in
Russian alone:

```csv
"TEXT ID","AUDIO TAG","CHARACTER","ENGLISH","RUSSIAN","CHINESE"
"TEXT_MOD_FROM_FONT_C_NAME",,,"My Font","My Font","Francker W1G Condensed Regular",
"TEXT_MOD_TO_FONT_C_NAME",,,"My Font","Francker W1G Condensed Regular","Noto Sans CJK TC Regular",
"TEXT_MOD_TO_FONT_C_BOLD",,,"NO","NO","NO",
```

- The same typeface in both rows changes nothing.
- The `CHINESE` column holds the game's own values, as only Chinese uses its `C`. EA's client shows everyone the first
  text of a row, so there Chinese loses that swap.
- If no file has the typeface, OCC draws in Orbitron and the log says so. Fonts go in `Data/ART/FONTS`.

**The date and time of a save** are written as the player's own region writes them, if it speaks the text's language,
and otherwise as that language's main country does.

## Your announcer and unit lines
Speech goes in `Data/XML/AUDIO/SFXEVENTSLOCALIZED.XML`, and each event names its English sample, without a folder:

```xml
<LocalizedSFXEvents>
    <LocalizedSFXEvent Name="RAR_SFX_MY_LINE">
        <SampleNamesList><entry>MY_LINE_EN-US.WAV</entry></SampleNamesList>
    </LocalizedSFXEvent>
</LocalizedSFXEvents>
```

OCC looks for it in the folder `EN-US`. For a player with German voices it first puts `DE-DE` for `EN-US`, in the folder
and in the name:

```
Data/AUDIO/EN-US/MY_LINE_EN-US.WAV
Data/AUDIO/DE-DE/MY_LINE_DE-DE.WAV
```

- **A line you have in English alone** is spoken in English.
- **To replace one of the game's own lines, ship all three languages.** With only the English one, a German player still
  hears the game's German line, not yours. A sample with a name of your own avoids that.
- Effects, in `SFXEVENTSNONLOCALIZED.XML`, have no language.

## Your films
A `.BK2` can hold a sound track for each voice, by number: English 0, German 1, French 2. One without the player's
plays its 0, or the first it has. There is one film file for all languages.

### Subtitles
Two files in `Data/XML/AUDIO`. `MOVIEAUDIOEVENTFILES_ENGLISH.XML` lists the files that hold the lines, and nothing else:

```xml
<MovieAudioEventFiles>
    <File>MY_SUBTITLES.XML</File>
</MovieAudioEventFiles>
```

`MY_SUBTITLES.XML` holds them. `Name` is the film's place under `Data/ART/MOVIES`, and `start` and `end` are the numbers
of its pictures, not seconds:

```xml
<Movies>
    <Movie Name="RA/MY_FILM">
        <SubtitleFramesList>
            <entry><text_id>TEXT_MY_LINE</text_id><frames><start>45</start><end>220</end></frames></entry>
        </SubtitleFramesList>
    </Movie>
</Movies>
```

- **The words follow the text's language**, as each line is a text ID.
- **The times follow the voice.** Where the German or French speech has other times, list a second file of lines in
  `MOVIEAUDIOEVENTFILES_GERMAN.XML` or `_FRENCH.XML`. A film they leave out takes the English times.
- **If you replace one of the game's films**, give it lines in all three. Otherwise players with German or French voices
  get the game's own times for it.
- **Your list takes the place of the game's.** Keep the game's `File` lines in it, from the same file in `CONFIG.MEG`,
  or its films lose their subtitles.

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the choice of language, the columns, the letter sizes, the swapped
typefaces, the announcer's files and the subtitles' times, and find the game's own text in all nine languages. Nobody
has yet played OCC in another language than English. Its menu was seen in German at 5b4d23d0. The changelog's files were
read at b37ce1ff, and OCC's own words at 558a0dab, whose tests check that each is there in all nine languages and that a
mod's row comes first.
