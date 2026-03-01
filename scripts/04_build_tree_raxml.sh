#!/bin/bash
# Script 4: Build Phylogenetic Tree using RAxML
# (With format conversion CLUSTAL → PHYLIP)

echo "========================================="
echo "RAxML: Phylogenetic Tree Construction"
echo "========================================="

INPUT_FILE="../results/alignment/insulin_alignment.aln"
OUTPUT_DIR="../results/tree"
PHYLIP_FILE="${OUTPUT_DIR}/insulin_alignment.phy"
LOG_FILE="../logs/04_raxml.log"

mkdir -p $OUTPUT_DIR
echo "Started: $(date)" > $LOG_FILE

echo ""
echo "STEP 1: Convert CLUSTAL → PHYLIP format"
echo ""

# Convert alignment to PHYLIP format using BioPython
python3 << 'PYTHON_EOF'
from Bio import AlignIO
import os

input_file = "../results/alignment/insulin_alignment.aln"
output_file = "../results/tree/insulin_alignment.phy"

# Read CLUSTAL format, write PHYLIP format
alignment = AlignIO.read(input_file, "clustal")
AlignIO.write(alignment, output_file, "phylip")

print(f"✓ Converted to PHYLIP format: {output_file}")
print(f"  Sequences: {len(alignment)}")
print(f"  Alignment length: {alignment.get_alignment_length()}")
print("")

# Show the PHYLIP file
print("PHYLIP file content:")
print("=" * 50)
with open(output_file, 'r') as f:
    for line in f:
        print(line.rstrip())
PYTHON_EOF

echo ""
echo "STEP 2: Run RAxML on PHYLIP alignment"
echo ""

# Use absolute path for working directory
ABS_OUTPUT_DIR=$(cd $OUTPUT_DIR && pwd)

# Run RAxML with absolute path
raxmlHPC \
    -s $PHYLIP_FILE \
    -n insulin \
    -m PROTGAMMAAUTO \
    -p 12345 \
    -w $ABS_OUTPUT_DIR \
    -T 2 \
    2>> $LOG_FILE

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Tree construction completed!"
    echo ""
    echo "========================================="
    echo "BEST TREE (Newick format):"
    echo "========================================="
    
    # The best tree is in RAxML_bestTree file
    if [ -f ${ABS_OUTPUT_DIR}/RAxML_bestTree.insulin ]; then
        TREE=$(cat ${ABS_OUTPUT_DIR}/RAxML_bestTree.insulin)
        echo "$TREE"
        echo ""
        echo "✓ Tree saved to: ${ABS_OUTPUT_DIR}/RAxML_bestTree.insulin"
    fi
    
    echo ""
    echo "========================================="
    echo "Finished: $(date)" >> $LOG_FILE
else
    echo "✗ Error running RAxML"
    echo ""
    echo "Log file contents:"
    cat $LOG_FILE
fi
