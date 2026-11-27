#!/bin/bash
# post_restore_backup – runs inside the application pod after RESTORE_BACKUP.
set -e

echo "[post_restore_backup] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: take the site out of maintenance and clear caches after restore
# cd "$APP_ROOT" && drush sset system.maintenance_mode 0 && drush cr

# Example: run WordPress search-replace after DB restore
# cd "$APP_ROOT" && wp search-replace "https://backup-hostname.example.com" "https://$HOSTNAME" --all-tables

# Example: rebuild configuration from files (Drupal)
# cd "$APP_ROOT" && drush config-import -y

echo "[post_restore_backup] done"
