#!/bin/bash
# post_deploy_application – runs inside the application pod after DEPLOY_APPLICATION.
#
# Environment variables with the same values are also exported.
set -e

echo "[post_deploy_application] branch=$DP_GIT_BRANCH host=$DP_HOSTNAME"

# Example: run Drupal cache clear after deploy
# cd "$APP_ROOT" && drush cr

# Example: run WordPress search-replace after deploy
# cd "$APP_ROOT" && wp search-replace "http://old-hostname.example.com" "https://$DP_HOSTNAME" --all-tables

# Example: install composer dependencies
# cd "$APP_ROOT" && composer install --no-dev --optimize-autoloader

echo "[post_deploy_application] done"
