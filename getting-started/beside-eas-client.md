---
title: "How OCC compares with EA's client, in figures"
description: "Starting times, loading times and memory use of OCC and EA's client, side by side on the same machines, with how each was measured."
tags: [OCC, EA's client, comparison, start-up, loading time, memory, Steam Deck]
holds_for: OCC as built on 23 December 2026 for the times, OCC 231df76b for the memory
status: working
unproven: [other PCs, more starts of the rows with one, memory with both started the same way, times and memory with the 64-bit OCC]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# How OCC compares with EA's client, in figures

## When you need this
You want to know what OCC changes for you before you install it.

> [!WARNING]
> These are early figures, from one to three starts each on our own machines. OCC is still changing, and your figures
> will differ. **They were all taken before OCC became [a 64-bit program with a
> helper](what-occ-is.md#the-two-programs),** and haven't been taken again since.

## Starting the game
From the click on Red Alert, in seconds. Less is better.

| Until | On | EA's client | OCC | Starts of each |
|---|---|---|---|---|
| The opening film | A desktop PC | 21.8 | **7.3** | 1 |
| The main menu | A desktop PC | 33.0 | **18.5** | 1 |
| The opening film | A Steam Deck | 18.9 | **8.6** | 3 |

**What OCC saves is before the film.** From the film to the menu both took the same 11.2 seconds.

## Starting a skirmish
From Start until the map shows, in seconds.

| On | EA's client | OCC | Starts of each |
|---|---|---|---|
| A desktop PC | 4.6 | **1.2** | 3 |

It was the same map with six players. One of EA's client's three starts took 6.3.

## Memory
On a desktop PC at 1920 by 1080, in MB. Less is better.

| | EA's client | OCC | Starts of each |
|---|---|---|---|
| At the main menu | 927 | **240** | 3 and 2 |
| A quiet match, 90 seconds after Start | 1,011 | **442** | 2 and 2 |
| A crowded match with 600 units and buildings, 90 seconds after Start | 1,037 | **553** | 1 and 2 |
| Back at the main menu after the matches | 997 | **359** | 1 and 2 |
| Video memory in the crowded match | 2,249 | **581** | 1 and 2 |

EA's client is two programs, the client and its match server, and its figures are the two added together. OCC was one
then; now it is two as well.
OCC's figures are the average of its two starts. **Its video memory is a rough figure:** the two were 453 and 709.

**What wasn't the same for both:**
- EA's client was started through Steam, and OCC directly.
- The players' starting places weren't fixed.
- A crowded battle goes differently each time.

The player's side, the zoom, the lobby's options and the order of the matches were the same.

## How far to trust them
- **Many rows are a single start,** so another try may come out differently.
- **Your PC will give other figures,** in both.
- Frame rates and big mods aren't covered here.

## How it was verified
- **Times:** each start was filmed and timed from the film. The Steam Deck's figures are the middle of three.
- The three rows from the click on Red Alert went through Steam in both, so OCC's include the part where EA's client
  starts first and hands over.
- EA's client and OCC ran on the same machine, on 23 December 2026, OCC as built that day.
- **Memory:** each program's own share, read from outside it, and video memory from the graphics card's driver for each
  program. OCC 231df76b on 28 December 2026, and EA's client on 27 and 28 December.
