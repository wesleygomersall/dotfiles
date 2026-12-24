#!/bin/bash

for file in "$@"; do
    if [ -f "$file" ]; then
        DATASET_NAME="$(basename -- "$file" ".${file##*.}")_$(date +%Y%m%d-%H%M%S)"
        DEHYDRATED_DOWNLOAD="dehydrated_$DATASET_NAME.zip"
        datasets download genome accession --dehydrated --inputfile $file \
            --filename $DEHYDRATED_DOWNLOAD \
            --include genome
        unzip $DEHYDRATED_DOWNLOAD -d $DATASET_NAME
        datasets rehydrate --directory $DATASET_NAME/
    fi
done
