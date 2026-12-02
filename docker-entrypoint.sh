#!/bin/sh
set -e

# Named volumes created by older image versions may be owned by root.
chown -R app:app /data
chown app:app /app/media

gosu app python manage.py migrate --noinput
gosu app python manage.py collectstatic --noinput
exec gosu app "$@"
