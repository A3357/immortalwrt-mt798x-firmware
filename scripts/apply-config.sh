#!/usr/bin/env bash
#
# Load the target's .config, then run the customize hooks: common/customize.sh
# first (shared by every target), then the target's own customize.sh if it has
# one. Both run with openwrt/ as their working directory, so they can use
# relative paths against the source tree directly.
#
set -euo pipefail

: "${TARGET_DIR:?TARGET_DIR is not set}"
: "${GITHUB_WORKSPACE:?GITHUB_WORKSPACE is not set}"

TARGET_PATH="$GITHUB_WORKSPACE/$TARGET_DIR"
export TARGET_PATH
cd "$GITHUB_WORKSPACE/openwrt"

if [ -f "$TARGET_PATH/config" ]; then
  cp "$TARGET_PATH/config" .config
else
  echo "ERROR: $TARGET_DIR/config does not exist" >&2
  exit 1
fi
