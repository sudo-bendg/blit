#!/bin/bash

usage() {
    cat <<EOF
Usage: blit <command> [args]

Commands:
  write                  Write a build log entry in \$EDITOR
  compile [-v|--verbose] Compile entries into a build log, choosing which
                         commit diffs to include (-v includes all git
                         actions and full diffs)
  help                   Show this help
  <git command>          Run any other command through git and log it
EOF
}

if [ $# -eq 0 ]; then
    usage >&2
    exit 1
fi

if [ "$1" == "help" ] || [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
    usage
    exit 0
fi