#!/bin/bash
# Checks the WorkspaceMenu downloads that the cask gives to Macs with Apple silicon and with Intel, without opening
# or installing them. Version 2 is universal. Version 3 is for Apple silicon and macOS 15.4 only.
# With "--app <path> <version>" it checks one app instead.
set -euo pipefail

cask=cliecy/tap/workspacemenu
signer='certificate leaf = H"023CC7CEA7444E627E10493B3E5AF8B57D8EBCCE"'

fail() { echo "Error: $1" >&2; exit 1; }

check_app() {
  local app="$1" version="$2" plist="$1/Contents/Info.plist" archs expected_archs system expected_system
  codesign --verify --deep --strict --all-architectures -R="$signer" "$app" || fail "$app has another signature"
  [ "$(plutil -extract CFBundleIdentifier raw "$plist")" = local.cliecy.WorkspaceMenu ] || fail "another bundle id"
  [ "$(plutil -extract CFBundleShortVersionString raw "$plist")" = "$version" ] || fail "the app is not $version"
  case "$version" in
    2.*) expected_archs="arm64 x86_64"; expected_system=14.0 ;;
    3.*) expected_archs="arm64"; expected_system=15.4 ;;
    *) fail "no rule for version $version" ;;
  esac
  archs="$(lipo -archs "$app/Contents/MacOS/WorkspaceMenu" | tr ' ' '\n' | sort | paste -sd ' ' -)"
  system="$(plutil -extract LSMinimumSystemVersion raw "$plist")"
  [ "$archs" = "$expected_archs" ] || fail "$version is built for $archs, not $expected_archs"
  [ "$system" = "$expected_system" ] || fail "$version needs macOS $system, not $expected_system"
  echo "WorkspaceMenu $version: $archs, macOS $system"
}

if [ "${1:-}" = --app ]; then
  check_app "$2" "$3"
  exit
fi

for arch in arm intel; do
  brew fetch --cask --arch="$arch" "$cask"
  zip="$(brew --cache --cask --arch="$arch" "$cask")"
  dir="$(mktemp -d)"
  ditto -x -k "$zip" "$dir"
  # The cached file ends in the name of the download, which names the version.
  version="$(basename "$zip" | sed -nE 's/^.*WorkspaceMenu-([0-9]+\.[0-9]+\.[0-9]+)-macOS.*\.zip$/\1/p')"
  [ -n "$version" ] || fail "cannot read the version of $(basename "$zip")"
  [ "$arch" = arm ] || [ "${version%%.*}" = 2 ] || fail "Macs with Intel get $version, which cannot run there"
  echo "$arch:"
  check_app "$dir/WorkspaceMenu.app" "$version"
  rm -rf "$dir"
done
