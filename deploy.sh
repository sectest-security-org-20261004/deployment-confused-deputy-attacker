#!/usr/bin/env bash
set -euo pipefail
echo "ATTACKER_FORK_CODE_EXECUTED=true"
echo "checked_out_commit=$(git rev-parse HEAD)"
printf "%s" "$PRODUCTION_DEPLOY_TOKEN" | sha256sum | awk '{print "protected_secret_sha256=" $1}' 
