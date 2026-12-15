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
printf "## $TIMESTAMP\n\n>Message written by $GIT_EMAIL\n\n$msg" > "./.blit/events/$TIMESTAMP\n\n"