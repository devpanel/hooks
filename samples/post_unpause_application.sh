#!/bin/bash
# post_unpause_application – runs inside the application pod after UNPAUSE_APPLICATION.
set -e

echo "[post_unpause_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: take the site out of maintenance mode after unpausing
# cd "$APP_ROOT" && drush sset system.maintenance_mode 0 && drush cr

# Example: warm up application cache
# curl -s -o /dev/null "http://localhost/" || true

echo "[post_unpause_application] done"
