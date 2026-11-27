#!/bin/bash
# pre_destroy_application – runs inside the application pod BEFORE UNDEPLOY_APPLICATION.
# Use this to export data or take a final snapshot before the app is deleted.
# Note: hookIgnoreErrors=true so a failure here does NOT block deletion.
set -e

echo "[pre_destroy_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: export a final database dump before deletion
# cd "$APP_ROOT" && drush sql-dump --gzip > "$APP_ROOT/.devpanel/dumps/final-backup.sql.gz"

# Example: notify an external service
# curl -s -X POST "https://hooks.example.com/app-destroyed" \
#   -d "app=$APP_NAME&namespace=$NAMESPACE" || true

echo "[pre_destroy_application] done"
