#!/bin/sh
# Every check a branch must pass before it is pushed. This project has no CI,
# so this script is the quality gate. Run it from anywhere: sh tool/check.sh
set -eu
cd "$(dirname "$0")/.."

# Prefer the Flutter version pinned in .fvmrc, which `fvm use` links here.
PATH="$PWD/.fvm/flutter_sdk/bin:$PATH:$HOME/.pub-cache/bin"
export PATH

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing: $1. $2" >&2
    exit 1
  }
}

need node "Install Node.js from https://nodejs.org"
echo "== Documentation"
node tool/check_docs.mjs
echo "== File length"
node tool/check_file_length.mjs

echo "== Android permissions"
node tool/check_permissions.mjs

if [ ! -f pubspec.yaml ]; then
  echo "No pubspec.yaml yet, Flutter checks skipped"
  exit 0
fi

need flutter "Install FVM from https://fvm.app, then run: fvm use"
need bloc "Run: fvm dart pub global activate bloc_tools"
echo "== Format"
dart format --output=none --set-exit-if-changed lib test testing
echo "== Analyze"
flutter analyze --fatal-infos
echo "== Bloc lint"
bloc lint lib test testing
echo "== Test"
flutter test --dart-define-from-file=config/sit.example.json
echo "All checks passed"
