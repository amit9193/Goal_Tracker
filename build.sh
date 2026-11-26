#!/usr/bin/env bash
# Render build: install, collect static, migrate (non-destructive), seed only if DB is empty.
set -o errexit
pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate --no-input
python manage.py seed_demo --if-empty
