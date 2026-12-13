#!/usr/bin/env bash
set -euo pipefail
# The app source ships as one packed file (bundle.b64). Unpack, then build.
case "${DATABASE_URL:-}" in
  postgres://*|postgresql://*) ;;
  *) printf '%s\n' 'Refusing build: configure a persistent PostgreSQL DATABASE_URL.' >&2; exit 1 ;;
esac
base64 -d bundle.b64 | tar xz
pip install -r requirements.txt
python manage.py migrate --check
python manage.py collectstatic --noinput
