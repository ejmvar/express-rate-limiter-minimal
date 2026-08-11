#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
PORT="${PORT:-3100}"
BASE_URL="http://127.0.0.1:${PORT}"
SERVER_LOG="$(mktemp)"

cleanup() {
  if [[ -n "${SERVER_PID:-}" ]]; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
  rm -f "$SERVER_LOG"
}

trap cleanup EXIT

start_server() {
  PORT="$PORT" npm --prefix "$PROJECT_ROOT" start >"$SERVER_LOG" 2>&1 &
  SERVER_PID=$!

  for attempt in {1..20}; do
    if curl -sS -o /dev/null 2>/dev/null -H 'userId: readiness-check' "$BASE_URL/"; then
      return
    fi
    sleep 0.1
  done

  printf 'FAIL: server did not become ready\n'
  cat "$SERVER_LOG"
  exit 1
}

request() {
  local expected_status="$1"
  local expected_body="$2"
  shift 2

  local body_file status
  body_file="$(mktemp)"
  status="$(curl -sS -o "$body_file" -w '%{http_code}' "$@")"

  if [[ "$status" != "$expected_status" ]]; then
    printf 'FAIL: expected HTTP %s, got %s\n' "$expected_status" "$status"
    cat "$body_file"
    rm -f "$body_file"
    exit 1
  fi

  if ! grep -Fq "$expected_body" "$body_file"; then
    printf 'FAIL: response did not contain %s\n' "$expected_body"
    cat "$body_file"
    rm -f "$body_file"
    exit 1
  fi

  printf 'PASS: HTTP %s contains %s\n' "$status" "$expected_body"
  rm -f "$body_file"
}
