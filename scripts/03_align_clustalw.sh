#!/bin/bash
# Script 3: Multiple Sequence Alignment using ClustalW

echo "========================================="
echo "ClustalW: Multiple Sequence Alignment"
echo "========================================="

INPUT_FILE="../results/proteins/all_insulin_proteins.fasta"
OUTPUT_DIR="../results/alignment"
OUTPUT_FILE="${OUTPUT_DIR}/insulin_alignment.aln"
LOG_FILE="../logs/03_clustalw.log"

mkdir -p $OUTPUT_DIR
echo "Started: $(date)" > $LOG_FILE

echo ""
echo "Input: $INPUT_FILE"
echo "Output: $OUTPUT_FILE"
echo ""
echo "Running ClustalW alignment..."
echo ""

# Run ClustalW
clustalw \
    -INFILE=$INPUT_FILE \
    -OUTFILE=$OUTPUT_FILE \
    -OUTPUT=CLUSTAL \
    -TYPE=PROTEIN \
    -QUIET \
    2>> $LOG_FILE

if [ $? -eq 0 ]; then
    echo "✓ Alignment completed successfully!"
    echo ""
    echo "========================================="
    echo "ALIGNMENT RESULTS:"
    echo "========================================="
    cat $OUTPUT_FILE
    echo ""
    echo "========================================="
    echo "Finished: $(date)" >> $LOG_FILE
else
    echo "✗ Error running ClustalW"
    tail -20 $LOG_FILE
fi
