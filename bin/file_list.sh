#!/usr/bin/env bash
set -e

if [ -f FILES ]; then
  cat FILES
else
  find . -maxdepth 1 -type f -name '.*' -not -name '.gitignore' -not -name '.*.local' -not -name '*.swp' | sed 's#^\./##'
  echo .zsh
fi
