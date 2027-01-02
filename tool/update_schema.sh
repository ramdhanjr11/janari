#!/bin/sh
# Records the database schema so that tests can check every migration.
# Run it after raising schemaVersion in AppDatabase.
set -eu
cd "$(dirname "$0")/.."
PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
export PATH
dart run build_runner build
dart run drift_dev schema dump lib/data/services/database/app_database.dart drift_schemas/
dart run drift_dev schema generate drift_schemas/ test/generated/
