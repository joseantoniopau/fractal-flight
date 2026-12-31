#!/bin/bash
# Installs Fractal Flight on a Mac.
#   curl -fsSL https://raw.githubusercontent.com/joseantoniopau/fractal-flight/main/install.sh | bash
# or, from a copy of the repo:  ./install.sh
# Options:  --build     build it on this Mac even if a ready-made copy exists (needs Apple's command line tools)
#           --to DIR    put the app in DIR instead of Applications
#           --no-open   do not start it afterwards
#           --no-icon   do not put an icon on the desktop
#           --arch A    build for arm64 (Apple silicon) or x64 (Intel) instead of this Mac's own kind
set -euo pipefail
REPO=joseantoniopau/fractal-flight
BUILD=0; OPEN=1; ICON=1; DEST=/Applications; WANT=
while [ $# -gt 0 ]; do case "$1" in --build) BUILD=1;; --no-open) OPEN=0;; --no-icon) ICON=0;; --arch) WANT="$2"; shift;; --to) mkdir -p "$2"; DEST=$(cd "$2" && pwd); shift;; *) echo "Unknown option: $1"; exit 2;; esac; shift; done
say() { printf '%s\n' "$*"; }
die() { printf '%s\n' "$*" >&2; exit 1; }

[ "$(uname)" = Darwin ] || die "This installer is for macOS."
[ "$(sw_vers -productVersion | cut -d. -f1)" -ge 13 ] || die "Fractal Flight needs macOS 13 or later, and 14.2 or later to hear your music directly."
case "$(uname -m)" in arm64) ARCH=arm64;; *) if [ "$(sysctl -n sysctl.proc_translated 2>/dev/null || echo 0)" = 1 ]; then ARCH=arm64; else ARCH=x64; fi;; esac
[ -z "$WANT" ] || ARCH="$WANT"
[ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
APP="$TMP/out/Fractal Flight.app"; mkdir -p "$TMP/out"

ready_made() {
  say "Looking for a ready-made copy..."
  local base="https://github.com/$REPO/releases/latest/download" f="Fractal-Flight-mac-$ARCH.zip"
  curl -fsSL "$base/$f" -o "$TMP/app.zip" 2>/dev/null && curl -fsSL "$base/$f.sha256" -o "$TMP/app.sha" 2>/dev/null || return 1
  [ "$(cut -d' ' -f1 "$TMP/app.sha")" = "$(shasum -a 256 "$TMP/app.zip" | cut -d' ' -f1)" ] || die "The download was damaged. Try again."
  ditto -x -k "$TMP/app.zip" "$TMP/out"; [ -d "$APP" ]
}

build() {
  xcode-select -p >/dev/null 2>&1 || die "This needs Apple's command line tools. Run:  xcode-select --install   then run this again."
  local src; src=$(cd "$(dirname "${BASH_SOURCE[0]:-/nonexistent/x}")" 2>/dev/null && pwd || true)
  if [ ! -f "$src/desktop/main.js" ]; then
    say "Fetching the game..."
    mkdir "$TMP/src"; curl -fsSL "https://github.com/$REPO/archive/refs/heads/main.tar.gz" | tar -xz -C "$TMP/src" --strip-components 1; src="$TMP/src"
  fi
  local v version sum
  v=$(plutil -extract electronVersion raw -o - "$src/package.json"); version=$(plutil -extract version raw -o - "$src/package.json")
  sum=$(plutil -extract "$ARCH" raw -o - "$src/desktop/checksums.json")
  say "Fetching the app runtime (about 110 MB)..."
  curl -fL --progress-bar "https://github.com/electron/electron/releases/download/v$v/electron-v$v-darwin-$ARCH.zip" -o "$TMP/e.zip"
  [ "$(shasum -a 256 "$TMP/e.zip" | cut -d' ' -f1)" = "$sum" ] || die "The runtime download did not match its checksum. Try again."
  ditto -x -k "$TMP/e.zip" "$TMP/e"; mv "$TMP/e/Electron.app" "$APP"

  say "Building the sound listener..."
  local target=arm64; [ "$ARCH" = x64 ] && target=x86_64
  local R="$APP/Contents/Resources" P="$APP/Contents/Info.plist"
  xcrun swiftc -O -swift-version 5 -target "$target-apple-macos13.0" "$src/desktop/audio-tap.swift" -o "$R/audio-tap" || { rm -f "$R/audio-tap"; say "error: the sound listener did not build. The game will use the slower built-in route, which also asks for screen recording. Please report the lines above."; }

  rm -f "$R/default_app.asar"; mkdir -p "$R/app/desktop"
  cp "$src/index.html" "$src/package.json" "$R/app/"; cp -R "$src/art" "$R/app/art"; cp "$src/desktop/main.js" "$src/desktop/preload.js" "$src/desktop/check.js" "$R/app/desktop/"
  cp "$src/desktop/icon.icns" "$R/electron.icns"
  mv "$APP/Contents/MacOS/Electron" "$APP/Contents/MacOS/Fractal Flight"
  put() { plutil -replace "$1" -string "$2" "$P"; }
  put CFBundleExecutable "Fractal Flight"; put CFBundleName "Fractal Flight"; put CFBundleDisplayName "Fractal Flight"
  put CFBundleIdentifier com.joseantoniopau.fractalflight; put CFBundleShortVersionString "$version"; put CFBundleVersion "$version"
  put LSApplicationCategoryType public.app-category.games
  put NSAudioCaptureUsageDescription "Fractal Flight grows its worlds from the music your Mac is playing. The sound is never recorded or sent anywhere."
  put NSMicrophoneUsageDescription "Only used if you choose Microphone or line in as the music source."
  plutil -remove ElectronAsarIntegrity "$P" 2>/dev/null || true
  codesign --force --deep --sign - "$APP" 2>/dev/null; codesign --verify --deep "$APP"
}

if [ "$BUILD" = 1 ] || ! ready_made; then build; fi
osascript -e 'tell application id "com.joseantoniopau.fractalflight" to quit' >/dev/null 2>&1 || true
rm -rf "$DEST/Fractal Flight.app"; ditto "$APP" "$DEST/Fractal Flight.app"
touch "$DEST/Fractal Flight.app"   # so the Finder picks up a new icon
say "Installed version $(plutil -extract CFBundleShortVersionString raw -o - "$DEST/Fractal Flight.app/Contents/Info.plist") in $DEST."
# an icon on the desktop. Only a link of our own is ever replaced
LINK="$HOME/Desktop/Fractal Flight"
if [ "$ICON" = 1 ]; then
  if [ -e "$LINK" ] && [ ! -L "$LINK" ]; then say "There is already something called Fractal Flight on your desktop, so it was left alone."
  elif ln -sfn "$DEST/Fractal Flight.app" "$LINK" 2>/dev/null; then say "There is an icon on your desktop. Double-click it to fly."
  else say "Your Mac did not let this window add a desktop icon. Drag Fractal Flight from $DEST to your Dock instead."; fi
fi
if [ "$OPEN" = 1 ]; then open "$DEST/Fractal Flight.app"; say "The first time, your Mac asks to let it hear system audio. Choose Allow, then play something."; fi
