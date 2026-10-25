#!/bin/sh
set -e

mkdir -p /data/database /data/images
touch /data/database/database.sqlite   # SQLite file must exist before migrations

# Replace the image dir with a symlink into /data
GEN=/var/www/html/storage/app/public/images/generated
rm -rf "$GEN"
mkdir -p "$(dirname "$GEN")"
ln -s /data/images "$GEN"

# The image runs PHP as www-data, not root
chown -R www-data:www-data /data/database /data/images

export DB_DATABASE=/data/database/database.sqlite