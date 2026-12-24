#!/bin/bash

# usage: bash bulk_bakta_annot.sh [infasta1.fasta infasta2.fasta infasta3.fasta ...]

# Allow conda in script
source $HOME/miniconda3/etc/profile.d/conda.sh
conda activate bakta

BACTA_DB="/home/ieh/Databases/bakta_db"

for arg in "$@"; do
    if [ -f "$arg" ]; then
        base=$(basename -s .fasta $arg)
        # mkdir "$base"
        bakta \
            --db "$BACTA_DB" \
            --species "Escherichia coli" \
            --output "$base" \
            "$arg"
    fi
done
