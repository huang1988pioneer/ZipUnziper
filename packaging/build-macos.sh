#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
case "$(uname -m)" in
    arm64) rid=osx-arm64 ;;
    x86_64) rid=osx-x64 ;;
    *) exit 1 ;;
esac
desktop="$HOME/Desktop"
target="$desktop/ZipUnziper.app"
if [[ -e "$target" || -L "$target" ]]; then
    bundle_id() { plutil -extract CFBundleIdentifier raw -o - "$1"; }
    if [[ -L "$target" || ! -d "$target" ]] ||
       [[ "$(bundle_id "$target/Contents/Info.plist")" != "$(bundle_id packaging/Info.plist)" ]]; then
        echo "桌面已有其他同名項目，已保留原檔。" >&2
        exit 1
    fi
fi
stage=$(mktemp -d "$desktop/.ZipUnziper.XXXXXX")
trap 'rm -rf "$stage"' EXIT
app="$stage/ZipUnziper.app"
mkdir -p "$app/Contents/Resources"
dotnet publish ZipUnziper.csproj -c Release -r "$rid" --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:DebugType=None -o "$app/Contents/MacOS"
cp packaging/ZipUnziper.icns "$app/Contents/Resources/"
cp packaging/Info.plist "$app/Contents/"
codesign --force --sign - "$app"
codesign --verify --deep --strict "$app"
if [[ -d "$target" ]]; then
    mv "$target" "$stage/previous.app"
fi
if ! mv "$app" "$target"; then
    if [[ -d "$stage/previous.app" ]]; then
        trap - EXIT
        mv "$stage/previous.app" "$target"
    fi
    exit 1
fi
echo "已安裝至 $target"
