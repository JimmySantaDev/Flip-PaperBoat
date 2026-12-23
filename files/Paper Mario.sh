#!/bin/bash
# JimmyOS launcher for PaperBoat (Paper Mario) on the Miyoo Flip.
# Based on the PortMaster Multiverse launcher (1.0.3, 2026-12-12). Changes:
# no LÖVE settings screen or extract app (the Flip settings ship in
# paperboat.cfg.json), Zlyme's N64 CPU class, and messages that say where the
# ROM goes and how to answer the first-start questions.

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# Zlyme starts ports in its light CPU class (648 MHz floor). This is a 3D
# game, so ask for the class Zlyme gives its N64 emulators (1104 MHz floor).
# NextUI goes back to its own class on exit. Other firmwares skip this.
command -v zlyme-governor >/dev/null 2>&1 && zlyme-governor emu n64 >/dev/null 2>&1

GAMEDIR="/$directory/ports/paperboat"
BINARY="Paperboat.${DEVICE_ARCH}"

export LD_LIBRARY_PATH="$GAMEDIR/libs.${DEVICE_ARCH}":$LD_LIBRARY_PATH
export SDL_GAMECONTROLLERCONFIG=$sdl_controllerconfig

cd "$GAMEDIR"
: > "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
$ESUDO chmod +x "$GAMEDIR/$BINARY"
mkdir -p "$GAMEDIR/mods"

# Start in the game with the menu closed.
sed -i 's/"Menu": *1/"Menu": 0/' paperboat.cfg.json

# Unpack the ROM converter's data once. PaperBoat reads it from the game folder.
if [ -f "$GAMEDIR/assets/extractor.zip" ]; then
  if unzip -oq "$GAMEDIR/assets/extractor.zip" -d "$GAMEDIR"; then
    rm -f "$GAMEDIR/assets/extractor.zip"
  else
    pm_message "Could not unpack the ROM converter. Unzip this port onto the card again."
    sleep 8
    pm_finish
    exit 1
  fi
fi

# PaperBoat converts a .z64 in baseroms/ to pm64.o2r itself on the first start.
if [ ! -f pm64.o2r ]; then
  found=0
  for rom in "$GAMEDIR/baseroms/"*.z64; do
    [ -f "$rom" ] && found=1
  done
  if [ $found -eq 0 ]; then
    pm_message "Paper Mario needs its USA ROM as a .z64 file. Copy it to Roms/Ports (PORTS)/paperboat/baseroms on the SD card."
    sleep 8
    pm_finish
    exit 0
  fi
  pm_message "Building the game data from your ROM. Answer Yes with the D-pad and A. When it asks to start the game, choose No, then start Paper Mario again: the Flip's memory is too small to do both in one go."
  sleep 6
fi

$GPTOKEYB "$BINARY" -c "paperboat.gptk" &
pm_platform_helper "$BINARY" >/dev/null
./$BINARY

rm -rf "$GAMEDIR/logs/"
pm_finish
