#!/bin/bash

# Wesley Gomersall
# Wednesday, 02 December, 2026, 14:08:03
#
# First argument of this script must be the reference genome to align against.
# Second argument must be a text file with a single path per line pointing to 
# multiple fasta files to align. Outputs will be in the same dir as each path 
# in second arg with file extension '.sam'
#

REFERENCE="$1"
MINIMAP="/home/ieh/Software/bioinformatics/minimap2-2.31_x64-linux/minimap2"

cat $2 | while read line || [[ -n $line ]]; do
    echo "$line"
    outfile="${line%.*}.sam" # replace file extension with '.sam'
    $MINIMAP -a "$REFERENCE" "$line" > "$outfile"
done
