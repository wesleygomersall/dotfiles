#!/bin/bash

# Wesley Gomersall
# Tuesday, 27 October, 2026, 15:43:42 
#
# First argument must be an aligned mafft output
# Second argument should be a fasta containing primer and probe sequences.
# Third argument should be an output path for the new mafft output including 
# the primer and probe sequences.
#

mafft --op 10.0 --addfragments $2 \
    --keeplength $1 > $3
