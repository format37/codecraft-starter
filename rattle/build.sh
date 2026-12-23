#!/bin/bash
# Compiles src/ to ./aicup2020, a static executable for x86-64 Linux, with the compiler that the server uses.
# Rattle has no releases and takes hours to build from source, so this runs it from the server's Docker image.
set -e
cd "$(dirname "$0")"
docker run --rm --network none --user "$(id -u):$(id -g)" -v "$PWD":/project \
  ghcr.io/format37/codecraft-rattle:3237c1496bb7 rattle-build src/main.rt aicup2020 "$@"
