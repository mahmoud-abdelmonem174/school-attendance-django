#!/usr/bin/env bash
set -o errexit
# The app source ships as one packed file (bundle.b64). Unpack, then build.
base64 -d bundle.b64 | tar xz
pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate --noinput
python manage.py create_sample_data || true
