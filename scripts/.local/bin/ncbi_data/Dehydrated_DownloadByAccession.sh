#!/bin/bash

for file in "$@"; do
    if [ -f "$file" ]; then
        OUTNAME="dehydrated_$(basename -- "$file" ".${file##*.}")_$(date +%Y%m%d-%H%M%S).zip"
        datasets download genome accession --dehydrated --inputfile $file \
            --filename $OUTNAME \
            --include genome
    fi
done
