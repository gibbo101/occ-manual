---
title: Building OCC
description: Build OCC from its source on Linux - the tools, the native build and its tests, the two Windows builds players run, the optional film decoder, and putting the builds in the game as a mod.
tags: [OCC, build, source, 64-bit, 32-bit, one commit, occ_game.exe, CMake, Ninja, mingw-w64, Wine, ctest, Librempeg, stage_mod.sh, GPL]
holds_for: OCC 922f2634
status: not followed from start to end by anyone who hasn't built OCC before
unproven: [every step on this page as a newcomer would do it, building on Windows]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Building OCC

## When you need this
You want to change OCC, or to have a copy of your own. To play, [subscribe on the
Workshop](../getting-started/installing.md) instead: that is the usual way, and it updates itself.

OCC is Windows programs, built on Linux with the mingw-w64 cross-compiler. Building on Windows hasn't been tried. There
are three builds:

| Build | What it is for |
|---|---|
| Native | Quick tests on Linux. Nothing playable |
| 32-bit Windows | `RedAlertI.dll`, which EA's client loads, and `occ_game.exe`, [the helper that runs the game DLL](../contract/how-occ-calls-your-dll.md#where-your-dll-runs) |
| 64-bit Windows | `occ_client.exe`, OCC itself |

**Players need files of both Windows builds, made from the same commit.** Each file names its commit, and OCC doesn't
start with files that name different ones. After every change build both.

**Nobody has followed this page from start to end yet.** Its steps come from OCC's build files.

