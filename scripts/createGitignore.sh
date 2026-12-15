#!/bin/bash

BLIT_OCCURRANCES="$(grep -x ".blit/" ./.gitignore | wc -l)"
BLIT_CONTENT_OCCURRANCES="$(grep -x ".blit/**/*" ./.gitignore | wc -l)"
if [ "$BLIT_OCCURRANCES" -eq 0 ]; then
    echo ".blit/" >> ./.gitignore
fi
if [ "$BLIT_CONTENT_OCCURRANCES" -eq 0 ]; then
    echo ".blit/**/*" >> ./.gitignore
fi