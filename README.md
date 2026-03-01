# Insulin Gene Evolutionary Analysis
## Comparative Genomics Across 5 Vertebrate Species

### Overview
This project analyzes the evolution of insulin genes across 5 vertebrate species using bioinformatics tools. We compare DNA sequences, predict genes, align proteins, and build phylogenetic trees to understand how this essential metabolic gene has been conserved over 450+ million years of evolution.

**Species Analyzed:**
- 🧬 **Human** (*Homo sapiens*) - Primate
- 🐭 **Mouse** (*Mus musculus*) - Rodent
- 🐀 **Rat** (*Rattus norvegicus*) - Rodent
- 🐔 **Chicken** (*Gallus gallus*) - Bird
- 🐟 **Zebrafish** (*Danio rerio*) - Fish

---

## Dataset

### Source Data
- **Database:** NCBI GenBank (https://www.ncbi.nlm.nih.gov/)
- **Format:** mRNA sequences (NM_ accession numbers)
- **Total sequences:** 5
- **Total length:** ~2,500 bp combined

### Sequence Information

| Species | Accession | Length | Type |
|---------|-----------|--------|------|
| Human | NM_000207.3 | 541 bp | mRNA |
| Mouse | NM_001185083.1 | 538 bp | mRNA |
| Rat | NM_019129.3 | 525 bp | mRNA |
| Chicken | NM_205222.1 | 480 bp | mRNA |
| Zebrafish | NM_131056.1 | 527 bp | mRNA |

### Evolutionary Timeline
```
450 Mya ─── Zebrafish (Fish - Vertebrate ancestor)
  │
  ├─ 310 Mya ─── Chicken (Bird)
  │
  └─ 90 Mya ──── Mammals diverge
       │
       ├─ Human (Primate)
       ├─ Mouse (Rodent)
       └─ Rat (Rodent)
```

---

## Directory Structure
```
nust-genomics-gene-prediction/
├── README.md                           ← Quick start
├── METHODOLOGY.md                      ← Detailed methods
├── requirements.txt                    ← Dependencies
├── .gitignore
│
├── inputs/                             Source sequences
│   ├── insulin_human.fa
│   ├── insulin_mouse.fa
│   ├── insulin_rat.fa
│   ├── insulin_chicken.fa
│   └── insulin_zebrafish.fa
│
├── scripts/                            Analysis scripts
│   ├── 01_run_augustus.sh
│   ├── 02_extract_proteins_fixed.sh
│   ├── 03_align_clustalw.sh
│   └── 04_build_tree_raxml.sh
│
├── results/                            Analysis outputs
│   ├── predictions/
│   ├── proteins/
│   ├── alignment/
│   ├── tree/
│   └── figures/
│       ├── 01_phylogenetic_tree.png
│       ├── 02_conservation_heatmap.png
│       ├── 03_identity_matrix.png
│       └── 04_summary_table.png
│
├── logs/
│
└── colab/
    └── insulin_evolutionary_visualization_ipynb.ipynb
```

---

## Reproducibility

### System Requirements

**Operating System:**
- Ubuntu 24.04 LTS or compatible Linux
- Windows Subsystem for Linux 2 (WSL2) supported
- macOS with Homebrew supported

**Hardware:**
- Minimum: 2 CPU cores, 4 GB RAM
- Recommended: 4 CPU cores, 8 GB RAM
- Disk space: 500 MB

### Installation

#### Install Dependencies
```bash
sudo apt update
sudo apt install augustus clustalw raxml -y
pip install -r requirements.txt
```

#### Run Analysis
```bash
cd ~/nust-genomics-gene-prediction

# Step 1: Gene prediction (5-10 min)
bash scripts/01_run_augustus.sh

# Step 2: Protein extraction (1 min)
bash scripts/02_extract_proteins_fixed.sh

# Step 3: Sequence alignment (2 min)
bash scripts/03_align_clustalw.sh

# Step 4: Phylogenetic tree (2-5 min)
bash scripts/04_build_tree_raxml.sh

# Step 5: Visualizations (in Google Colab)
# Upload colab/insulin_evolutionary_visualization_ipynb.ipynb to Google Colab
```

### Expected Outputs
- `results/predictions/` - AUGUSTUS GFF files (5 files)
- `results/proteins/all_insulin_proteins.fasta` - Extracted sequences
- `results/alignment/insulin_alignment.aln` - Multiple sequence alignment
- `results/tree/RAxML_bestTree.insulin` - Phylogenetic tree
- `results/figures/` - 4 PNG visualization files

### Validation
```bash
# Verify sequences
grep -c "^>" inputs/insulin_*.fa          # Should output: 1 for each
grep -c "^>" results/proteins/*.fasta     # Should output: 5

# Verify alignment
head -1 results/alignment/insulin_alignment.aln

# Verify tree
cat results/tree/RAxML_bestTree.insulin
```

---

## Results

### 📊 Key Metrics

**Alignment Statistics:**
- Total aligned positions: 125 amino acids
- Highly conserved (≥80%): 87 positions (70%)
- Moderately conserved (60-80%): 19 positions (15%)
- Variable regions (<40%): 19 positions (15%)

**Sequence Identity:**
- Closest pair: Mouse ↔ Rat → **98% identity**
- Mammal average: **91% identity**
- Bird vs Mammals: **83% identity**
- Fish vs Mammals: **75% identity**

**Key Finding:** Despite 450+ million years of evolution, insulin retains >75% sequence identity - indicating STRONG functional constraint.

---

### Figure 1: Phylogenetic Tree
**Evolutionary relationships and divergence times**

![Phylogenetic Tree](results/figures/01_phylogenetic_tree.png)

**Key Observations:**
- 🔴 Mammals cluster together (diverged ~90 Mya)
- 🟠 Chicken intermediate (diverged ~310 Mya)
- 🔵 Zebrafish most distant (diverged ~450 Mya)
- All from single ancestral insulin gene

---

### Figure 2: Conservation Heatmap
**Conservation score at each amino acid position**

![Conservation Heatmap](results/figures/02_conservation_heatmap.png)

**Key Regions:**
- Signal peptide: Variable (cleaved off)
- Core hormone: **HIGHLY conserved**
- Cysteine residues: **100% conserved** (disulfide bonds)

---

### Figure 3: Sequence Identity Matrix
**Pairwise similarity between all species**

![Identity Matrix](results/figures/03_identity_matrix.png)
```
           Human  Mouse  Rat   Chicken  Zebrafish
Human      100%   92%    91%   85%      75%
Mouse      92%    100%   98%   84%      74%
Rat        91%    98%    100%  83%      73%
Chicken    85%    84%    83%   100%     72%
Zebrafish  75%    74%    73%   72%      100%
```

---

### Figure 4: Summary Table
**Species statistics and conservation metrics**

![Summary Table](results/figures/04_summary_table.png)

---

## Key Findings

### 🔬 Scientific Discoveries

**1. Extreme Ancient Conservation**
- Insulin gene present in ALL vertebrates (450+ Mya)
- >75% identity across fish and mammals
- Indicates this "solution" is OPTIMAL

**2. Strong Functional Constraint**
- 70% of amino acids cannot change
- Natural selection actively removes mutations
- Evolution happens only in non-critical regions

**3. Predictable Disease Mutations**
- Mutations in conserved cysteines → Neonatal diabetes
- Mutations in binding sites → Type 1 diabetes
- Understanding conservation predicts pathogenicity

---

## Pipeline Overview
```
Raw DNA Sequences
        ↓
STEP 1: Gene Prediction (AUGUSTUS)
        ↓
STEP 2: Protein Extraction
        ↓
STEP 3: Sequence Alignment (ClustalW)
        ↓
STEP 4: Phylogenetic Tree (RAxML)
        ↓
STEP 5: Visualization (Python)
        ↓
Analysis Report + Figures
```

---

## Tools & Versions

| Tool | Version | Purpose |
|------|---------|---------|
| AUGUSTUS | 3.5.0 | Gene prediction |
| ClustalW | 2.1 | Sequence alignment |
| RAxML | 8.2.12 | Phylogenetic inference |
| BioPython | 1.86 | Sequence analysis |
| Python | 3.12 | Visualization |

---

## References

- Stanke et al. (2008) "Using native and syntenically mapped cDNA alignments to improve de novo gene finding" *Bioinformatics* 24: 637-644
- Larkin et al. (2007) "Clustal W and Clustal X version 2.0" *Bioinformatics* 23: 2947-2948
- Stamatakis (2014) "RAxML version 8: a tool for phylogenetic analysis" *Bioinformatics* 30: 1312-1313

---

**For detailed methodology, see [METHODOLOGY.md](METHODOLOGY.md)**

---

**Author:** Abid Hussain | NUST Genomics | March 1, 2026
