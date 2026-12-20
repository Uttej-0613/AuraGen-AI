#!/usr/bin/env bash
set -euo pipefail
export AURAGEN_MOCK=1
unset OPENAI_API_KEY
backend_pid=""
frontend_pid=""
cleanup() {
  [[ -z "$backend_pid" ]] || kill "$backend_pid" 2>/dev/null || true
  [[ -z "$frontend_pid" ]] || kill "$frontend_pid" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
PORT=8000 node backend/src/server/startIntegrated.js &
backend_pid=$!
(cd adaptive-client && exec node node_modules/next/dist/bin/next start --hostname 0.0.0.0 --port "${PORT:-10000}") &
frontend_pid=$!
wait -n "$backend_pid" "$frontend_pid"
