#!/usr/bin/env bash

set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/test-helper.sh"

start_server

for request_number in {1..5}; do
  request 200 'currentDateTime' -H 'userId: alice' "$BASE_URL/"
done
request 200 'currentDateTime' -H 'userId: bob' "$BASE_URL/"
