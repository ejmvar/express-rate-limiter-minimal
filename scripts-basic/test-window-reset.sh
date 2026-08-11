#!/usr/bin/env bash
set -e
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
sleep 6
curl -i -H 'userId: alice' "http://127.0.0.1:${PORT:-3000}/"
