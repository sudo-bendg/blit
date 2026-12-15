#!/bin/bash
set -euo pipefail

GITIGNORE="./.gitignore"

touch "$GITIGNORE"

if ! grep -Fxq ".blit/" "$GITIGNORE"; then
    if [ -s "$GITIGNORE" ] && [ -n "$(tail -c 1 "$GITIGNORE")" ]; then
        echo >> "$GITIGNORE"
    fi
    echo ".blit/" >> "$GITIGNORE"
fi
