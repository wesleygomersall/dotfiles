#!/bin/bash

datasets download genome accession --inputfile $1 \
    --filename "dataset_$(date +%Y%m%d-%H%M%S).zip" \
    --include genome
