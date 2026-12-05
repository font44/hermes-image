#!/bin/sh
set -eu

cd "$(dirname "$0")"
layer=$(nix build 'path:.#cli-layer' --no-update-lock-file --no-link --print-out-paths)
docker build --platform linux/amd64 --tag "${1:-hermes-desktop}" --file - "$layer" < Dockerfile
