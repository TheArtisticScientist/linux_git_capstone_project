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

mkdir -p results
echo "Sample: $SAMPLE, Lines: $LINES" > "results/${SAMPLE}_summary.txt"
tar -czvf "results/${SAMPLE}_results.tar.gz" "results/${SAMPLE}_summary.txt"
