#!/bin/bash
# pre_trigger_githook – runs inside the application pod BEFORE TRIGGER_WEBHOOK (git pull + hooks).
# If this script exits non-zero the git hook trigger is aborted.
set -e

echo "[pre_trigger_githook] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: stash any local changes before git pull
# cd "$APP_ROOT" && git stash || true

# Example: notify a CI system that a deploy is starting
# curl -s -X POST "https://ci.example.com/notify" -d "event=pre-deploy&app=$APP_NAME&branch=$BRANCH" || true

echo "[pre_trigger_githook] done"
