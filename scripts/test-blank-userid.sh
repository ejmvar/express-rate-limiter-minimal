#!/usr/bin/env bash

set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/test-helper.sh"

start_server
request 400 'A non-blank userId header is required' -H 'userId:   ' "$BASE_URL/"
