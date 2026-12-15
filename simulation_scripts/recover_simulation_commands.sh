#!/bin/bash

# ============================================================
# ITGA5–PEPTIDE MOLECULAR DYNAMICS
# Recover original simulation and analysis commands
#
# Complex 1: ITGA5–1241
# Complex 2: ITGA5–3736
# Production simulation: 300 ns each
# ============================================================

BASE="$HOME/simulations/peptide_MD"

# ------------------------------------------------------------
# 1. Recover GROMACS commands from terminal history
# ------------------------------------------------------------

echo "========== ORIGINAL GROMACS COMMANDS =========="

grep -nEi \
'gmx|gromacs|pdbfixer|acpype|gmx_MMPBSA|1241|3736' \
"$HOME/.bash_history"

# ------------------------------------------------------------
# 2. Recover all simulation scripts
# ------------------------------------------------------------

echo "========== SIMULATION SCRIPTS =========="

find "$BASE" -type f \
    \( -name "*.sh" \
    -o -name "*.py" \
    -o -name "*.bash" \
    -o -name "*.slurm" \
    -o -name "*.sbatch" \
    -o -name "*.R" \) \
    -print -exec cat {} \;

# ------------------------------------------------------------
# 3. Recover all simulation parameter files
# ------------------------------------------------------------

echo "========== GROMACS MDP PARAMETERS =========="

find "$BASE" -type f -name "*.mdp" \
    -print -exec cat {} \;

# ------------------------------------------------------------
# 4. Recover exact analysis commands
# ------------------------------------------------------------

echo "========== ANALYSIS COMMANDS =========="

grep -nEi \
'rms|rmsf|gyrate|sasa|hbond|mindist|distance|covar|anaeig|sham|cluster|trjconv|make_ndx|MMPBSA|energy|do_dssp|dssp' \
"$HOME/.bash_history"

# ------------------------------------------------------------
# 5. Recover MM/PBSA configuration
# ------------------------------------------------------------

echo "========== MM/PBSA PARAMETERS =========="

find "$BASE" -type f \
    \( -iname "*mmpbsa*.in" \
    -o -iname "*mmpbsa*.sh" \
    -o -iname "*mmpbsa*.py" \) \
    -print -exec cat {} \;

# ------------------------------------------------------------
# 6. Recover GROMACS simulation command lines
# ------------------------------------------------------------

echo "========== ORIGINAL SIMULATION LOG COMMANDS =========="

find "$BASE" -type f -name "*.log" \
    -exec grep -H -A 8 "Command line:" {} \;

# ------------------------------------------------------------
# 7. Locate index files for both complexes
# ------------------------------------------------------------

echo "========== INDEX GROUPS =========="

find "$BASE" -type f -name "*.ndx" \
    -exec grep -H '^\[' {} \;

echo "========== RECOVERY COMPLETED =========="
