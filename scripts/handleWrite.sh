#!/bin/bash

GIT_EMAIL="$(git config get user.email)"
TIMESTAMP="$(date +%s)"

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
${EDITOR:-vim} "$tmp"
msg=$(grep -v '^#' "$tmp")
if [ -z "${msg//[[:space:]]/}" ]; then
    echo "Aborting: empty message" >&2
    exit 1
fi
printf '## %s\n\n>Message written by %s\n\n%s\n' "$TIMESTAMP" "$GIT_EMAIL" "$msg" >"./.blit/events/$TIMESTAMP"