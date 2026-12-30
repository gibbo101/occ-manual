---
title: A changelog for your players
description: "One text file, changelog.txt, that gives your mod a page under Mods Changelog on OCC's main menu and tells your players what's new after an update: how to write it, other languages, what the player sees, and what the log says of a mistake."
tags: [OCC, mod authors, changelog, changelog.txt, changelog_de-de.txt, Mods Changelog, ModsChangelog, What's New, news, release notes, update, translation]
holds_for: OCC 3c5e01a5f
status: working
unproven: ["the example on this page seen on the screen"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# A changelog for your players

## When you need this
You want your players to be able to read in the game what each release of your mod changed, and to be told about the
newest one after an update.

Both come from one text file. It needs no DLL, no XML and no picture, so a pack of art or maps can have it too.

## Write it
Put `changelog.txt` beside your mod's `ccmod.json`:

```text
@1.2.0 2026-12-28
#ADDED
! The harvester flees when it is shot at
- Two new maps, both for four players
  - One of them has snow
#FIXED
- Tanks no longer stop at the edge of a bridge

@1.1.0
The first release with a campaign.
```

| A line | Is |
|---|---|
| `@1.2.0 2026-12-28` | A release: its version, and a date if you like. The version has two or three numbers, and `1.2` is the same as `1.2.0` |
| `#ADDED` | A heading, in your own words |
| `- words` | A note. `*` does the same. Further in than the note above it, it is a note under that one |
| `! words` | A note that [What's New](#whats-new) shows too |
| Any other words | A paragraph |
| Empty | The end of the note or paragraph |

- **Write one thing a line,** however long. OCC breaks it to fit the screen. 4,000 bytes is the most.
- **If you break a line yourself,** start the next one with spaces, further in than the note's own mark. It then goes on
  from the line before.
- **`@` and `#` count only as the first character of a line.** After a space they are words.
- **Save it as UTF-8,** 1 MB at most.
- **The newest release comes first on the screen,** whatever the order in the file.
- **The version needn't be the one in `ccmod.json`,** but give each release a higher one than the last.

A smaller one to copy is in [OCC's source](building-occ.md#get-the-source), in `docs/examples/my-settings`.

**A `changelog.txt` you have already, in another form,** does no harm. Without a line that starts with `@`, OCC leaves
it alone, and the log says so.

## In other languages
Beside `changelog.txt` put one with the language's code in its name, such as `changelog_de-de.txt`. A player
whose game has its text in German sees that one. Everyone else, and every language without a file, sees `changelog.txt`.

The codes are [those of the game's text](languages.md#which-language-occ-runs-in). A translation may lag behind: a
player who changes the language later isn't told old news for it.

## What your players see
**Mods Changelog** is a button on OCC's main menu, over Exit Game. OCC has a changelog of its own, so the button is
always there.

- **The list** has OCC first and then each loaded mod with a changelog, with its newest version and date. The mod's name
  is the one in `ccmod.json`.
- **A click opens the mod's own page:** the releases on the left, the whole text on the right. A click on a release goes
  to it, and the one being read is marked as the text scrolls.
- **Back** and Escape lead to the list, and from there to the menu.
- **It looks like the Options screen,** so your mod's own look of that counts here too. On a small screen the letters
  are larger for their place.
- **In [accessibility mode](../playing/accessibility.md)** the voice reads the whole release under the pointer.

**If your mod has a main menu of its own,** give it a button for this: OCC can add its own only to a menu laid out as
the game's. [How](settings-page.md#in-a-menu-of-your-own).

## What's New
After an update OCC shows a player once what is new, in a message over the main menu. Your changelog is enough for that:

- **With any `!` line in the file,** the message has those notes alone, and a release without one is never told. Without
  any `!` it has every note and paragraph.
- **At most your mod's 12 newest notes show,** then the line "More in the full changelog".
- **A button, Full changelog,** opens your changelog. If several mods with one have news, it opens the list.
- **The title is your mod's `name` in `ccmod.json`,** and what a player has seen is kept under that name too. Change it,
  and players see your newest release once more.
- **The Workshop button** opens your item for a copy that Steam downloaded. A copy put in by hand has no such button.
- **A mod named `OCC`** gets no message, as OCC's own news is kept under that name. Its changelog still shows.

Who sees which release, and when, is on [Tell players what's new](mod-news.md#who-sees-what). That page also has the
other way: news in other words than your changelog's, under another title or in a scene of your own. A mod that has it
keeps it, and gets the Full changelog button as well.

## From your DLL
A game DLL can [give the text](data-from-your-dll.md#give-a-data-files-text) under the name `changelog.txt`. It counts
in place of that file. A file in the player's own language still comes before it.

## When something doesn't show
[Check your mod](check-your-mod.md) reads every changelog your mod has and names each mistake by its line. In the log
such lines start with `mod changelogs:`. The rest of the file still counts.

| What is wrong | What happens |
|---|---|
| A version that isn't one, such as `@soon`, or one that is there already | The release is left out, with its notes |
| A date in another form than `2026-12-28` | The release shows without a date |
| A release with nothing under it | It is left out |
| Words before the first release | They are left out |
| A line that isn't UTF-8 | The line is left out. If it is a release's line, so is the release |
| A code the game has no text for, or a short one such as `changelog_de.txt` | The file is never read. Only the check says so |

**EA's client** passes over the file.

## How it was verified
Read from OCC's code at 3c5e01a5f, whose tests cover each line of the tables here, the languages, a DLL's text, the
list, the page, and the message with its button.

These were seen on the screen in runs of builds that led up to it: the button and the list, with OCC, OCC's smaller
example and a mod with a changelog of 1,200 lines in it; two changelogs, scrolled and with the way back; and What's New
after an update, with one mod's text from its DLL and another's from a German file. Tiberian Factions' own menu button
to the changelog was seen too.

The example above was read with OCC's own code: two releases, one note for What's New, nothing to complain of. It hasn't
been seen on the screen.
