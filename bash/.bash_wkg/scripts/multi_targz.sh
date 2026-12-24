#!/bin/bash

help()
{
    echo "tar script to archive and compress multiple directories"
    echo "Usage: multi_targz.sh [OPTION] [FILE]..."
    echo
    echo "Options:"
    echo -e "\t-h\tDisplay this help message and exit."
    echo -e "\t-r\tRemove directory after archival, default does not happen."
    echo
}

remove=false

# print help if no args provided
if [[ $# -eq 0 ]] ; then
    help
    exit
fi

# check args for valid options
while getopts ":hr" option; do
    case $option in 
        h) # show help message
            help
            exit;;
        r) # remove after archival
            remove=true
            shift;;
    esac
done

for arg in "$@"; do
    if [ -d "$arg" ]; then
        echo "compressing $arg"
        tar -czf "${arg%/}.tar.gz" "$arg"
        if [ $remove = true ]; then
            rm -r "$arg"
        fi
    else
        echo "$arg not a directory, skipping" 
    fi
done
