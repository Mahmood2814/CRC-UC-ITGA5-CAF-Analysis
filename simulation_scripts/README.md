# Molecular Dynamics Simulation Scripts

This directory documents the molecular dynamics simulation and trajectory analysis procedures for two integrin alpha-5–peptide complexes.

## Molecular Systems

| Complex | Peptide | Simulation duration |
|---|---|---|
| ITGA5–1241 | Shiva-1 | 300 ns |
| ITGA5–3736 | GA-W4 | 300 ns |

## Command Recovery

The `recover_simulation_commands.sh` script retrieves available GROMACS commands, simulation scripts, MDP parameter files, MM/PBSA configurations, simulation log commands and index group definitions from the original computational environment.

## Simulation and Analysis

- Structure preparation and topology generation
- Solvation and ion addition
- Energy minimization
- NVT and NPT equilibration
- Production molecular dynamics
- RMSD, RMSF, Rg and SASA
- Hydrogen bonds and intermolecular distances
- PCA and free-energy landscape
- MM/PBSA binding-energy estimation

The associated simulation results are provided in the molecular_dynamics directory.

The recovery script is intended to document the original computational workflow and is not a standalone simulation pipeline.
