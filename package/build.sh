#!/bin/bash
NAME=spotty VERSION=0.2.0 REVISION=1
SUMMARY="Spotty, which finds programs, games and files from Alt+Space"
DESCRIPTION="A palette, as Spotlight's is, over every window and workspace: \
Alt+Space anywhere, or its icon in Deskbar's tray, shows it; it finds \
programs, games and your files by name as you type, and Enter opens the \
one selected."
CATEGORIES="systemandutilities"
LICENSE="MIT" COPYRIGHT="2026 Sente"
HOMEPAGE="https://getsente.io"
. "$(dirname "$0")/../lib.sh"

# Run from sente-os/packages, which has lib.sh: this folder is its
# packages/spotty, and this repository its src/spotty.
ocaml_program bin/spotty.exe apps/Spotty Spotty.rdef Icon.rdef

# Its key: an input_server filter, linked against input_server itself, as
# Haiku's own filters are, which takes BInputServerFilter from it.
# input_server watches its add-on folders and loads a filter as it appears,
# so the key works once the package is installed, with no restart.
cxx_addon add-ons/input_server/filters/spotty \
	-I/boot/system/develop/headers/os/add-ons/input_server \
	SpottyFilter.cpp /boot/system/servers/input_server -lbe

# Its item in Deskbar's tray, an add-on Deskbar loads, which Spotty adds as
# it starts; and the job that starts it, in the background, at login.
cxx_addon "data/Spotty/Deskbar item" SpottyDeskbar.cpp -lbe
# A file that wears the icon of Games, for its settings.
touch "$STAGE$PREFIX/data/Spotty/Games"
addattr -f "$REPO/packages/spotty/games.hvif" -c VICN BEOS:ICON "$STAGE$PREFIX/data/Spotty/Games"

mkdir -p "$STAGE$PREFIX/data/user_launch"
cp "$REPO/packages/spotty/spotty.launch" "$STAGE$PREFIX/data/user_launch/spotty"

# In Deskbar's menu too, where a program is looked for: chosen there, it
# shows the palette as Alt+Space does.
deskbar_menu Spotty
create_package
