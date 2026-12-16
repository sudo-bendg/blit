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

appendDiff() {
    local hash
    hash="$(cat "./.blit/events/$1")"
    if ! git cat-file -e "$hash^{commit}" 2>/dev/null; then
        echo "Skipping diff: commit $hash not found" >&2
        return
    fi
    local title files=() changed ans
    title="$(git log -1 --format='%h %s' "$hash")"
    if [ "$IS_VERBOSE" -eq 0 ]; then
        mapfile -t changed < <(git show --name-only --format= "$hash")
        echo "Commit $title" >&2
        for f in "${changed[@]}"; do
            read -r -p "  Include diff of $f? [y/N] " ans
            if [[ "$ans" =~ ^[Yy] ]]; then
                files+=("$f")
            fi
        done
        [ ${#files[@]} -eq 0 ] && return
    fi
    {
        printf '### Diff: %s\n\n```diff\n' "$title"
        git show --format= "$hash" -- "${files[@]}"
        printf '```\n\n'
    } >> "$BUILD_LOG_FILE"
}

for file in $FILE_LIST; do
    if [[ "$file" == *_gitdiff ]]; then
        appendDiff "$file"
        continue
    fi
    cat "./.blit/events/$file" >> "$BUILD_LOG_FILE";
    printf "\n" >> "$BUILD_LOG_FILE";
done