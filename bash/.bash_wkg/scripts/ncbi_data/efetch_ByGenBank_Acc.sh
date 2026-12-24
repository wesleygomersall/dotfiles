#!/bin/bash

for file in "$@"; do
    if [ -f "$file" ]; then
        while IFS= read -r line; do
            echo "Getting GenBank accession $line"
            OUTNAME="GenBank_$(echo $line | xargs)-$(date +%Y%m%d-%H%M%S).fasta"
            efetch -db nuccore -id "$line" -format fasta > "$OUTNAME"
            echo "Saved fasta as $OUTNAME"
            sleep 0.25
        done < "$file"
    fi
done
