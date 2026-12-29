#!/bin/sh
# Every check a branch must pass before it is pushed. This project has no CI,
# so this script is the quality gate. Run it from anywhere: sh tool/check.sh
set -eu
cd "$(dirname "$0")/.."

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

if [ ! -f pubspec.yaml ]; then
  echo "No pubspec.yaml yet, Flutter checks skipped"
  exit 0
fi

need flutter "See https://docs.flutter.dev/get-started"
need bloc "Run: dart pub global activate bloc_tools"
echo "== Format"
dart format --output=none --set-exit-if-changed lib test
echo "== Analyze"
flutter analyze --fatal-infos
echo "== Bloc lint"
bloc lint lib test
echo "== Test"
flutter test --dart-define-from-file=config/sit.example.json
echo "All checks passed"
