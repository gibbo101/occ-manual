---
title: Tell players what's new
description: "Show your players once what an update of your mod brought, on OCC's main menu: from the mod's changelog.txt, the easy way, or from the News element of Pages_Mod.xml, when it shows and when not, how it looks, a scene of your own for it, and how to try it."
tags: [OCC, mod authors, news, What's New, update, release notes, changelog, News, Release, Note, Pages_Mod.xml, Workshop, News_Text, News_Back, News_Changelog, changelog.txt, occ_settings.ini, mods.loaded]
holds_for: OCC 3c5e01a5f
status: working
unproven: ["news in a scene of a mod's own seen on the screen", "the example on this page seen on the screen"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Tell players what's new

## When you need this
You update your mod and want its players to know what changed. OCC shows it to them once, on the main menu.

## Two ways
| | Write | Good for |
|---|---|---|
| **The easy way** | [`changelog.txt`](mod-changelog.md), a text file beside your `ccmod.json` | Nearly every mod. You write each release once: What's New comes from it, and the player can read all of it under Mods Changelog |
| **The other** | `News` in your mod's `Data/XML/Pages_Mod.xml` | News in other words than the changelog's, under another title, or in a scene of your own |

Neither needs a DLL, so a pack of art can have news too. A DLL can [give the same text](data-from-your-dll.md) itself.

**With both,** the news is what `News` says, and it has a button to the changelog.

What the changelog's lines give is on [its own page](mod-changelog.md#whats-new). The next part is for `News`, and the
rest for both.

## Write News
```xml
<?xml version="1.0"?>
<ModPages>
    <News Name="My-Mod" Title="My Mod" Workshop="1234567890">
        <Release Version="1.2.0">
            <Note Text="The harvester flees when it is shot at"/>
            <Note Text="A new map for four players"/>
        </Release>
        <Release Version="1.1.0">
            <Note Text="Two new maps"/>
        </Release>
    </News>
</ModPages>
```

- **`Name`** is what OCC remembers the player's last news under. Players don't see it if you give a `Title`. **Never
  change it,** and give a test copy of your mod the same one.
- **`Workshop`** is the number of your Workshop item, for a button that opens its page. Leave it out and there is none.
- **`Version`** has two or three numbers, and `1.2` is the same as `1.2.0`. It needn't be the one in `ccmod.json`, but
  each update with news needs a higher one.
- **Twelve notes a release at most,** a line each. Players read them on the way into a game, so few and short is best.
- **Texts are plain words or [text IDs](languages.md).**

Every attribute is on [Pages_Mod.xml](../contract/pages-xml.md#news). If your mod has that file already, put `News` in
its `ModPages`.

**The name `OCC` is taken.** OCC tells its own news under it. News with that `Name`, in any case, is left out, and the
log and the check say so.

**To go over to a changelog later,** take `News` out. What a player has seen is then kept under your mod's `name` in
`ccmod.json`, with a `-` for each space. If your `Name` was the same, such as `My-Mod` for My Mod, nobody is told
anything twice. If not, players see your newest release once more.

## Who sees what
**News is for updates only.**

| The player | Sees |
|---|---|
| Loads your mod for the first time | Nothing |
| Had your mod, and updated it | Every release newer than the last one seen, the newest first |
| Had your mod before it had any news | The newest release alone |
| Switched your mod off, and on again after an update | What is new since |
| Went back to an older version | Nothing |

- **When:** the first time the main menu opens after a start, once the opening film is over. After a match that was
  started without the menu it comes on the way back.
- **Once.** It counts as seen when the player lets go of it, with the button, Escape or Enter. For its first half
  second it stays, whatever is pressed.
- **A mod that is updated while OCC runs** shows its news at the next start.
- **Several updated mods** share one message, the winning mod's news first, each under its title. There is no Workshop
  button then, and no mod's own scene. OCC's own news comes before all of them.
- **A mod with a [changelog](mod-changelog.md)** shows its 12 newest notes at most, then "More in the full changelog".
  All of them then count as seen. The message has a button, **Full changelog**. A click on it counts as letting go. It
  opens that mod's changelog, or the list if several mods in the message have one.
- **Of two mods with one `Name`** only the winning one's news shows.
- **EA's client** passes over the file and shows no news.

## How it looks
News comes in the game's own message box, under the heading "What's New", in the player's language. Below it
is a list from one left edge: your title in larger gold letters over a line, each version in gold, and the notes in
a light colour, each with a dash.

- **12 to 14 rows show at a time,** depending on the screen, and empty ones count. The rest scrolls with the mouse wheel
  or the bar, and the heading stays.
- **The rows stand a quarter of a line apart,** and there is more room above the next mod's title.
- **On a small screen the letters are larger** than the box's usual ones: by a third at 1280 by 800 and at 1280 by 720.
  The box grows for them. From 1920 by 1080 on they are the game's own size.
- **In [accessibility mode](../playing/accessibility.md)** the voice reads the heading, then each mod's title and its
  newest release.
- **If your mod replaces the message box's scene** with one that has no frame round it, the news is plain lines there
  and doesn't scroll. What is past the text's place isn't drawn.

## In a scene of your own
Name [a scene](scene-files.md) in `News`: `Scene="Art/GUI/My_News.bui"`. OCC fills these widgets in it:

| Widget | What it is |
|---|---|
| `News_Text` | A text that gets all the news: each version, then its notes, a line each. **Needed** |
| `News_Back` | The button that lets go of it. **Needed** |
| `News_Title` | A text that gets your title |
| `News_Workshop` | The button to your Workshop page, hidden without a number |
| `News_WorkshopText` | A text that goes with that button |
| `News_Changelog` | The button to your [changelog](mod-changelog.md), hidden without one |
| `News_ChangelogText` | A text that goes with that button |

- **It shows only when no other mod and not OCC has news** at that start. Else yours is in the shared message.
- **`News_Text` doesn't scroll.** Someone who was away for long gets every release since, or the 12 newest notes if you
  have a changelog. So give it room, and take old releases out of the file in time.
- **OCC adds no heading there.** Put your own in the scene.
- A scene that can't be read or lacks a needed widget gives way to the message box, and the log says so.

## Try it
News shows once, so to see it again you have to make OCC forget:
1. Start OCC with your mod loaded, and close it. That makes the mod one you had before.
2. Open `occ_settings.ini` in `Documents\CnCRemastered`. It has a line such as `news.MY-MOD=1.2.0`: your `Name`,
   or your mod's name for a changelog, in capitals and with the last release seen.
3. Put an older version there, such as `1.0.0`, and save the file.
4. Start OCC. The menu opens with every release newer than that.

The lines that start with `mods.loaded` are the mods this player has ever loaded.

[Check your mod](check-your-mod.md) finds a version that isn't one, a release without notes, a thirteenth note and a
scene that can't show the news. In the log the lines start with `mod pages:` and `mod news:`. For a changelog's own
slips see [its page](mod-changelog.md#when-something-doesnt-show).

## How it was verified
Read from OCC's code at 3c5e01a5f, whose tests cover who sees what, the record, the box, a mod's scene, the button to
the changelog and every slip named here. In earlier builds small mods were seen to show nothing at their first start and
their news after an update. The list was scrolled and let go of, and was gone at the next start. The box with its rows
as they stand now was seen at two sizes of screen, and with the Full changelog button since. A mod's news in a scene of
its own hasn't been seen. The heading in other languages was read at 558a0dab.

OCC's own news was seen in a run of cb792d2f: after an update, not again at the next start, and not at a first start.

The example's file was tried with OCC's own code for reading it and for who sees what: a first load, the next start, an
update, an older version, and the steps under [Try it](#try-it). It hasn't been seen on the screen.
