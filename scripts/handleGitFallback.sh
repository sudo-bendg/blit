#!/bin/bash

echo "git action:$USER:$@" > "./.blit/events/$(echo $TIMESTAMP)_gitaction"
git "$@"