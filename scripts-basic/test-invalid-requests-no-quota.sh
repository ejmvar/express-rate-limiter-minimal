#!/usr/bin/env bash
set -e
curl -i "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId:   ' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: charlie' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: charlie' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: charlie' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: charlie' "http://127.0.0.1:${PORT:-3000}/"
curl -i -H 'userId: charlie' "http://127.0.0.1:${PORT:-3000}/"
