---
title: Messages and the match's end
description: How OCC shows the messages the DLL sends, at the map's top left in the game's own words; what happens at victory, defeat and Quit; the score screens; and what is loaded afresh for the next match.
tags: [OCC, messages, taunts, game over, victory, defeat, score screen, quit, ModText.csv, ScoreBarSet]
holds_for: OCC 922f2634
status: working
unproven: [taunts and other players' defeats seen in a match, the result's announcer line heard on speakers, a mod's own score scene]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Messages and the match's end

## When you need this
Your DLL sends messages or ends a match, and you want to know what the player sees; or your mod changes the words or the
screens.

## Messages
They go in one list at the map's top left, in the chat scene of the player's faction, a mod's first.

| The DLL sends | OCC shows |
|---|---|
| A direct message | In white: the text of the text ID it names, or its own text if it names none. An ID with no text shows nothing, and the log says so |
| A player's defeat | `TEXT_PLAYER_DEFEATED` with the name, in that player's colour |
| A computer's taunt | `TEXT_COMP_TAUNT_MSG1` to `13` for 0 to 12, `TEXT_COMP_TAUNT_NO_HUMANS` for 13, in that player's colour |
| A player leaving | `TEXT_AI_TAKEOVER` with the name, in that player's colour |

- In [accessibility mode](accessibility.md) every line is white, in a wider list with larger letters.
- A player's colour here is [the one on the radar](../for-mod-authors/drawing.md#colours).
- **One timer runs for the whole list.** Each new line brings the list back and starts the timer again with its own
  seconds, or `ChatFadeTime`'s (5) when it gives none.
- The list grows to four rows on a 16:9 or wider screen, and to five or six on a taller one, then has a scroll bar. In
  accessibility mode it is always three rows tall. Every line is kept, up to 5000. Only the bar takes the mouse; clicks
  on the lines reach the map.
- A message whose text starts with `@@` isn't shown. Tiberian Factions uses that mark to talk to the client it patches.
- `TEXT_INSUFFICIENT_FUNDS_MESSAGE` shows only while something is being built.
- The list starts empty after a restart or a load.

Where the words come from, and how a mod changes them, is in
[Your factions, text and art in data](../for-mod-authors/faction-data.md#text-any-csv-under-data).

## The match's end
When the DLL's game over event names the player, or no player in a campaign:
1. OCC stops advancing the DLL and takes no more orders. The top bar goes grey and the pause menu can't be opened.
   The map still scrolls, and in a skirmish the Player button still opens its list. Neither works while the
   [1996 sidebar](classic-graphics.md#when-the-match-is-decided) shows.
2. "MISSION ACCOMPLISHED" or "MISSION FAILED" shows across the map in red, whichever side won. A match scene that tints
   the text anything but white has its own tint.
3. The announcer says it: [Announcer lines OCC says itself](announcer-lines.md).
4. After five seconds, or on Escape, comes what follows.

| After | What follows |
|---|---|
| A skirmish of two players or more | The score screen |
| A skirmish of one player | The screen the match was started from |
| A won mission | Its films, the score screen, then [what the win leads to](campaigns.md#what-a-missions-end-leads-to) |
| A lost mission | Its films, then the question whether to try again |

## The score screens
**After a skirmish:** `RA_UI_SCORESCREEN_MULTIPLAYER.BUI`. The winning team and player, the time played without pauses,
and a row for each player: resources gathered, units killed, buildings razed. Each bar is the player's share of its
column's total. The figures are your DLL's own, from the game over event. A mod can name a faction's
[bars](../for-mod-authors/faction-data.md#score-screen-bars) and icon.
- **The order of the rows** goes by the player's shares of the three columns added up, whoever won. Equal ones keep the
  lobby's order.
- **The emblem behind them** is the side of the winner highest in the rows. After a draw it is the first row's, and
  nobody is named as the winner.

**After a won mission:** `UI_RA_SCORESCREEN_SINGLEPLAYER.BUI`. Time, leadership, efficiency, losses, credits left and
the mission's eight best scores. A new one among them can be given a name of up to 20 letters. A win that unlocks
something in [the bonus gallery](bonus-gallery.md) says so at the top. There is no score screen for a campaign with
`SkipScoreScreen`, a mission with `JumpToMissionOnComplete`, or one whose DLL sends a score of -1.

Continue, Escape or Enter goes back to the screen the match was started from, or on with the campaign.

## Quitting, and the next match
Quit in the pause menu asks first, then goes straight back to the lobby or Mission Select, or to the main menu if the
match was started from neither. There is no result and no score screen. Your DLL isn't told.

**Every match loads your DLL afresh**, and so do Restart and [the load of a
save](../contract/how-occ-calls-your-dll.md#loading-a-save), so its variables start from their first values. Nothing of
the last match can stay behind.

## When the game's code stops working
If the game's or a mod's code crashes, or gives no answer for 15 seconds, the match ends without a result. OCC goes back
to where the match was started from and says so: [When something goes
wrong](reporting-problems.md#a-match-doesnt-start-or-ends-by-itself).

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the list, its timer, each kind of message, which game over events
count, and the score screens' figures. OCC's test notes have skirmishes and missions ended, five matches in a row
in one run, and the screens compared with pictures of EA's client. Taunts, defeats and leaving are covered by tests
alone. The order of the rows and the emblem were read at 4fc83142, and a match that ends as the game stops working at
922f2634. Tests cover them.
