#!/bin/bash
# Script 1: Run AUGUSTUS gene prediction on all 5 species

echo "========================================="
echo "AUGUSTUS Gene Prediction Pipeline"
echo "========================================="

# Set paths
INPUT_DIR="../inputs"
OUTPUT_DIR="../results/predictions"
LOG_FILE="../logs/01_augustus.log"

# Create output directory
mkdir -p $OUTPUT_DIR

# Start logging
echo "Started: $(date)" > $LOG_FILE

# Run AUGUSTUS on each species
for SPECIES in human mouse rat chicken zebrafish; do
    echo ""
    echo "Processing: insulin_${SPECIES}.fa"
    
    augustus \
        --species=human \
        --gff3=on \
        --protein=on \
        --codingseq=on \
        ${INPUT_DIR}/insulin_${SPECIES}.fa \
        > ${OUTPUT_DIR}/${SPECIES}_prediction.gff \
        2>> $LOG_FILE
    
    echo "  ✓ Completed: ${SPECIES}_prediction.gff"
done

echo ""
echo "Finished: $(date)" >> $LOG_FILE
echo "========================================="
echo "Gene prediction complete!"
echo "Results saved in: $OUTPUT_DIR"
echo "Log saved in: $LOG_FILE"
