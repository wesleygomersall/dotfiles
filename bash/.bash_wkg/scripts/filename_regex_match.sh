#!/bin/bash

# Wesley Gomersall
# Thursday, 03 December, 2026, 15:30:37
#
# Use grep to search file (base)names and prints a list of all the files with a match. 
# Originally used to get paths of IEH WGS sample fastas that may or may not be in the same dir
# given a list of WGS ID numbers.
#
# Args:
#   $1: First argument must be a directory
#   $2: File with regex patterns to match, one per line. 
#       Whitespace will be included in patterns if present on the lines.

if [ -d "$1" ]; then 
    while IFS= read -r -d '' file; do
        filename=$(basename "$file")
        if echo "$filename" | grep -f $2; then 
            echo $file
        fi
    done < <(find $1 -type f -print0)
else
    echo "ERROR: $1 not a directory..."
fi
exit
