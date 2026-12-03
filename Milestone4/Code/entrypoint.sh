#!/bin/sh
set -e

mkdir -p "${APP_DATA_DIR:-/data}"

exec uvicorn server:app --host 0.0.0.0 --port 8000
