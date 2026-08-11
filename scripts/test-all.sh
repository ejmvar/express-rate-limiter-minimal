#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

for test_script in \
  test-allow5-1user.sh \
  test-allow5-many-users.sh \
  test-independent-users.sh \
  test-window-reset.sh \
  test-missing-userid.sh \
  test-blank-userid.sh \
  test-sixth-request.sh \
  test-invalid-requests-no-quota.sh; do
  printf '\n==> %s\n' "$test_script"
  "$SCRIPT_DIR/$test_script"
done

printf '\nAll Bash rate-limiter cases passed.\n'
