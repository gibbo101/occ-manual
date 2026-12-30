---
title: Build keys
description: Give your mod's own buildings, units and superweapons a key and a row on the Bindings page, with CNCModGameCommands.xml and your input configuration.
tags: [OCC, mod authors, hotkeys, bindings, CNCModGameCommands.xml, INPUTTRANSLATORCONFIGURATIONS.XML, GAME_COMMAND_RA_MOD_CUSTOM_BUILD]
holds_for: OCC e3eba797
status: working
unproven: [the parts on this page run as written]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Build keys

## When you need this
Your mod has things to build that Red Alert doesn't, and they have no key, or your DLL has a command of its own that
needs one.

Each build tab has keys of its own. A key there does what a click on the item's icon does, and with Shift queues five
units. OCC knows the game's own items. For yours, two files:

1. **`Data/XML/CNCModGameCommands.xml`** says which command builds which item. `Name` is the name your DLL gives the
   sidebar entry:

```xml
<ModGameCommands><CNCModGameCommandManager><CNCModGameCommands>
    <Command Name="GTWR"><GameCommand>GAME_COMMAND_RA_MOD_CUSTOM_BUILD1</GameCommand></Command>
</CNCModGameCommands></CNCModGameCommandManager></ModGameCommands>
```

   Your file is searched before OCC's own list, so it can move one of the game's items to another command too. An item
   of the other side, as in a captured factory, has a command of its own: `COMMAND_RA_CAPTURED_SOVIET_…` for a player
   who looks Allied.

   There are 50 free commands, `GAME_COMMAND_RA_MOD_CUSTOM_BUILD1` to `50`. You can also give your item one of the
   game's commands, and with it that item's key.

2. **Your copy of `INPUTTRANSLATORCONFIGURATIONS.XML`** gives the command its key. It replaces the game's file whole, so
   start from the game's. In the `InputContext` of the item's build tab add:

```xml
<InputMapping>
    <GameCommand>GAME_COMMAND_RA_MOD_CUSTOM_BUILD1</GameCommand>
    <InputMappingKey><Key>VIRTUAL_KEY_G</Key></InputMappingKey>
</InputMapping>
```

   The tabs' contexts are `TACTICAL_CNC_BUILD_STRUCTURES`, `TACTICAL_CNC_BUILD_INFANTRY`, `TACTICAL_CNC_BUILD_VEHICLES`
   and, for superweapons, `TACTICAL_CNC_SUPERWEAPONS`. For a row on the Bindings page, add to the `KeyConfigs` of a
   `KeyConfigurationTable`:

```xml
<KeyConfig>
    <ContextName>TACTICAL_CNC_BUILD_STRUCTURES</ContextName>
    <GameCommand>GAME_COMMAND_RA_MOD_CUSTOM_BUILD1</GameCommand>
</KeyConfig>
```

Only the winning mod's copy of each is read.

**EA's client reads the first file but not a mod's copy of the second**, so there the item gets no key: [Mod hotkey
commands](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/mod-hotkey-commands).

## A key for a command of your own
**In OCC the simpler way is [Key commands](key-commands.md):** your DLL names its commands, with words, a key and a
place on the Bindings page. What follows works in EA's client too.

EA left four commands for a mod's DLL: [Mod hotkey
commands](https://gibbo101.github.io/remastered-modding-field-manual/launcher-data/mod-hotkey-commands) has the DLL's
side, which is the same in OCC. In OCC a mod can also give them their first key:
1. Set `CNCEnableModHotKeyGameCommands` to `True` in your `GameConstants_Mod.xml`.
2. In your copy of `INPUTTRANSLATORCONFIGURATIONS.XML`, fill in the empty `Key` of `GAME_COMMAND_CNC_MOD_COMMAND_1`, up
   to `_4`, in the context `TACTICAL_CNC`.

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the pairs and the tabs' keys.
