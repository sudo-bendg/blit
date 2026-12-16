#!/bin/bash

TIMESTAMP="$(date +%s)"

echo "git action:$USER:$@" > "./.blit/events/$(echo $TIMESTAMP)_gitaction"

HEAD_BEFORE="$(git rev-parse -q --verify HEAD 2>/dev/null)"
git "$@"
STATUS=$?

HEAD_AFTER="$(git rev-parse -q --verify HEAD 2>/dev/null)"
if [ "$1" == "commit" ] && [ -n "$HEAD_AFTER" ] && [ "$HEAD_AFTER" != "$HEAD_BEFORE" ]; then
    echo "$HEAD_AFTER" > "./.blit/events/$(echo $TIMESTAMP)_gitdiff"
fi

exit $STATUS
