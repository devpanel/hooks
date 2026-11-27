#!/bin/bash
# post_export_source – runs inside the application pod after EXPORT_SOURCECODE.
set -e

echo "[post_export_source] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: remove compiled assets from the export directory to reduce size
# rm -rf "$APP_ROOT/vendor" "$APP_ROOT/node_modules" || true

# Example: log export event
# echo "$(date) Source code exported for $APP_NAME ($BRANCH)" >> "$APP_ROOT/.logs/export.log"

echo "[post_export_source] done"
