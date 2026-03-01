#!/bin/bash
# Script 2: Extract/translate protein sequences

echo "========================================="
echo "Extracting Protein Sequences"
echo "========================================="

OUTPUT_DIR="../results/proteins"
OUTPUT_FILE="${OUTPUT_DIR}/all_insulin_proteins.fasta"
LOG_FILE="../logs/02_extract.log"

mkdir -p $OUTPUT_DIR
echo "Started: $(date)" > $LOG_FILE

# Use Python to translate DNA sequences directly
python3 << 'PYTHON_EOF'
from Bio import SeqIO
from Bio.Seq import Seq

output_file = "../results/proteins/all_insulin_proteins.fasta"
species_list = ["human", "mouse", "rat", "chicken", "zebrafish"]

with open(output_file, 'w') as out:
    for species in species_list:
        fasta_file = f"../inputs/insulin_{species}.fa"
        
        # Read the DNA sequence
        record = SeqIO.read(fasta_file, "fasta")
        
        # Translate DNA to protein (find longest ORF)
        seq = record.seq
        
        # Try all 3 reading frames and find the longest protein
        proteins = []
        for frame in range(3):
            trans = seq[frame:].translate(to_stop=True)
            proteins.append(trans)
        
        # Get longest translation
        longest_protein = max(proteins, key=len)
        
        # Write to file
        out.write(f">{species}_insulin\n")
        out.write(str(longest_protein) + "\n")
        
        print(f"  ✓ Translated {species} insulin: {len(longest_protein)} amino acids")

print(f"\nProtein sequences saved to: {output_file}")
PYTHON_EOF

echo "Finished: $(date)" >> $LOG_FILE
echo "========================================="
echo "Protein extraction complete!"