## Get the source
**The source isn't open yet. It will be.** Until then, the source comes with OCC: its Workshop copy, once that is
public, holds what it was built from, in a zip named after its commit, such as `occ-d42c6b6a.zip`. It is in the `source`
folder of the mod: [where to find that](../playing/reporting-problems.md#the-logs). A copy that someone built has no
such folder.

Unpack the zip on Linux and run every command below from the folder in it. All the steps here can be done from it, and
[the example mods](what-occ-adds.md) are in it. What differs from a copy made with git:
- **It has no commit of its own,** and [the mod](#5-play-your-build) can't be made without one. So make one before you
  build, in the folder from the zip. Your build then goes by that commit, not by the zip's: note the zip's name.

  ```bash
  git init && git add -A && git commit -m "OCC's source, from its zip"
  ```

- **It holds one version.** For an earlier one you need that version's zip.
- **OCC's design notes are left out**, the `.md` files in `docs/`. The readme, some comments and some scripts name them.
  Nothing in the build reads them.

## 1. The tools
On Ubuntu or Debian:

```bash
sudo apt install git cmake ninja-build nasm make g++ g++-mingw-w64-i686 g++-mingw-w64-x86-64 python3 xvfb
```

For the Windows builds' tests alone, Wine with its 32-bit part:

```bash
sudo dpkg --add-architecture i386
```

```bash
sudo apt update
```

```bash
sudo apt install wine wine32:i386
```

- CMake 3.20 or later, and compilers that know C++17.
- The mingw compilers need `std::thread`. Versions before 13 have it only in their `posix` variant: pick that one
  with `sudo update-alternatives --config i686-w64-mingw32-g++`, and again for `i686-w64-mingw32-gcc`,
  `x86_64-w64-mingw32-g++` and `x86_64-w64-mingw32-gcc`.
- `nasm` and `make` are for the films alone. Xvfb is a screen for the tests that nobody sees.

Everything else is in the source: EA's interface headers and zlib.

## 2. The native build and its tests
Most of OCC is plain C++ that also builds on Linux. Nothing playable comes of it, but its tests are quick and need no
game:

```bash
cmake -S . -B build/native -G Ninja
```

```bash
cmake --build build/native
```

```bash
ctest --test-dir build/native
```

Some tests also read the game, if you name your install at the first step with
`-DOCC_TEST_INSTALL_DIR=/path/to/CnCRemastered`. Without it they are skipped or pass over that part.

## 3. The two Windows builds
The 32-bit one:

```bash
cmake -S . -B build/win32 -G Ninja -DCMAKE_TOOLCHAIN_FILE=cmake/i686-mingw-w64-toolchain.cmake -DCMAKE_CROSSCOMPILING_EMULATOR=wine
```

```bash
cmake --build build/win32
```

The 64-bit one:

```bash
cmake -S . -B build/win64 -G Ninja -DCMAKE_TOOLCHAIN_FILE=cmake/x86_64-mingw-w64-toolchain.cmake -DCMAKE_CROSSCOMPILING_EMULATOR=wine
```

```bash
cmake --build build/win64
```

| Players need | What it is |
|---|---|
| `build/win64/occ_client.exe` | OCC |
| `build/win32/occ_game.exe` | The helper that runs the game DLL |
| `build/win32/occ_launch/RedAlertI.dll` | The DLL that EA's client loads and that starts OCC |

**Each build also makes the other's program.** The `occ_game.exe` in `build/win64` is a 64-bit one, which can't
load a game DLL. The `occ_client.exe` in `build/win32` is a 32-bit OCC. It needs no helper, as it loads the game
DLL itself, and that helps [with a debugger](integrating-a-mod.md#if-your-dll-crashes). Players don't get either.

`CMAKE_CROSSCOMPILING_EMULATOR` only tells the tests to start with Wine; leave it out if you don't run them. The tests
open windows and write settings, so give them a screen and a Wine folder of their own. It has to be a 64-bit one, as
Wine makes it by itself:

```bash
WINEPREFIX="$HOME/occ-test-prefix" xvfb-run -a ctest --test-dir build/win32
```

```bash
WINEPREFIX="$HOME/occ-test-prefix" xvfb-run -a ctest --test-dir build/win64
```

To test the drawing on DXVK too, which is what players on Linux have, name a folder with its `d3d11.dll`, `dxgi.dll` and
`d3d10core.dll` in the first step, with `-DOCC_DXVK_DIR=/path/to/them`: the 32-bit files for the 32-bit build, the
64-bit ones for the other. Without it CMake warns, and only Wine's own Direct3D is tested.

The usual build is optimised and keeps its debugging names. `-DOCC_DEV_BUILD=ON`, for the 64-bit build, adds the
[test cheats](../for-agents/testing-occ.md#test-cheats) and [a watch on your DLL's
calls](../for-agents/testing-occ.md#calls-that-change-the-match); never give such a build to players.

## 4. The films (optional)
Without this step OCC works and shows no films. Only the 64-bit build needs it. The decoder is Librempeg, a fork of
FFmpeg. The script fetches one fixed version and builds the parts OCC uses. It needs `git`, `nasm`, a network connection
and about 150 MB, in a folder **with no space in its path**:

```bash
third_party/librempeg/build.sh win64 "$HOME/occ-librempeg"
```

```bash
cmake -S . -B build/win64 -DOCC_LIBREMPEG_DIR="$HOME/occ-librempeg/install/win64"
```

```bash
cmake --build build/win64
```

For the native tests, do the same with `native` in place of `win64`.

## 5. Play your build
Commit what you changed and build both once more. Then the script puts the mod together from the two:

```bash
tools/stage_mod.sh build/win32 "$HOME/my-occ-mod" build/win64
```

1. The script makes that folder, so it must not exist yet. **It stops if the three files aren't from one commit,** or if
   one was built with changes that weren't committed, and says which.
2. **If you also have the Workshop's copy, give yours another name:** change `name` in the `ccmod.json` of the new
   folder. EA's client knows a mod by its name and version, and both are `OCC` with the same version.
3. Move the folder to `Documents\CnCRemastered\Mods\Red_Alert`. On Linux `Documents` is inside the game's Proton folder:
   [When something goes wrong](../playing/reporting-problems.md#the-logs) has the path.
4. In EA's client, untick the Workshop's copy and tick yours, as [any OCC](../getting-started/installing.md#install).

**To replace the files in that folder later,** replace `RedAlertI.dll`, `occ_client.exe` and `occ_game.exe` together.
With one of another build EA's client opens in place of OCC, and `occ_handoff.log` names the two.

**To [start it by hand](running-occ.md),** use the `occ_client.exe` in the new folder's `Data`. To try a change you
haven't committed, copy `build/win64/occ_client.exe` and `build/win32/occ_game.exe` into one folder and start it there.
Both have to name the same build, or no match starts.

### Beside the Workshop's copy
**Tick only one of the two.** They share their settings, saves and progress, which are in `Documents\CnCRemastered`. The
build under Exit Game on the main menu, and in the first line of `occ_client.log`, tells which one is running. How EA's
client treats two copies with one name hasn't been tried.

To have an earlier version, build it from that version's zip, or from its commit once the source is open. The commit is
the build shown in the same two places.

## If you give a build to others
OCC is under the GPL v3 with EA's additional terms.
- Offer the source of that exact build with it.
- Keep `LICENSE.txt`, `NOTICES.txt` and `licences/`, which `stage_mod.sh` puts in.
- With the films, also offer Librempeg's source at the version in `third_party/librempeg/README`, and that build script.
- Never put any of the game's art, sound, music or films in it.

## Finding a crash
For a crash in the game's or a mod's DLL OCC's log has the place: [If your DLL
crashes](integrating-a-mod.md#if-your-dll-crashes).

For one of OCC itself, Windows' event log gives the offset. Add the program's image base, `140000000` in hex, and look
the sum up in the `occ_client.exe` of that same build, in your build folder. The copy in the mod's folder has no names
in it:

```bash
x86_64-w64-mingw32-addr2line -f -C -e build/win64/occ_client.exe 0x1404A1B2C
```

## How it was verified
Read from OCC's `CMakeLists.txt`, scripts and notes at 922f2634. OCC itself is built this way. The zip of d42c6b6a was
compared with that commit: all is there but the design notes. The steps weren't run from it. What a build calls itself
was tried with OCC's own script, in a folder without git, with a commit made there, and with a change after it.
