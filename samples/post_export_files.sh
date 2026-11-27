#!/bin/bash
# post_export_files – runs inside the application pod after EXPORT_FILE.
set -e

echo "[post_export_files] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: clean up temporary archives after export
# rm -f /tmp/*.zip /tmp/*.tgz || true

# Example: log export event
# echo "$(date) Files exported for $APP_NAME ($BRANCH)" >> "$APP_ROOT/.logs/export.log"

echo "[post_export_files] done"
