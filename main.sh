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

# log git fallback
echo "git action:$USER:$@" > "./.blit/events/$TIMESTAMP"

git "$@"