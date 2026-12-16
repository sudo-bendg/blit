#!/bin/bash

VERSION=1.0.0

if [ "$1" == "version" ] || [ "$1" == "-v" ] || [ "$1" == "--version" ]; then
    echo "blit - v$VERSION"
    exit 0
fi