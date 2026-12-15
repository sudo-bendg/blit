#!/bin/bash

TIMESTAMP="$(date +%s)"

echo "git action:$USER:$@" > "./.blit/events/$(echo $TIMESTAMP)_gitaction"
git "$@"