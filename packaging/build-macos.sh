#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
case "$(uname -m)" in
    arm64) rid=osx-arm64 ;;
    x86_64) rid=osx-x64 ;;
    *) exit 1 ;;
esac
mkdir -p artifacts
stage=$(mktemp -d artifacts/build.XXXXXX)
trap 'rm -rf "$stage"' EXIT
app="$stage/ZipUnziper.app"
mkdir -p "$app/Contents/Resources"
dotnet publish ZipUnziper.csproj -c Release -r "$rid" --self-contained true -p:PublishSingleFile=true -p:DebugType=None -o "$app/Contents/MacOS"
cp packaging/ZipUnziper.icns "$app/Contents/Resources/"
cp packaging/Info.plist "$app/Contents/"
codesign --force --sign - "$app"
codesign --verify --deep --strict "$app"
rm -rf artifacts/ZipUnziper.app
mv "$app" artifacts/
