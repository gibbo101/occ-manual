---
title: The options, page by page
description: Every setting on OCC's Options screen - Game Settings, Graphics, Audio, Bindings and Mods - with what it does and its usual value, when it takes effect, and what Escape puts back.
tags: [OCC, players, Options, settings, graphics, resolution, VSync, smooth shroud, audio, music, bindings, health bars, scroll speed, classic sidebar, player colours]
holds_for: OCC e3eba797
status: working
unproven: [gamma seen on a screen, "Classic player colours on other players' units and on the radar", "Player Colours set by a mod", exclusive full screen, more than one monitor]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# The options, page by page

## When you need this
You want to know what a setting does, or why one is grey.

Options is on the main menu and in the pause menu. A few settings work differently [during a
match](pause-menu.md#options-in-a-match). **OK** or Enter keeps what you changed. **Escape** closes the
screen and drops what you changed on the page you are on, but not keys or mods.

OCC keeps its own settings. At its first start it copies EA's client's: Game Settings, Graphics,
your keys, the volumes and the ticked mods. The rest of the Audio page and Hardware mouse start at the usual values
below. After that the two are apart.

## Game Settings
A setting here acts as you click it.

| Setting | What it does | Usual value |
|---|---|---|
| Health bars | Show when a unit is selected, when it is damaged too, or always | When damaged |
| Attack and move button | The left or the right mouse button gives orders | Left |
| Right-click scrolling | Holding the right button scrolls the map | On |
| Capacity bars | A unit's load shows when it is selected, or always | When selected |
| Unit queueing | Lets you order more than one of a unit | On |
| Legacy, Modern | Set the five above together, as in the 1996 game or as in a newer one | |
| Edge scrolling | The map scrolls with the pointer at the screen's edge | On |
| Constrain Cursor | Keeps the pointer inside OCC's window | On |
| Large pointers | A bigger mouse pointer | Off |
| Game speed | For missions, and the match you are in. A skirmish has its own in the lobby. [More](game-speed.md) | |
| Scroll speed | 0.5 to 15 | 4 |
| Tooltip speed | How soon a tooltip shows: at once, up to two seconds | 0.4 s |
| Profanity filter | Stars in place of swear words [in map names](accessibility.md#the-profanity-filter) | On |
| Accessibility mode | White messages in a match, and [menus read aloud](accessibility.md#accessibility-mode). There in US English only | Off |
| Default | Puts this page back | |

Credits runs the game's credits. User Agreement and Privacy Policy open EA's pages in your browser, in the game's
language. All three are hidden during a match.

**Language isn't on these pages.** OCC takes [the one chosen for the game in Steam](../for-mod-authors/languages.md).

## Graphics
| Setting | What it does |
|---|---|
| Monitor | Which screen OCC opens on |
| Resolution | From 1280 x 768 up. In Window Frame it is always the monitor's own |
| Window mode | **Windowed**, a window with a border; **Window Frame**, the whole screen without a border, the usual one; **Full Screen**, where your system allows it |
| Frame-rate cap | Automatic, the usual one, or 20 to 300. A cap turns VSync off |
| VSync | Waits for the screen, against tearing. Ticking it sets the cap to Automatic. On at first |
| Gamma | Brightness, in Full Screen only |
| Hardware mouse | On, your system draws the pointer; off, OCC does. On at first. **Always off and grey on Linux and the Steam Deck** |
| Smoothing | Units glide between the game's steps instead of jumping. On at first |
| Smooth Shroud | The edge of unexplored ground is soft and glides ahead of your units. Off is the edge of EA's client, which jumps a cell at a time. On at first. [More](#smooth-shroud) |
| Player Colours | **Remastered**, the usual ones, or **Classic**: [below](#player-colours) |
| Keep Remastered Sidebar in Classic | Keeps the new sidebar when you switch to [classic graphics](classic-graphics.md). There only when the game or mod has them. Off at first |

After a change of monitor, resolution, window mode or gamma, OCC asks whether to keep it. **Without a yes in 15 seconds
it goes back**, so a setting your screen can't show puts itself right.

**Press OK while you are still on this page.** Turning to another page drops a new monitor, resolution, window mode or
gamma.

There is no Default button. Monitor, resolution and window mode are grey during a match; change them from the main menu.

### Smooth Shroud
Ground you reach clears from the open side within half a second. Where the shroud comes back it is black at once, and
its edge darkens over half a second.

- **It changes the picture alone.** What you can see, click and hear goes by the same cells as with it off.
- **An open strip one cell wide** between hidden cells looks black, though the game counts it as seen.
- **There is no fade** at a match's start, after a restart or a load, or when a large part of the map opens at once.
- **During a match** it changes once you leave the page.
- **The radar and [classic graphics](classic-graphics.md)** keep their hard edges.
- **With a mod that has shroud pictures of its own** those are shown, and the setting does nothing. [For mod
  authors](../for-mod-authors/drawing.md#the-shroud).

### Player Colours
**Classic** gives the eight players colours after those of the 1996 game: on the map, on the radar, in the lobby and in
every list of players. It changes the colours alone and doesn't switch to [classic graphics](classic-graphics.md).

- **Only you see it.** It isn't kept in a save either.
- **The lobby has it at once.** During a match the title ends in "(Next Match)", as a match keeps its colours to its
  end, or until you restart it.
- **Missions keep their own colours.**
- **With a mod** that has player colours of its own, those stay, and Classic changes the others. Where the mod leaves
  none to change, the list is grey and its title ends in "(Set by a Mod)". [For mod
  authors](../for-mod-authors/player-colours.md#occs-own-choice-remastered-or-classic).

## Audio
| Setting | What it does |
|---|---|
| Seven volumes | Master, music, gameplay, ambient, interface, notifications and unit replies. At first they are as in EA's client, or 80; 0 is silent |
| Play audio in the background | Off makes OCC silent while another window is in front. On at first |
| Voice subtitles | Words under the films. The announcer's lines have none. On at first |
| Music | Remastered, Classic or Bonus, the usual one |
| Effects, voices | Remastered, the usual one, or Classic |
| Jukebox | From the main menu: pick what plays in matches. [More](music.md#the-jukebox) |
| Music Now Playing | The track that plays, named with the music at 0 too. With a jukebox list playing in a match, the buttons beside it change track |
| Default | Puts this page back |

## Bindings
- Click a row and press the new key, alone or with Ctrl, Alt or Shift. To keep the old
  key, right-click a row. Escape keeps it too, and closes Options.
- If the key is taken, OCC asks. **Accept** moves it to the new command.
- **Force fire** (Ctrl) and **force move** (Alt) can't be changed.
- The chat keys are listed, but do nothing until OCC has multiplayer.
- **Default** puts every key back.
- **A mod can bring commands and keys of its own.** The page then names the mod at the top, with the mod's own commands
  before the game's. What you change there counts only while that mod plays, and Default puts the mod's own keys back.

The keys themselves are on [Mouse, keys and scrolling](controls.md).

## Mods
[Mods and their order](mods.md).

## How it was verified
Each setting was read from OCC's code at e3eba797 and its settings file. OCC's test notes have the pages used and
compared with EA's client. Gamma, exclusive full screen and a second monitor haven't been seen.

Player Colours was read at 937c3e60 with its tests. At 2dff3e2a Classic was picked and seen in the lobby with six
players and in a skirmish, on the player's own units and buildings: before and after loading a save, and in classic
graphics. The title said "(Next Match)" during the match. Other players' units, the radar and "(Set by a Mod)" haven't
been looked at. The track's name with the music at 0 was read at 1928af83 with its tests. Smooth Shroud
was read at 3b69145a with its tests. It was seen in matches: ahead of a moving unit, at the map's border, and after a
restart and a quick load.
