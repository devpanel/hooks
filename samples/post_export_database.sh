#!/bin/bash
# post_export_database – runs inside the application pod after EXPORT_DATABASE.
set -e

echo "[post_export_database] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: clean up temporary dump files after export
# rm -f /tmp/*.sql /tmp/*.sql.gz || true

# Example: notify a webhook that backup is complete
# curl -s -X POST "https://hooks.example.com/db-exported" \
#   -d "app=$APP_NAME&branch=$BRANCH" || true

echo "[post_export_database] done"
