#!/bin/bash
cd "$(dirname "$0")"
PORT=4173
URL="http://127.0.0.1:${PORT}/"

open_app() {
  if [ -d "/Applications/Google Chrome.app" ]; then
    open -na "Google Chrome" --args --app="$URL"
    return
  fi
  if [ -d "/Applications/Microsoft Edge.app" ]; then
    open -na "Microsoft Edge" --args --app="$URL"
    return
  fi
  open "$URL"
}

if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "$PORT" --bind 127.0.0.1 &
  PID=$!
  sleep 0.6
  open_app
  wait $PID
  exit 0
fi
open -a "Google Chrome" "index.html" 2>/dev/null || open "index.html"
