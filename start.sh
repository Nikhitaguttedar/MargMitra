#!/bin/sh
set -eu

DB_PATH="/app/backend/data/margmitra.db"
mkdir -p /app/backend/data

if [ ! -s "$DB_PATH" ]; then
    if [ -z "${MARGMITRA_DB_URL:-}" ]; then
        echo "ERROR: MARGMITRA_DB_URL is not configured."
        exit 1
    fi

    echo "Downloading MargMitra database..."
    curl -fL --retry 3 "$MARGMITRA_DB_URL" -o "$DB_PATH"
fi

echo "Checking database..."
python -c "import sqlite3; c=sqlite3.connect('$DB_PATH'); c.execute('SELECT COUNT(*) FROM stops').fetchone(); c.close(); print('Database OK')"

echo "Starting MargMitra..."
exec uvicorn backend.app.main:app --host 0.0.0.0 --port "${PORT:-8000}"