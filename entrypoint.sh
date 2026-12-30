#!/usr/bin/env bash
set -eEuo pipefail

# retrieve a registration token
TOKEN=$(curl -fsS -X POST -H "authorization: Bearer ${GH_TOKEN}" "https://api.github.com/repos/${OWNER}/${REPO}/actions/runners/registration-token" | jq -er .token)
unset GH_TOKEN

# registering the runner
./config.sh \
  --url "https://github.com/${OWNER}/${REPO}" \
  --token "${TOKEN}" \
  --name "${NAME}" \
  --ephemeral \
  --unattended \
  --work _work

# starting: exec replaces this shell, whose initial environment still holds GH_TOKEN
exec ./run.sh
