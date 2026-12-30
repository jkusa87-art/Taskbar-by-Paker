#!/bin/bash
# Buduje program i instalator Windows. Wymaga: g++-mingw-w64-x86-64-posix, nsis.
set -euo pipefail; cd "$(dirname "$0")"; V=$(cat VERSION); rm -rf dist; mkdir -p dist/program
grep -q "#define VER L\"$V\"" src/base.h && grep -q "\"FileVersion\",\"$V\"" src/app.rc || { echo "Niezgodna wersja"; exit 1; }
python3 tools/teksty.py > src/i18n.inc
x86_64-w64-mingw32-windres -I src src/app.rc -O coff -o dist/app.res
x86_64-w64-mingw32-g++-posix -std=c++17 -O2 -Wall -Wextra -Wno-missing-field-initializers -Wno-misleading-indentation -municode -mwindows -static src/main.cpp dist/app.res -o dist/program/PasekZadan.exe -lgdiplus -lgdi32 -lole32 -loleaut32 -luuid -lwinhttp -lshlwapi -ldwmapi -lpropsys -lversion -lsetupapi -liphlpapi -lws2_32 -lwbemuuid -lwinmm
rm dist/app.res; [ "${1:-}" = program ] && exit 0
cp NOTICE.md dist/program/; (cd installer && makensis -V2 -DVERSION="$V" -DSRCDIR=../dist/program taskbar.nsi)
(cd dist && sha256sum Taskbar-Windows.exe > SHA256SUMS.txt && cat SHA256SUMS.txt)
