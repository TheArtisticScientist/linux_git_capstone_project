#!/bin/bash
SAMPLE=$1
FILE="samples/${SAMPLE}.fastq"

if [ -f "$FILE" ]
then
    LINES=$(wc -l < "$FILE")
    echo "Sample $SAMPLE found. Read lines: $LINES"
else
    echo "Sample $SAMPLE not found, skipping."
fi
