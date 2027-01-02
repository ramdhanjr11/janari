#!/bin/sh
# Builds an obfuscated Android release and checks its permissions.
# Usage: sh tool/build.sh <sit|production> [apk|appbundle]
set -eu
cd "$(dirname "$0")/.."
PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
export PATH

flavor="${1:-}"
format="${2:-apk}"
case "$flavor" in sit | production) ;; *)
  echo "Usage: sh tool/build.sh <sit|production> [apk|appbundle]" >&2
  exit 1
  ;;
esac

config="config/$flavor.json"
if [ ! -f "$config" ]; then
  echo "Missing $config. Run: cp config/$flavor.example.json $config" >&2
  exit 1
fi

# Git ignores symbols/. Keep them privately: crash reports need them.
version="$(sed -n 's/^version: *//p' pubspec.yaml)"
symbols="symbols/$flavor/$version"

flutter build "$format" --release --flavor "$flavor" \
  --dart-define-from-file="$config" \
  --obfuscate --split-debug-info="$symbols"

# Packages can add permissions, so check what was really built.
merged="$(find build/app/intermediates/merged_manifests -path "*${flavor}Release*" -name AndroidManifest.xml | head -n 1)"
[ -n "$merged" ] || { echo "No merged manifest found" >&2; exit 1; }
node tool/check_permissions.mjs "$merged"
echo "Symbols are in $symbols. Store them privately."
