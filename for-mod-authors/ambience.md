---
title: Ambience
description: Choose the background sound of a map - in the map file itself in OCC, in INSTANCES.XML as in EA's client, or with an environment of your own in AMBIENTSFXAUDIO.XML.
tags: [OCC, mod authors, ambience, AmbientSFXEnvironmentName, AMBIENTSFXAUDIO.XML, INSTANCES.XML, wind, birds]
holds_for: OCC e3eba797
status: working
unproven: [a map's own line heard, the entries on this page run as written]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Ambience

## When you need this
Your snow map has birdsong, or you want a sound of your own behind a map.

A match plays one looping sound and, now and then, a single one. The map's **environment** names both. OCC takes the
first of these:

1. The map file's own line. This is OCC's addition:

   ```ini
   [Basic]
   AmbientSFXEnvironmentName=Ambient_Arctic_Day
   ```
2. `AmbientSFXEnvironmentName` in the map's entry in `INSTANCES.XML`, as in EA's client.
3. `Ambient_Temperate_Day`.

The game has `Ambient_Temperate_Day`, `Ambient_Arctic_Day`, `Ambient_Desert_Day` and `Ambient_Interior`, which is
silent.

For your own, ship a `Data/XML/AUDIO/AMBIENTSFXAUDIO.XML` with only your entries. The looping sound and the single one
are two entries with the same environment name. The delays are the shortest and longest wait between two:

```xml
<AmbientSFXAudio>
    <AmbientSFXManager>
        <AmbientLoopEvents>
            <AmbientLoopEvent Name="My_Marsh">
                <SFXEnvironmentTypeName>My_Marsh</SFXEnvironmentTypeName>
                <SFXEvent>My_Marsh_Loop</SFXEvent>
            </AmbientLoopEvent>
        </AmbientLoopEvents>
        <AmbientIntermittentEvents>
            <AmbientIntermittentEvent Name="My_Marsh">
                <SFXEnvironmentTypeName>My_Marsh</SFXEnvironmentTypeName>
                <SFXEvent>My_Marsh_Frog</SFXEvent>
                <MinDelaySeconds>20</MinDelaySeconds>
                <MaxDelaySeconds>45</MaxDelaySeconds>
            </AmbientIntermittentEvent>
        </AmbientIntermittentEvents>
    </AmbientSFXManager>
</AmbientSFXAudio>
```

Both events must be in your `SFXEVENTSNONLOCALIZED.XML`: [Sound](sound.md).

**If you hear nothing:** the ambience is silent while Effects is on Classic in Options > Audio. The log's `ambience:`
line names the environment of each match, and says so if the game's data lacks it.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the three places and a mod's own entry.
