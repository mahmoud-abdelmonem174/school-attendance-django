#!/usr/bin/env bash
exec gunicorn config.wsgi --bind 0.0.0.0:${PORT:-10000} --workers 2 --timeout 60
