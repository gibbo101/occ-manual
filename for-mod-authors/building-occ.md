---
title: Building OCC
description: Build OCC from its source on Linux - the tools, the Windows program players run, the tests, the optional film decoder, and putting the build in the game as a mod.
tags: [OCC, build, source, CMake, Ninja, mingw-w64, Wine, ctest, Librempeg, stage_mod.sh, GPL]
holds_for: OCC d40584d7
status: not followed from start to end by anyone who hasn't built OCC before
unproven: [every step on this page as a newcomer would do it, building on Windows]
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Building OCC

## When you need this
You want to change OCC, or to have a copy of your own. To play, [subscribe on the
Workshop](../getting-started/installing.md) instead: that is the usual way, and it updates itself.

OCC is a 32-bit Windows program. It is built on Linux with the mingw-w64 cross-compiler. Building on Windows hasn't been
tried.

**Nobody has followed this page from start to end yet.** Its steps come from OCC's build files.

## Get the source
**The source isn't open yet. It will be.** Until then, the source comes with OCC: its Workshop copy, once that is
public, holds what it was built from, in a zip named after its commit, such as `occ-d42c6b6a.zip`. It is in the `source`
folder of the mod: [where to find that](../playing/reporting-problems.md#the-logs). A copy that someone built has no
such folder.

Unpack the zip on Linux and run every command below from the folder in it. All the steps here can be done from it, and
[the example mods](what-occ-adds.md) are in it. What differs from a copy made with git:
- **Your build names no commit**, in its log or on the main menu, as that comes from git. Note the zip's name.
- **It holds one version.** For an earlier one you need that version's zip.
- **OCC's design notes are left out**, the `.md` files in `docs/`. The readme, some comments and some scripts name them.
  Nothing in the build reads them.

## 1. The tools
On Ubuntu or Debian:

```bash
sudo apt install git cmake ninja-build nasm g++ g++-mingw-w64-i686 python3 xvfb
```

For the Windows build's tests alone, Wine with its 32-bit part:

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
- The mingw compiler needs `std::thread`. Versions before 13 have it only in their `posix` variant: pick that one
  with `sudo update-alternatives --config i686-w64-mingw32-g++`, and again for `i686-w64-mingw32-gcc`.
- `nasm` is for the films alone. Xvfb is a screen for the tests that nobody sees.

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

## 3. The Windows build
This makes the program players run:

```bash
cmake -S . -B build/win32 -G Ninja -DCMAKE_TOOLCHAIN_FILE=cmake/i686-mingw-w64-toolchain.cmake -DCMAKE_CROSSCOMPILING_EMULATOR=wine
```

```bash
cmake --build build/win32
```

| Made | What it is |
|---|---|
| `build/win32/occ_client.exe` | OCC |
| `build/win32/occ_launch/RedAlertI.dll` | The DLL that EA's client loads and that starts it |

`CMAKE_CROSSCOMPILING_EMULATOR` only tells the tests to start with Wine; leave it out if you don't run them. The tests
open windows and write settings, so give them a screen and a Wine folder of their own:

```bash
WINEPREFIX="$HOME/occ-test-prefix" xvfb-run -a ctest --test-dir build/win32
```

To test the drawing on DXVK too, which is what players on Linux have, name a folder with its 32-bit `d3d11.dll`,
`dxgi.dll` and `d3d10core.dll` in the first step, with `-DOCC_DXVK_DIR=/path/to/them`. Without it CMake warns, and only
Wine's own Direct3D is tested.

The usual build is optimised and keeps its debugging names. `-DOCC_DEV_BUILD=ON` adds the
[test cheats](../for-agents/testing-occ.md#test-cheats) and [a watch on your DLL's
calls](../for-agents/testing-occ.md#calls-that-change-the-match); never give such a build to players.

## 4. The films (optional)
Without this step OCC works and shows no films. The decoder is Librempeg, a fork of FFmpeg. The script fetches one fixed
version and builds the parts OCC uses. It needs `git`, `nasm`, a network connection and about 150 MB, in a folder **with
no space in its path**:

```bash
third_party/librempeg/build.sh win32 "$HOME/occ-librempeg"
```

```bash
cmake -S . -B build/win32 -DOCC_LIBREMPEG_DIR="$HOME/occ-librempeg/install/win32"
```

```bash
cmake --build build/win32
```

For the native tests, do the same with `native` in place of `win32`.

## 5. Play your build
Either [start it by hand](running-occ.md), or make it a mod:

```bash
tools/stage_mod.sh build/win32 "$HOME/my-occ-mod"
```

1. The script makes that folder, so it must not exist yet.
2. **If you also have the Workshop's copy, give yours another name:** change `name` in the `ccmod.json` of the new
   folder. EA's client knows a mod by its name and version, and both are `OCC` with the same version.
3. Move the folder to `Documents\CnCRemastered\Mods\Red_Alert`. On Linux `Documents` is inside the game's Proton folder:
   [When something goes wrong](../playing/reporting-problems.md#the-logs) has the path.
4. In EA's client, untick the Workshop's copy and tick yours, as [any OCC](../getting-started/installing.md#install).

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
Windows' event log gives a crash's offset. Add the program's image base, `400000` in hex, and look the sum up in the
`occ_client.exe` of that same build, in your build folder. The copy in the mod's folder has no names in it:

```bash
i686-w64-mingw32-addr2line -f -C -e build/win32/occ_client.exe 0x4A1B2C
```

## How it was verified
Read from OCC's `CMakeLists.txt`, scripts and notes at d40584d7. OCC itself is built this way. The zip of d42c6b6a was
compared with that commit: all is there but the design notes. The steps weren't run from it.
