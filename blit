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
    printf "## $TIMESTAMP\n\n>Message written by $USER\n\n$msg" > "./.blit/events/$TIMESTAMP"
    exit 0
fi

if [ "$1" == "compile" ]; then
    IS_VERBOSE=0
    if [ $# -gt 1 ]; then
        if [ "$2" == "--verbose" ] || [ "$2" == "-v" ]; then
            IS_VERBOSE=1;
        fi
    fi
    BUILD_LOG_FILE="./.blit/buildLog_$(echo $TIMESTAMP).md"
    touch "$BUILD_LOG_FILE"
    FILE_LIST="$(ls ./.blit/events/)"

    # filter file list if not verbose
    if [ "$IS_VERBOSE" -eq 0 ]; then
        FILE_LIST="$(ls ./.blit/events/ | grep -v 'gitaction')"
    fi

    for file in $FILE_LIST; do
        cat "./.blit/events/$file" >> "$BUILD_LOG_FILE";
        printf "\n" >> "$BUILD_LOG_FILE";
    done
    exit 0
fi

# log git fallback
echo "git action:$USER:$@" > "./.blit/events/$(echo $TIMESTAMP)_gitaction"

git "$@"