#!/usr/bin/env bash
# Launch every available variant on its assigned port for side-by-side review.
# Skips variants whose deps aren't installed rather than failing the whole run.
set -uo pipefail

DESK="/Users/s3nik/Desktop"

start() {
  local name="$1" dir="$2" port="$3" cmd="$4" depcheck="$5"
  if [ ! -d "$DESK/$dir" ]; then echo "⏭  $name: dir missing"; return; fi
  if [ ! -e "$DESK/$dir/$depcheck" ]; then
    echo "⏭  $name: deps not installed (no $depcheck) — run install first"; return
  fi
  echo "▶  $name  → http://localhost:$port"
  ( cd "$DESK/$dir" && eval "$cmd" >/tmp/mymind-$name.log 2>&1 & )
}

echo "Launching MyMind variants…"
start nextjs  mymind-clone-web          3737 "npm run dev"             node_modules
start nuxt    nuxt-mymind-clone-web     3838 "pnpm dev"                node_modules
start laravel laravel-mymind-clone-web  8000 "php artisan serve --port=8000 & npm run vite" vendor
start redwood redwood-mymind-clone-web  5173 "npm run dev"             node_modules

echo ""
echo "Logs: /tmp/mymind-<variant>.log   ·   Stop: pkill -f 'next|nuxt|artisan|vite|rwsdk'"
