#!/bin/bash

set -e

case "$1" in
  build_generator)
    docker build -t data-generator ./generator
    ;;
  run_generator)
    mkdir -p data
    docker run --rm -v "$PWD/data:/data" data-generator
    ;;
  create_local_data)
    mkdir -p local_data
    python3 generator/generate.py local_data
    ;;
  build_reporter)
    docker build -t data-reporter ./reporter
    ;;
  run_reporter)
    mkdir -p data
    docker run --rm -v "$PWD/data:/data" data-reporter
    ;;
  structure)
    find . -not -path './.git*' | sort
    ;;
  clear_data)
    mkdir -p data
    find data -maxdepth 1 -type f \( -name '*.csv' -o -name '*.html' \) -delete
    ;;
  inside_generator)
    mkdir -p data
    docker run --rm -v "$PWD/data:/data" --entrypoint ls data-generator -la /data
    ;;
  inside_reporter)
    mkdir -p data
    docker run --rm -v "$PWD/data:/data" --entrypoint ls data-reporter -la /data
    ;;
  *)
    echo "Unknown command"
    exit 1
    ;;
esac
