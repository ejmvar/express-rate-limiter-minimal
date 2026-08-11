#!/usr/bin/env bash

set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/test-helper.sh"

start_server

for request_number in {1..5}; do
  request 200 'currentDateTime' -H 'userId: allow-user1' "$BASE_URL/"
  request 200 'currentDateTime' -H 'userId: allow-user2' "$BASE_URL/"
  request 200 'currentDateTime' -H 'userId: allow-user3' "$BASE_URL/"
  request 200 'currentDateTime' -H 'userId: allow-user4' "$BASE_URL/"
  request 200 'currentDateTime' -H 'userId: allow-user5' "$BASE_URL/"
  request 200 'currentDateTime' -H 'userId: allow-user6' "$BASE_URL/"
done
