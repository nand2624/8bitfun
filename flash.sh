#!/bin/bash

# Check if a source file was provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 source_file.c"
    exit 1
fi

SOURCE="$1"
BASE=$(basename "$SOURCE" .c)

cd build || exit 1

sdcc "../$SOURCE" || exit 1
#sdcc --model-small --Werror "../$SOURCE" || exit 1
makebin -p "${BASE}.ihx" "${BASE}.bin" || exit 1
ch55xtool -f "${BASE}.bin"
