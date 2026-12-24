#!/bin/bash

source $HOME/miniconda3/etc/profile.d/conda.sh
conda activate pymol && pymol "$@"
