#!/bin/bash
# Apply the Android 14 security backports without importing Lineage-only services.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
top=$(cd "$here/../../.." && pwd)
apply_backport() {
    local project="$top/$1" patch="$here/$2.patch"
    if git -C "$project" apply --reverse --check "$patch" 2>/dev/null; then
        echo "$1 is already patched"
    else
        git -C "$project" apply --check "$patch"
        git -C "$project" apply "$patch"
        echo "Patched $1"
    fi
}

apply_backport packages/apps/TvSettings TvSettings
apply_backport packages/modules/adb adb
