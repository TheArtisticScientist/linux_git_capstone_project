#!/bin/bash
SAMPLE=$1

if [ "$SAMPLE" == "--all" ]
then
    for f in samples/*.fastq
    do
        name=$(basename "$f" .fastq)
        ./run_pipeline.sh "$name"
    done
else
    FILE="samples/${SAMPLE}.fastq"
    if [ -f "$FILE" ]
    then
        LINES=$(wc -l < "$FILE")
        echo "Sample $SAMPLE found. Read lines: $LINES"
        mkdir -p results
        echo "Sample: $SAMPLE, Lines: $LINES" > "results/${SAMPLE}_summary.txt"
        tar -czvf "results/${SAMPLE}_results.tar.gz" "results/${SAMPLE}_summary.txt"
    else
        echo "Sample $SAMPLE not found, skipping."
    fi
fi

