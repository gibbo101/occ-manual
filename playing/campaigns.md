---
title: Campaigns
description: How a mission is started and what its difficulty changes, what follows a won or lost mission, when a mission's films play and what the DLL hears of them, lines shown at set times, how to find the Ant missions, how one mission's units and timer reach another, and where progress is kept.
tags: [OCC, campaign, mission, movies, briefing, Mission Select, campaign map, retry, RestoreAllUnits, RestoreMissionTimer, MapStageUnlock, ScheduledText, Ant missions, Jurassic_Button_1, progress, occ_campaigns.ini]
holds_for: OCC d40584d7
status: working
unproven: [the Ant missions played through, a campaign played through mission by mission, a scheduled line's sound heard on speakers, an after-score film, Tiberian Dawn's films]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Campaigns

## When you need this
Your mod adds or changes campaign missions and you want to know what OCC does between them. The names here are those of
EA's data: a mission's **instance** is its entry in `INSTANCES.XML`, with its map and briefing; its **mission type**, a
`ProgressiveCampaignMissionTypeClass`, places it in a campaign; a **stage** is what one win opens. To add a campaign of
your own, start at [Add a campaign](../for-mod-authors/campaign-mod.md).

Or you want to play [the Ant missions](#the-ant-missions), or [a mission of your own](own-missions.md): yours, the
Workshop's and your mods' are on Mission Select's Custom Maps tab, and can be saved and loaded.

## Starting a mission
- **Start New Game** asks for your side and starts that campaign over at its first mission. What you have unlocked and
  won stays on Mission Select.
- **Mission Select** lists each mission you have unlocked, with a mark for the hardest difficulty you won it at.
  **Introduction** plays its opening films. **Completion** plays its winning ones, once you have won it.
- **Casual, Normal or Hard** is a slider on both. It changes only your own side: its strength, speed, costs and the
  like, by [the game's rules](../for-mod-authors/ai-difficulty.md#what-ai-difficulty-does-by-itself). The enemy always
  plays by Normal's. Mission Select's is one for all its tabs, and is kept as soon as you move it.

## What a mission's end leads to
| After | OCC |
|---|---|
| A win | The campaign map, with the next stage's territories. The next mission starts at once for a stage with `SkipMapSelect`, a campaign with `SkipMapSelectScreen`, or an instance with `JumpToMissionOnComplete` |
| The campaign's last win | The main menu, after the credits if the campaign's look has `CreditsAfter`. Mission Select for a campaign with both `SkipScoreScreen` and `SkipMapSelectScreen` |
| A loss | "Try again?": Yes starts it again at the same difficulty. With a save there is Load too |
| Quit | Nothing is kept |

**A next mission that starts at once** plays at the difficulty of the one just won, also when you won it from a loaded
save. After an earlier mission won again it is the campaign's own.

A mission started from Mission Select goes back there wherever the table says the main menu, and after Quit.

What a win opens is its mission type's `MapStageUnlock`, a stage of the campaign's `CampaignMapSelectMapClass`. Every
mission of that stage is then in Mission Select, if its instance has `ShowOnMissionSelect`.

Winning an earlier mission again leaves a campaign that stands further on where it is, unless the campaign has
`SkipMapSelectScreen`. EA's client sets it back.

## The Ant missions
The four are hidden, as in EA's client. To find them, hold **Shift** and click the loudspeaker at the top right of the
main menu. You hear an ant bite, and from then on Mission Select has the Ant tab, with the first mission. Without Shift
nothing happens.

- **Winning one starts the next** at once and at the same difficulty, with no score screen or map between them. After
  the last, Mission Select opens.
- **They stay found**, with every mod, but those you found in EA's client have to be found again here.
- **In a main menu scene of your own** the place is a button named `Jurassic_Button_1`. With more, numbered on from 1,
  the player has to find them all. OCC hides each as it is found, and all of them once the first Ant mission is open.
  With no such button in your menu, the missions can't be found while your mod is on.

## Films and briefings
| When | What plays |
|---|---|
| A side is chosen in Start New Game | The campaign's `IntroMovie` |
| A mission starts | What your DLL asks for: the opening films and the text briefing, in the order it sent them. An instance's `ShowBriefingScreen` adds the briefing if the DLL sends none, and `StartPaused` drops the DLL's |
| During a mission | Each movie event your DLL sends |
| A mission ends | The films its game over event names |
| The score screen closes | The event's after-score film |
| The campaign map opens | Its stage's film |

- **A name on its own**, as `ALLY1`, is looked for among Red Alert's films, a mod's copy first:
  `Data/ART/MOVIES/RA/ALLY1.BK2`. A mod can put a folder before it, `RA/` or `TD/`.
- **The match is held until the last one is over.** Your DLL then gets one movie-done request, however many it sent. If
  it waits for a film, it should wait for one answer.
- **A click or Escape** goes on to the next.
- **A skirmish shows none.** Your DLL is told at once that they are done. The same goes for a campaign mission's opening
  films and briefing after a Restart or a retry. [A mission of the player's own](own-missions.md) shows them again.
- A build of OCC without its movie decoder passes over the films and still shows the text briefing.

## Lines at set times
A mission can show lines without your DLL sending them. Put this in its instance:

```xml
<ScheduledText>
    <Entry>
        <StartTimeSeconds>10.0</StartTimeSeconds>
        <DisplayTimeSeconds>35.0</DisplayTimeSeconds>
        <Text>TEXT_RA_TUTORIAL_MESSAGE_4</Text>
        <SoundEffectName>BLEEP11</SoundEffectName>
    </Entry>
</ScheduledText>
```

- `Text` is a text ID. `SoundEffectName` is a sound's name as your DLL would send it, without `RAR_SFX_`. It can be left
  out, and `DisplayTimeSeconds` for the usual 5 seconds.
- `StartTimeSeconds` counts play: a film, a briefing or a pause doesn't use it up. After a load, only the lines still to
  come are shown.
- `TIMER_STARTED` as the `Text` shows nothing; the announcer says that the timer has started. The instance's
  `ExternalGameID` must be `RedAlert`.

## What one mission hands to a later one
Two fields in the later mission's type:
- **`RestoreAllUnits`** names an earlier mission's **instance**. What was standing when it was won goes to your DLL
  through `CNC_Restore_Carryover_Objects`, before the start.
- **`RestoreMissionTimer`** names an earlier **mission type** of the same campaign. Its timer, at the same difficulty,
  is set with `CNC_Start_Mission_Timer` after the start; `DefaultMissionTimer` when none was kept.

Units are kept in your DLL's own numbers, so they are handed on only with the same mods and a DLL in the same place,
whatever its build. **If you renumber your units between versions, a carried unit can turn into another.**

## When a mission can't start
The screen it was started from comes back with "This mission couldn't be started. It may need a mod that is off." The
reason is in OCC's log.

## Where progress is kept
`Documents\CnCRemastered\occ_campaigns.ini`. A mod's own campaigns are kept under the `ID` in its `Campaigns_Mod.xml`,
so taking the mod out and putting it back loses nothing, and another mod's campaign of the same name doesn't take it
over. Red Alert's own campaigns keep theirs, also on a mod's tabs. Progress made in EA's client isn't read, and never
changed.

## How it was verified
Read from OCC's code at d40584d7, whose tests cover the stages, what each win opens, the kept file, films' order, the
carried units and timers, and the hidden button and what it opens. OCC's test notes have, with the stock DLL: a loss
replayed and won, the campaign map opening the next mission, Allied 10A leading to 10B with its timer, films before,
during and after missions, and scheduled lines through a pause and three loads. At e3eba797 a mission was played with
Casual's prices and with Hard's, which also held after a load. No campaign has been played through from start to end on
record.
