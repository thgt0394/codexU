#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$ROOT_DIR/Resources/Info.plist")"
WORK_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/codexu-zh-tw.XXXXXX")"
WORK_DIR="$WORK_ROOT/repo"

cleanup() {
  rm -rf "$WORK_ROOT"
}
trap cleanup EXIT

mkdir -p "$WORK_DIR"
rsync -a \
  --exclude '/build/' \
  --exclude '/dist/' \
  "$ROOT_DIR/" "$WORK_DIR/"

cd "$WORK_DIR"

swift scripts/localize-zh-tw.swift \
  Sources/CodexUsageWidget \
  Resources/Palettes \
  Resources/Info.plist

./scripts/build-release-artifacts.sh "$VERSION"

mkdir -p "$ROOT_DIR/dist"
cp -f dist/codexU-"$VERSION"-mac-arm64.dmg* "$ROOT_DIR/dist/"
cp -f dist/codexU-"$VERSION"-mac-x86_64.dmg* "$ROOT_DIR/dist/"

printf '\nTaiwan Traditional Chinese macOS packages are ready:\n'
printf '  %s\n' "$ROOT_DIR/dist/codexU-$VERSION-mac-arm64.dmg"
printf '  %s\n' "$ROOT_DIR/dist/codexU-$VERSION-mac-x86_64.dmg"
