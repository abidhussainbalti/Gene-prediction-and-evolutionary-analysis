#!/bin/bash
# Script 2: Extract protein sequences (CORRECTED HYBRID approach)
# Works for: AUGUSTUS predictions (mammals) + Direct translation (bird/fish)

echo "========================================="
echo "CORRECTED: Extracting Protein Sequences"
echo "========================================="

OUTPUT_DIR="../results/proteins"
OUTPUT_FILE="${OUTPUT_DIR}/all_insulin_proteins.fasta"
LOG_FILE="../logs/02_extract.log"

mkdir -p $OUTPUT_DIR
echo "Started: $(date)" > $LOG_FILE
> $OUTPUT_FILE  # Clear output file

# ============================================
# PART 1: Extract from AUGUSTUS GFF (mammals)
# ============================================

echo ""
echo "PART 1: Extracting from AUGUSTUS predictions (mammals)..."
echo ""

for SPECIES in human mouse rat; do
    echo "Processing: ${SPECIES}"
    
    # Extract protein sequence from GFF file
    # The GFF has a line like: "# protein sequence = [MALWMR...]"
    PROTEIN=$(grep "# protein sequence = " ../results/predictions/${SPECIES}_prediction.gff | \
              sed 's/.*# protein sequence = \[//; s/\].*//' | head -1)
    
    if [ -z "$PROTEIN" ]; then
        echo "  ✗ WARNING: Could not extract from GFF, using direct translation"
        # Fallback to direct translation
        PROTEIN=$(python3 -c "
from Bio import SeqIO
record = SeqIO.read('../inputs/insulin_${SPECIES}.fa', 'fasta')
seq = str(record.seq)
# Find ATG
pos = seq.find('ATG')
if pos >= 0:
    protein = SeqIO.read('../inputs/insulin_${SPECIES}.fa', 'fasta').seq[pos:].translate(to_stop=True)
    print(str(protein))
")
    fi
    
    # Write to file
    if [ ! -z "$PROTEIN" ]; then
        echo ">${SPECIES}_insulin" >> $OUTPUT_FILE
        echo "$PROTEIN" >> $OUTPUT_FILE
        LENGTH=${#PROTEIN}
        echo "  ✓ Extracted: ${LENGTH} amino acids"
    fi
done

# ============================================
# PART 2: Direct translation (bird/fish)
# ============================================

echo ""
echo "PART 2: Direct translation from DNA (bird/fish)..."
echo ""

python3 << 'PYTHON_EOF'
from Bio import SeqIO
from Bio.Seq import Seq

output_file = "../results/proteins/all_insulin_proteins.fasta"

for species in ["chicken", "zebrafish"]:
    input_file = f"../inputs/insulin_{species}.fa"
    
    print(f"Processing: {species}")
    
    # Read DNA sequence
    record = SeqIO.read(input_file, "fasta")
    seq_str = str(record.seq).upper()
    
    # Find ATG start codon
    atg_pos = seq_str.find("ATG")
    
    if atg_pos != -1:
        # Translate from ATG to first stop codon
        coding_seq = Seq(seq_str[atg_pos:])
        protein = coding_seq.translate(to_stop=True)
        
        # Append to file
        with open(output_file, 'a') as out:
            out.write(f">{species}_insulin\n")
            out.write(str(protein) + "\n")
        
        print(f"  ✓ Translated: {len(protein)} amino acids")
    else:
        print(f"  ✗ ERROR: No ATG found in {species}")

PYTHON_EOF

echo ""
echo "Finished: $(date)" >> $LOG_FILE
echo "========================================="
echo "Protein extraction complete!"
echo ""
echo "✓ Protein count:"
grep -c "^>" $OUTPUT_FILE
echo ""
echo "✓ Output file:"
echo $OUTPUT_FILE
echo ""
echo "Contents:"
echo "========================================="
cat $OUTPUT_FILE
