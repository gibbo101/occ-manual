---
title: "Key commands"
description: "Give your mod key commands of its own that the player finds on the Bindings page, and give the game's commands other keys, such as W, A, S and D to move the map, with two functions in your DLL."
tags: [OCC, mod authors, OCC_Get_Key_Commands, OCC_Handle_Command, hotkeys, bindings, WASD, OCC_KEY_TAKE, key set]
holds_for: OCC e3eba797
status: working
unproven: []
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Key commands

## When you need this
Your mod has an order of its own that needs a key, or you want the game's commands on other keys while your mod plays.
EA's client has [four mod commands without names](build-keys.md#a-key-for-a-command-of-your-own) for this, which go on
working in OCC.

## Name them
**Your DLL needs [`OCC_Contract`](../contract/occ-exports.md#the-header) first,** or OCC makes none of its calls. Copy
the header `occ_mod.h` from there.

```cpp
#include <windows.h>
#include "occ_mod.h"

static void Add_Key(OccKeyCommands* list, const char* name, const char* text, const char* group, int key,
                    uint32_t flags)
{
    if (list->count >= OCC_ROOM(list)) {
        return;
    }
    OccKeyCommand* entry = &list->entries[list->count++];
    occ_put_text(entry->name, sizeof(entry->name), name);
    occ_put_text(entry->text, sizeof(entry->text), text);
    occ_put_text(entry->group, sizeof(entry->group), group);
    entry->key = key;
    entry->flags = flags;
}

OCC_API void OCC_CALL OCC_Get_Key_Commands(OccKeyCommands* commands)
{
    occ_put_text(commands->id, sizeof(commands->id), "MyMod");
    occ_put_text(commands->title, sizeof(commands->title), "My Mod");
    Add_Key(commands, "DropSmoke", "Drop smoke", "", 'K', OCC_KEY_CTRL);
    Add_Key(commands, "Unload", "Unload transports", OCC_KEYS_COMMANDS, VK_OEM_5, OCC_KEY_TAKE);
}
```

**Drop smoke** is on Ctrl+K, and stands at the top of the page under "My Mod hotkeys". **Unload transports** stands with
the game's commands and takes the backslash, which Deploy had.

- **Never change `id` or a command's `name`,** as the player's keys are kept under them. Give the `id` from your first
  version on. Without one it is your mod's folder, so a copy from the Workshop and one from elsewhere each keep a set.
- **Give the same list every time.** It is also asked for at the main menu, of a copy of your DLL that never had
  `CNC_Init`. If that copy can't load, the page there shows the game's keys alone.
- **Leave the word "hotkeys" out of the title,** as OCC adds it.
- **A mistake costs only that command, or only its key.** The log says which.
- **Can't be a command's key:** Escape, Shift, Ctrl and Alt by themselves, the Windows keys, the mouse buttons, and a
  keyboard's keys for sound and the browser.

## Do them
```cpp
OCC_API int32_t OCC_CALL OCC_Handle_Command(const OccCommand* command)
{
    if (strcmp(command->name, "DropSmoke") == 0) {
        My_Drop_Smoke(command->player_id, command->cell_x, command->cell_y); // your own
        return 1;
    }
    return 0; // no command of mine
}
```

- **One call for each press,** between two ticks, however long the key is held. None comes while a menu is open or once
  the match is decided.
- **The cell** is the one under the pointer, as your DLL counts cells, or -1, -1 off the map.
- **It is an order, so it may change the match.** Act for `player_id`, and read no keyboard, mouse or file here.
- **Without this function** your own commands aren't on the page, and their keys do what they did before.

## Where a command stands
`group` puts a command at the end of one of the page's groups. It is only the place on the page: a command in
`AlliedVehicles` works for every side.

| Group | What is in it |
|---|---|
| `Commands` | The sidebar's tabs and buttons, quick save and load, orders to units |
| `Camera`, `ControlGroups`, `Bookmarks` | Scrolling and zooming; groups 0 to 9; places on the map |
| `Messages`, `Music` | Chat; the next and the previous track |
| `AlliedStructures`, `AlliedInfantry`, `AlliedVehicles`, `AlliedSuperweapons` | What the Allies build and fire |
| `SovietStructures`, `SovietInfantry`, `SovietVehicles`, `SovietSuperweapons` | The same for the Soviets |

Without a group, or with one the page doesn't have, the command stands with your mod's own, first on the page under "My
Mod hotkeys". The game's groups follow under "Red Alert hotkeys". A group's name counts in any case, and a command has
the colour of the group it stands in.

## Other keys for the game's commands
An entry named after a command of the game's gives that command a key. OCC still carries it out, and you need no
`OCC_Handle_Command` for it. This moves the map with W, A, S and D, beside the arrows:

```cpp
    Add_Key(commands, "COMMAND_SCROLL_UP", "", "", 'W', 0);
    Add_Key(commands, "COMMAND_SCROLL_LEFT", "", "", 'A', 0);
    Add_Key(commands, "COMMAND_SCROLL_DOWN", "", "", 'S', 0);
    Add_Key(commands, "COMMAND_SCROLL_RIGHT", "", "", 'D', 0);
```

- **The names** are those in EA's `INPUTTRANSLATORCONFIGURATIONS.XML`. It has to be one the Bindings page lists.
- **The key is always taken** from the command that had it, which goes without unless you give it another in the same
  list. The four above take the keys of the Structures tab (W), select all on screen (A), stop (S), and what D builds:
  power plants, engineers and demolition trucks.
- **The command keeps the keys it had.** An entry with key 0 takes those away, so put one before the entry with the new
  key to replace them. Two entries for one command give it two keys, and the page shows the first.
- **A key with something held is another key.** Shift+A still selects all on the map, Shift+S is still sell, and
  Ctrl+S and Ctrl+D do what they did. So with Shift already held, A and S don't move the map, while W and D do.

## Who gets a key
**A press with exactly a command's key and what is held with it** is that command's. The one exception is the held key
for queued moves, Q: a press of Ctrl+Q does your command and queues moves as well.

**A command on Shift and a letter** takes that press from the build key: Shift+C builds five of what C builds only while
nothing has Shift+C itself.

**A key belongs to one command.** Without `OCC_KEY_TAKE`, your command starts without its key if one of the game's has
it, or an earlier one of yours, and the log says which. That goes for the few of the game's that the page doesn't list
too. With it, the game's command goes without, for as long as your mod plays. Of two entries of yours that take one key
the first has it. **A key the player set for your mod wins over everything,** also over a later version of your list.

## The player's keys for your mod
A mod that brings a command or changes any key has a set of keys of its own. The Bindings page then names
your mod at the top: "My Mod hotkeys" over its own commands, or "Hotkeys: My Mod" if it has none outside the game's
groups.
- **A key the player gives a command** replaces all it had, so a new one for scrolling up takes the arrow too.
- **A change made there** stays in your mod. **Default** puts your mod's keys back.
- **A change made in the game without a mod** counts in every mod, except where the mod asks for that command or key.
- They are kept in `occ_settings.ini` while your mod is off, as `mod_keys.MyMod/…`.

**Your own copy of `INPUTTRANSLATORCONFIGURATIONS.XML`** still works, for EA's client too, but replaces every key at
once. If its keys differ from the game's, your mod has a set of its own too. Over a file of the same mod these calls
win. With another mod's file, the lower mod on the Mods page wins where both ask for one command or key.

## State
In OCC. Exact rules: [The calls OCC adds](../contract/occ-exports.md#occ_get_key_commands).

## How it was verified
Read from OCC's code at e3eba797, whose tests cover the list, the groups, who gets a key, the player's sets and the
presses. What a build key and a held Shift do beside a command was read at da54e0bdc. The code above has been built with
OCC's header. At the same commit a mod with key commands was played, started through Steam: its own stood at the top of
the Bindings page, one was given another key there, and OCC asked before it took a key that was in use. Three commands
reached the DLL, and the mod had W, A, S and D from the game's commands. With the mod off all of it was gone. In another
run a DLL's three commands, one of them in the Camera group, worked at a start, after a restart and after a quick load.
