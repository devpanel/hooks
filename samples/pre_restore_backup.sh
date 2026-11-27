#!/bin/bash
# pre_restore_backup – runs inside the application pod BEFORE RESTORE_BACKUP.
# If this script exits non-zero the restore is aborted.
set -e

echo "[pre_restore_backup] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: put the site in maintenance mode before restoring
# cd "$APP_ROOT" && drush sset system.maintenance_mode 1 && drush cr

# Example: take a quick snapshot of current state before overwriting
# cd "$APP_ROOT" && drush sql-dump --gzip > "$APP_ROOT/.devpanel/dumps/pre-restore-snapshot.sql.gz"

echo "[pre_restore_backup] done"
