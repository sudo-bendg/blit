#!/bin/bash

TIMESTAMP="$(date +%s)"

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