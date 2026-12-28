---
title: "A list of your mod's add-ons"
description: "Show your mod's own add-ons on OCC's Mods page - packs that are mods of their own, each loaded with what it needs, and ones your game DLL makes on the player's PC - with a menu button and a notice while one is off."
tags: [OCC, mod authors, add-ons, Pages_Mod.xml, AddOns, AddOn, MenuButton, Notice, Workshop, MadeBy, CNC_Get_Add_On, CNC_Handle_Add_On_Request, my-mod]
holds_for: OCC d42c6b6a
status: working
unproven: ["a published mod using it", "a finished DLL that makes an add-on: seen with a test one", "the Get button"]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# A list of your mod's add-ons

## When you need this
Your mod has extra parts, such as an art pack or a map pack, and you want players to find them and switch them on. Or
your DLL makes something on the player's PC, such as music brought in from another game they own.

You list the add-ons in a file. OCC shows them on its Mods page and does the rest, where in EA's client a mod needs [a
screen of its own](https://gibbo101.github.io/remastered-modding-field-manual/front-end/new-screens-and-buttons) for it.

![The Mods page with two add-ons of an example mod](img/add-ons-page.jpg)

*Two add-ons: a mod that is off, and music that a game DLL is bringing in.*

## Start from the example
[OCC's source](building-occ.md#get-the-source) has a mod and its add-on: `docs/examples/my-mod` and
`docs/examples/My-Fog-Art`. Copy both folders to `Documents\CnCRemastered\Mods\Red_Alert`, load only the first, and
restart. Its main menu then gives notice of the add-on. The fog itself is only for show, as neither mod has a DLL.

## List them
In your mod's `Data/XML/Pages_Mod.xml`, beside any [settings page](settings-page.md):

```xml
<?xml version="1.0"?>
<ModPages>
    <MenuButton Widget="My_AddOns_Button" Opens="AddOns"/>
    <MenuButton Widget="My_Notice_Button" Opens="AddOns"/>

    <AddOns Name="AddOns" Title="MY MOD'S ADD-ONS" Notice="My_Notice_Frame; My_Notice_Text; My_Notice_Button"
            File="my_mod.ini" Section="AddOns">
        <AddOn Name="HD" Mod="My-HD-Art; My-HD-Art-Old" Workshop="1234567890" Logo="MY_LOGO_HD"
               Text="HD ART" About="Every unit redrawn"/>
        <AddOn Name="Maps" Mod="My-Snow-Maps" Workshop="1234567891" Needs="HD"
               Text="SNOW MAPS" About="Twelve maps in the snow"/>
    </AddOns>
</ModPages>
```

- **`Mod`** is the add-on's folder name, with older or other names after a `;`.
- **`Workshop`** is its item's number. A player who doesn't have the add-on then gets a **Get** button, which opens its
  Workshop page. Without a number, an add-on that isn't installed isn't listed.
- **`Needs`** names other add-ons in the list. They are switched on with it, and it goes off with them.
- **`Logo`** is a texture's name without its ending.

Every attribute is on [Pages_Mod.xml](../contract/pages-xml.md#add-ons).

**An add-on is a mod like any other.** Its [`load_order`](how-mods-load.md#the-order) decides whether its files win over
yours: give it a lower number than your mod's if they should. Give it no `RedAlert.dll`, as only one mod's plays.

## The button and the notice
Both are widgets in your mod's own main menu scene, which the example has: `RA_MAIN_MENU.BUI`, [made
from](scene-files.md) `my_menu.json`.

![A main menu with a notice beside its buttons](img/add-ons-notice.jpg)

- **The button** opens the Mods page with only your add-ons on it. A `MenuButton` names it, and `Opens` is the `Name` of
  your `AddOns`.
- **The notice** is every widget in `Notice`. It shows while the player has or can get an add-on that is off. For one
  your DLL makes, it shows from when it can be made until it is on. Make its widgets hidden in the scene.
- **A player can stop the notice** with the page's **Stop Reminders** button. OCC keeps that in your `File`, as `HD=0`
  under `[AddOns]`. Without a `File` there is no such button.
- **From a settings page:** give its scene a button named `Settings_AddOns`. It shows beside the reason why a setting
  can't be used, when that setting is in a `OneByOne` category and its `NeedsMod` is one of your add-ons.

What a player can do on the page is on [Mods and their order](../playing/mods.md#a-mods-own-add-ons).

## An add-on your DLL makes
Give it `MadeBy` in place of `Mod`:

```xml
<AddOn Name="Music" MadeBy="GameDLL" Logo="MY_LOGO_MUSIC" Text="OLD MUSIC" About="Music from a game you own"/>
```

Your DLL then says how the add-on stands, and is asked to switch it on or off:

```cpp
#include <windows.h>
#include <atomic>
#include <cstdint>
#include <cstdio>
#include <cstring>

enum { ADD_ON_MISSING, ADD_ON_OFF, ADD_ON_WORKING, ADD_ON_ON };
enum { TURN_ON, TURN_OFF, FIND, CANCEL, LOOK_AGAIN };

struct AddOnReport {
    int32_t state;
    char    status[256];
    char    find[64];
};

// Yours to write
bool Copy_The_Tracks(const std::atomic<bool>& stop); // true once all are there; looks at stop often
int  Tracks_Done();                                  // asked from another thread, so keep the count atomic
void Take_The_Tracks_Out();
int  Music_State_On_Disk();                          // missing, off or on

static std::atomic<int>  music_state(-1); // -1 until it is first asked for
static std::atomic<bool> stop_music(false);

static DWORD WINAPI Bring_In_Music(void* self)
{
    music_state = Copy_The_Tracks(stop_music) ? ADD_ON_ON : Music_State_On_Disk();
    FreeLibraryAndExitThread((HMODULE)self, 0);
}

static int Start_Music()
{
    HMODULE self = NULL;
    if (!GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS, (LPCSTR)&Bring_In_Music, &self)) return 0;
    stop_music = false;
    music_state = ADD_ON_WORKING;
    HANDLE thread = CreateThread(NULL, 0, Bring_In_Music, self, 0, NULL);
    if (thread == NULL) {
        music_state = ADD_ON_OFF;
        FreeLibrary(self);
        return 0;
    }
    CloseHandle(thread);
    return 1;
}

extern "C" __declspec(dllexport) int __cdecl CNC_Get_Add_On(const char* name, AddOnReport* report)
{
    if (strcmp(name, "Music") != 0) return 0;
    if (music_state == -1) music_state = Music_State_On_Disk();
    report->state = music_state;
    if (report->state == ADD_ON_MISSING) strcpy(report->status, "The other game wasn't found");
    if (report->state == ADD_ON_WORKING) {
        snprintf(report->status, sizeof(report->status), "%d tracks so far", Tracks_Done());
    }
    return 1;
}

extern "C" __declspec(dllexport) int __cdecl CNC_Handle_Add_On_Request(const char* name, int32_t request)
{
    if (strcmp(name, "Music") != 0) return 0;
    switch (request) {
    case TURN_ON:    return music_state == ADD_ON_WORKING ? 1 : Start_Music();
    case TURN_OFF:
        Take_The_Tracks_Out();
        music_state = Music_State_On_Disk();
        return 1;
    case CANCEL:     stop_music = true; return 1;
    case LOOK_AGAIN: music_state = Music_State_On_Disk(); return 1;
    default:         return 0;
    }
}
```

- **Work can stop halfway**, and the next copy of your DLL knows only what is on the disk. So `Music_State_On_Disk` must
  tell a half-made set from a whole one: write a small marker file last, and delete it first.
- **Both calls must return at once**, as they come from the thread that draws the menu. Put longer work on a thread of
  your own, as above, and say `ADD_ON_WORKING` from the moment it is asked for.
- **They come in a copy of your DLL that never plays**, at the main menu. It has been given each mod's `CCDATA` folder
  with `CNC_Add_Mod_Path`, and nothing else: no `CNC_Init`. So work out how things stand from the files.
- **Your thread must hold a reference to the DLL** and let it go as it ends, as the two calls above do. OCC unloads the
  copy before a match, and a thread left in it would crash the program.
- **A match stops the work.** OCC sends `CANCEL` first and waits up to 11 seconds. Back at the menu it asks again for a
  turn on or off that was stopped. When OCC closes it waits 2 seconds, and doesn't ask again at the next start.
- **What you make goes in your mod's own folder**, such as `Data/AUDIO/MUSIC`. Your DLL lies in that `Data`, so find it
  with `GetModuleFileName`. OCC reads it as it starts, so it counts from the next start, and OCC offers a restart once
  the work is done.
- **A button to find what is missing:** put its words in `find` while the state is `ADD_ON_MISSING`. A click sends
  `FIND`, for example to let the player pick a folder.

The exact form is on [The calls OCC adds](../contract/occ-exports.md#cnc_get_add_on).

## When something doesn't show
- `mod pages:` lines in `occ_client.log` say what the file got wrong.
- `mod pages: the main menu has no …` names a widget of your `Notice` that isn't in your scene.
- `mods: asked the game DLL to switch on its add-on …` is a request to your DLL.
- `the game DLL's work on an add-on didn't stop in time for the match` means that your thread went on too long.
- **Your DLL's add-on isn't listed** if your DLL doesn't know its name, or if another mod's DLL plays. The list leaves
  it out during a match too.

## In EA's client
It passes over all this. Your add-ons are plain mods there, for the player to tick by hand.

## How it was verified
Read from OCC's code at d42c6b6a, whose tests cover the list, needs, the notice and the DLL's calls. OCC's test notes
have the page and the notice used with the example mod, and an add-on made, cancelled and taken up after a match by a
small DLL made for the test. The format may still change. The C++ above has been built into [Vanilla
Conquer](https://github.com/TheAssemblyArmada/Vanilla-Conquer)'s 32-bit Red Alert DLL, with stand-ins for the functions
that are yours to write, and used from the main menu in OCC at 01af5ad1: switched on, its count shown as it worked,
finished, switched off, and cancelled on a second go.
