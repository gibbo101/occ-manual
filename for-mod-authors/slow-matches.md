---
title: Where a slow match spends its time
description: When a match can't keep up, OCC's log says which functions of your DLL took the time, which ones called them, and what the match held. How to read those lines, and how to turn a place into a name with a .pdb, a .map or an unstripped DLL.
tags: [OCC, mod authors, slow match, lag, performance, profiler, tick, occ_client.log, pdb, map file, addr2line, OCC_LOOK_AT_TICKS]
holds_for: OCC deb946f1
status: working
unproven: [the lines from a match that its own code makes too slow, the lookups with a .pdb and with Visual Studio's .map]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Where a slow match spends its time

## When you need this
Late matches with your mod get slow, and you want to know which part of your code does it.

**OCC writes it into its log by itself.** Your mod needs nothing for it, and neither does a player: when somebody tells
you that a match was slow, ask for their [`occ_client.log`](../playing/reporting-problems.md#the-logs) before they start
OCC again. It is a part of OCC and not a patch for EA's client, so play the match in OCC.

## What you get
While a match [doesn't keep up](../contract/how-occ-calls-your-dll.md#what-it-costs), OCC looks at your DLL about 30
times a second during its ticks. Each time it notes the function your code is in and the calls that led there. Once a
minute, and for the whole match at its end, it writes what it counted:

```
where the game's own code spent its time lately: 1240 ticks looked into, 47.2 ms each on average, 1834 looks
  in one function: RedAlert.dll+8d5b0 45.4 % (most at +8d5f1), RedAlert.dll+54fe0 18.3 % (most at +55010), RedAlert.dll+8c120 15.0 % (most at +8c1f2), ...
  in a function and all it calls: RedAlert.dll+12a40 100.0 %, RedAlert.dll+6f300 > +8c120 60.5 %, RedAlert.dll+8d5b0 45.4 %, ...; 97.9 % of the looks could be followed all the way
  outside RedAlert.dll, in Windows or waiting: 10.5 %
  the longest was tick 29892 with 312.6 ms: there were vehicles 405, infantry 340, buildings 212, effects 88, shots 61; player 2 (computer): 410, player 3 (computer): 377, player 1 (human): 170
```

| Line | What it says |
|---|---|
| `in one function` | The ten functions that took the most time themselves, without what they call. `most at` is the place in each where your code was seen most often |
| `in a function and all it calls` | The ten with the largest share when everything they call counts too. `CNC_Advance_Instance`, which has all of it, isn't among them. `A > B` is a function that only passes the time on: A calls B, nothing else does, and B has all of A's share |
| `outside RedAlert.dll` | Time in Windows, in a C runtime that is a file of its own, or spent waiting. Much of it can mean files written during a tick, or a lot of memory asked for and given back |
| `the longest` | The longest tick, and what the match held then, by kind and by player. Players have numbers, never names. In a match loaded from a save they go by house instead, 12 for player 1, and computer players can be marked `(human)` |

**A tick over 200 ms has a line of its own,** even in a match that keeps up:

```
tick 29892 took the game's own code 312.6 ms, 75.0 % in RedAlert.dll+8d5b0, 12.5 % outside RedAlert.dll, in Windows or waiting; the player's last order before it: tick 29880 units: move to 61,40
```

It names the function that took the most and the share outside the DLL, the larger first. Where another function held at
least half of the tick with all it calls, that follows. What a computer player ordered isn't there, as OCC isn't told.
Of more than three such ticks in five seconds the three longest have a line, and the rest are counted. In a match that
keeps up OCC looks only once a tick has run for 50 to 70 ms, so what such a tick began with is missing. In one that
doesn't, a tick of 300 ms gets about ten looks, so take its shares as rough.

**Where no tick could be looked into,** one line says so in place of the others:

```
where the game's own code spent its time lately isn't known: none of 1240 ticks could be looked into. There may have been no memory to read RedAlert.dll, or it can't be read
```

OCC reads your DLL's file once, when it first looks, to find where its functions start. In a large match with a large
DLL there may be no memory left for that. The match goes on all the same.

## How to read it
1. **Start with `in a function and all it calls`.** At the top are the tick's main steps. Go down to the first
   function whose share you didn't expect. That is the one to look into. In a chain with `>`, begin with the last.
2. **Then look at `in one function`.** It often has something that the first one calls, such as a search through all
   objects. Either that is slow, or it is called too often.
3. **Don't read much into a few points.** Two runs of one save had the same function on top, once with 28 % and once
   with 24 %, from some 800 looks each.
4. **Compare** with a log of the same match earlier on. What grows faster than the number of objects is what makes late
   matches slow.

In the example, `6f300` only hands on to `8c120`, which takes 60.5 % of the time with what it calls. Most of that is in
`8d5b0`, so `8c120` most likely calls it too often, or for too many objects.

## From a place to a name
A place counts from where the DLL starts in memory, in hex. You need the names of **exactly that build**, so keep them
for every build you give out.

**With a `.pdb`:** open the DLL in WinDbg with its `.pdb` beside it, `windbg -z RedAlert.dll`, and ask for
`ln RedAlert+8d5b0`, without the `.dll`.

**With a `.map` from Visual Studio**, which the linker writes with `/MAP`:
1. Near the top it says `Preferred load address is`, most often `10000000`. Add the place to it: `1008d5b0`.
2. Find that number in the column `Rva+Base`. If it isn't there, take the last one that is smaller: that function
   holds the place. Static functions have a list of their own at the file's end, so look there as well.

**With MinGW**, and a DLL that wasn't stripped: add the DLL's image base to the place, and look the sum up. With a base
of 62400000:

```bash
i686-w64-mingw32-objdump -p RedAlert.dll | grep ImageBase
```

```bash
i686-w64-mingw32-addr2line -f -C -e RedAlert.dll 0x6248d5b0
```

Look up the place behind `most at` the same way: built with `-g`, it gives the line. MinGW's own `.map`, from
`-Wl,-Map`, lacks static functions, so the DLL is the better source.

**Look up both places of a function.** OCC finds where functions start from the DLL alone. Where nothing in the file
tells, two can count as one, under the name of the first. The place behind `most at` is then in the right one.

## Look at every tick
`OCC_LOOK_AT_TICKS=1` counts all ticks, also in a match that keeps up. Use it to see what your code spends its time on
before it gets slow. You can leave it on: in our measurement ticks took 0.2 to 0.5 % longer with it, less than two
runs alike differ by. It is [a setting like the others](running-occ.md#the-settings-you-will-use).

## How it was verified
Read from OCC's code at deb946f1. Its tests cover the counting and the lines, and one runs a DLL with a slow function in
OCC's real helper and finds that function on top. The examples have made-up numbers in the form OCC's code writes, and
the first is shortened. The MinGW steps were tried on a small DLL. In 0.1.18 itself, deb946f1, a save of a crowded match
of a published mod, with seven computer players and about 900 objects, was played twice for some 5,600 ticks with
`OCC_LOOK_AT_TICKS=1`. The log had these lines, chains too, and every look could be followed all the way. The cost was
measured there as well, against the same save without it and in 0.1.17, twice each. A match that its own code makes too
slow hasn't been seen yet. The steps with WinDbg and with Visual Studio's `.map` haven't been tried.
