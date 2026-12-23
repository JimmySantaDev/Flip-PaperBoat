# PaperBoat for the Miyoo Flip

Paper Mario as a native port, set up for the Miyoo Flip running JimmyOS or Zlyme. The release zip copies straight onto the SD card. No game data is included: you add your own ROM.

## Install

1. Download `Flip-PaperBoat.zip` from the latest release.
2. Unzip it onto the root of the Flip's main SD card. It adds `Roms/Ports (PORTS)/Paper Mario.sh` and the `paperboat` folder.
3. Copy your ROM into `Roms/Ports (PORTS)/paperboat/baseroms/`. It must be the USA ROM as a .z64 file, SHA-1 `3837f44cda784b466c9a2d99df70d77c322b97a0`.
4. On the Flip, open Ports and start **Paper Mario**. The first start builds `pm64.o2r` from the ROM, which takes a few minutes. Answer Yes with the D-pad and A. When it asks to start the game, choose No, then start Paper Mario again: the Flip's 1 GB of memory is too small to do both in one go.

Unzipping a newer release over the card replaces the launcher, the game and `paperboat.cfg.json`. It leaves your ROM, saves and `pm64.o2r` alone.

## Flip settings

| Setting | Value | Why |
| --- | --- | --- |
| Frame rate | 30 | The game's own speed, and easy on the RK3566 |
| VSync | On | No tearing |
| Anti-aliasing | Off | Saves GPU time |
| Texture filter | Linear | Cheapest smooth filter |
| Menus at start | Closed | The game starts straight away |
| Menu navigation | Controller | The D-pad and A answer the first-start questions |

On Zlyme the launcher asks for the CPU class Zlyme gives its N64 emulators (1104 MHz minimum instead of the 648 MHz Ports default), so 3D scenes don't stutter while the CPU speeds up. The Flip returns to its normal class when you leave the game.

## Controls

| Flip | Game |
| --- | --- |
| A | A |
| B | B |
| L2 | Z |
| R2 | R |
| L1 | L |
| Right stick | C buttons |
| Left stick | Control stick |
| D-pad | D-pad |
| Start | Start |
| Select | Settings menu |
| L3 | Menu bar |
| R3 | Alternate assets on or off |
| Menu + Start | Quit to the Flip menu |

Every button can be changed from the in-game settings menu. Mods go in `paperboat/mods`.

## How this repo works

`port.lock` pins the PortMaster Multiverse build by URL and SHA-256. `files/` holds the Flip launcher and settings. `build.py` downloads the pin, checks it, drops the x86_64 builds and writes the SD card zip. `names.txt` sets the game's name on the Flip's Ports list and its box art. Publishing a release on GitHub, such as `v1`, builds the zip in GitHub Actions and attaches it to the release.

The port itself is by [HarbourMasters](https://github.com/HarbourMasters/PaperBoat), built from the Paper Mario decompilation and packaged for handhelds by the [PortMaster](https://portmaster.games) team. This repo only adds the Flip setup.
