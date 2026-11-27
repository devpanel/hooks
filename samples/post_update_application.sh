#!/bin/bash
# post_update_application – runs inside the application pod after UPGRADE_APPLICATION.
set -e

echo "[post_update_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: rebuild CSS/JS assets after container image update
# cd "$APP_ROOT" && npm run build

# Example: run database migrations after upgrade
# cd "$APP_ROOT" && php artisan migrate --force

echo "[post_update_application] done"
