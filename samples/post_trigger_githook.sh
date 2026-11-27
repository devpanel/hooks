#!/bin/bash
# post_trigger_githook – runs inside the application pod after TRIGGER_WEBHOOK (git pull + hooks).
set -e

echo "[post_trigger_githook] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: clear application caches after code update
# cd "$APP_ROOT" && drush cr

# Example: run asset build after code pull
# cd "$APP_ROOT" && npm run build 2>&1 | tee -a "$APP_ROOT/.logs/build.log"

# Example: notify a monitoring service that deploy completed
# curl -s -X POST "https://hooks.example.com/deploy-complete" \
#   -d "app=$APP_NAME&branch=$BRANCH&hostname=$HOSTNAME" || true

echo "[post_trigger_githook] done"
