#!/bin/bash
# pre_update_application – runs inside the application pod BEFORE UPGRADE_APPLICATION.
# If this script exits non-zero the upgrade is aborted.
set -e

echo "[pre_update_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: put the site into maintenance mode before upgrading
# cd "$APP_ROOT" && drush sset system.maintenance_mode 1 && drush cr

# Example: create a flag file to prevent traffic during upgrade
# touch "$APP_ROOT/.devpanel/maintenance.lock"

echo "[pre_update_application] done"
