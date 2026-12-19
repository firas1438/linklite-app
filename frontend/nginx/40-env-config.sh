#!/bin/sh
set -eu

escape_js() {
  printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g' | tr -d '\r\n'
}

API_BASE_URL="$(escape_js "${VITE_API_BASE_URL:-}")"
GOOGLE_CLIENT_ID="$(escape_js "${VITE_GOOGLE_CLIENT_ID:-}")"

cat <<EOF > /usr/share/nginx/html/env-config.js
window.__ENV__ = {
  VITE_API_BASE_URL: "${API_BASE_URL}",
  VITE_GOOGLE_CLIENT_ID: "${GOOGLE_CLIENT_ID}"
};
EOF
