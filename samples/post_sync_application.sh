#!/bin/bash
# post_sync_application – runs inside the application pod after SYNC_APPLICATION.
set -e

echo "[post_sync_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: take destination site out of maintenance and clear caches
# cd "$APP_ROOT" && drush sset system.maintenance_mode 0 && drush cr

# Example: run WordPress search-replace after DB sync
# cd "$APP_ROOT" && wp search-replace "https://old-hostname.example.com" "https://$HOSTNAME" --all-tables

echo "[post_sync_application] done"
