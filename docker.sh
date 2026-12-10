#!/bin/sh
# Run Hugo in Docker, using the version pinned in the Dockerfile.
#
#   ./docker.sh          serve the site at http://localhost:1313/ with live reload
#   ./docker.sh build    build the site into ./public
#   ./docker.sh ...      run any other hugo command
set -eu
cd "$(dirname "$0")"

image=$(docker build -q - < Dockerfile)

if [ $# -eq 0 ]; then
  set -- server --bind 0.0.0.0
fi

tty=
if [ -t 0 ]; then tty=-it; fi

exec docker run --rm $tty --init \
  --user "$(id -u):$(id -g)" \
  -e HUGO_CACHEDIR=/tmp/hugo_cache \
  -v "$PWD":/project \
  -p 1313:1313 \
  "$image" "$@"
