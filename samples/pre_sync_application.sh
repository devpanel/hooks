#!/bin/bash
# pre_sync_application – runs inside the application pod BEFORE SYNC_APPLICATION.
# If this script exits non-zero the sync is aborted.
set -e

echo "[pre_sync_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: put destination site in maintenance mode before syncing the database
# cd "$APP_ROOT" && drush sset system.maintenance_mode 1 && drush cr

# Example: backup destination database before overwriting
# cd "$APP_ROOT" && drush sql-dump --gzip > "$APP_ROOT/.devpanel/dumps/pre-sync-backup.sql.gz"

echo "[pre_sync_application] done"
