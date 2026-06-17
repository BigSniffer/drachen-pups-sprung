#!/bin/bash
cd "$(dirname "$0")"
PORT=8080
echo "🐉 Drachen-Pups-Sprung startet auf http://localhost:$PORT"
echo "Drücke Ctrl+C zum Beenden."
if command -v python3 &>/dev/null; then
  python3 -m http.server "$PORT"
elif command -v python &>/dev/null; then
  python -m SimpleHTTPServer "$PORT"
else
  echo "Python nicht gefunden. Öffne index.html direkt im Browser."
  open index.html 2>/dev/null || xdg-open index.html 2>/dev/null
fi
