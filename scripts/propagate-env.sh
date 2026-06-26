#!/usr/bin/env bash
# Propagate the canonical secret set to every variant with correct per-framework
# prefixes. Reads values from the Next.js canonical .env.local. Never echoes secrets.
set -euo pipefail

CANON="/Users/s3nik/Desktop/mymind-clone-web/apps/web/.env.local"
[ -f "$CANON" ] || { echo "canonical env missing: $CANON"; exit 1; }

# Load canonical values
get() { grep -E "^$1=" "$CANON" | head -1 | cut -d= -f2- ; }
SUPA_URL="$(get NEXT_PUBLIC_SUPABASE_URL)"
SUPA_ANON="$(get NEXT_PUBLIC_SUPABASE_ANON_KEY)"
SUPA_SR="$(get SUPABASE_SERVICE_ROLE_KEY)"
ZHIPU_KEY="$(get ZHIPU_API_KEY)"
ZHIPU_BASE="$(get ZHIPU_API_BASE)"
PINE_KEY="$(get PINECONE_API_KEY)"
PINE_HOST="$(get PINECONE_HOST)"

NUXT=/Users/s3nik/Desktop/nuxt-mymind-clone-web
RW=/Users/s3nik/Desktop/redwood-mymind-clone-web
LAR=/Users/s3nik/Desktop/laravel-mymind-clone-web

# --- Nuxt (.env) ---
cat > "$NUXT/.env" <<EOF
SUPABASE_URL=$SUPA_URL
SUPABASE_ANON_KEY=$SUPA_ANON
SUPABASE_SERVICE_ROLE_KEY=$SUPA_SR
NUXT_PUBLIC_SUPABASE_URL=$SUPA_URL
NUXT_PUBLIC_SUPABASE_ANON_KEY=$SUPA_ANON
ZHIPU_API_KEY=$ZHIPU_KEY
ZHIPU_API_BASE=$ZHIPU_BASE
GLM_API_KEY=$ZHIPU_KEY
GLM_ENDPOINT=$ZHIPU_BASE
PINECONE_API_KEY=$PINE_KEY
PINECONE_HOST=$PINE_HOST
EOF
echo "nuxt .env written ($(grep -c = "$NUXT/.env") keys)"

# --- Redwood (.env, Vite prefixes for public) ---
cat > "$RW/.env" <<EOF
VITE_SUPABASE_URL=$SUPA_URL
VITE_SUPABASE_ANON_KEY=$SUPA_ANON
SUPABASE_URL=$SUPA_URL
SUPABASE_ANON_KEY=$SUPA_ANON
SUPABASE_SERVICE_ROLE_KEY=$SUPA_SR
ZHIPU_API_KEY=$ZHIPU_KEY
ZHIPU_API_BASE=$ZHIPU_BASE
PINECONE_API_KEY=$PINE_KEY
PINECONE_HOST=$PINE_HOST
EOF
echo "redwood .env written ($(grep -c = "$RW/.env") keys)"

# --- Laravel (.env exists; add canonical keys idempotently) ---
if [ -f "$LAR/.env" ]; then
  add_kv() { grep -qE "^$1=" "$LAR/.env" || echo "$1=$2" >> "$LAR/.env"; }
  add_kv SUPABASE_URL "$SUPA_URL"
  add_kv SUPABASE_ANON_KEY "$SUPA_ANON"
  add_kv SUPABASE_SERVICE_ROLE_KEY "$SUPA_SR"
  add_kv ZHIPU_API_KEY "$ZHIPU_KEY"
  add_kv ZHIPU_API_BASE "$ZHIPU_BASE"
  add_kv PINECONE_API_KEY "$PINE_KEY"
  add_kv PINECONE_HOST "$PINE_HOST"
  echo "laravel .env updated (idempotent)"
else
  echo "laravel .env missing — skipped"
fi

echo "DONE. (no secret values printed)"
