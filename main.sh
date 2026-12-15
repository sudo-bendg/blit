#!/bin/bash
set -euo pipefail

mkdir -p "./.blit"
mkdir -p "./.blit/events"

# initial config
USER="$(git config get user.email)"
TIMESTAMP="$(date +%s)"

# handle gitignore, if required
BLIT_OCCURRANCES="$(grep -x ".blit/" ./.gitignore | wc -l)"
BLIT_CONTENT_OCCURRANCES="$(grep -x ".blit/**/*" ./.gitignore | wc -l)"
if [ "$BLIT_OCCURRANCES" -eq 0 ]; then
    echo ".blit/" >> ./.gitignore
fi
if [ "$BLIT_CONTENT_OCCURRANCES" -eq 0 ]; then
    echo ".blit/**/*" >> ./.gitignore
fi

if [ "$1" == "write" ]; then
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    ${EDITOR:-vim} "$tmp"
    msg=$(grep -v '^#' "$tmp")
    if [ -z "${msg//[[:space:]]/}" ]; then
        echo "Aborting: empty message" >&2
        exit 1
    fi
    echo "$msg" > "./.blit/events/$TIMESTAMP"
    exit 0
fi

if [ "$1" == "compile" ]; then
    BUILD_LOG_FILE="./.blit/buildLog_$TIMESTAMP"
    touch "$BUILD_LOG_FILE"
    for file in $(ls ./.blit/events/); do
        cat "./.blit/events/$file" >> "$BUILD_LOG_FILE";
        printf "\n" >> "$BUILD_LOG_FILE";
    done
    exit 0
fi

# log git fallback
echo "git action:$USER:$@" > "./.blit/events/$TIMESTAMP"

git "$@"