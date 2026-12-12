# CGSB Assignment - Track B: 16S Microbiome Analysis

## Overview

This project uses Snakemake to analyse mouse gut microbiome
data and compare microbial diversity and composition between
Early and Late samples.

The dataset contains 19 samples, including 9 Early and
10 Late samples. SILVA v138.1 is used for taxonomy assignment.

## Pipeline steps

1. FastQC - Checks raw read quality.
2. Filter and trim - Removes low-quality reads.
3. Denoise - Identifies ASVs, merges paired reads and removes chimeras.
4. Taxonomy - Assigns taxonomy to ASVs using SILVA.
5. Diversity - Calculates alpha diversity, Bray-Curtis PCoA
   and genus composition.
6. MultiQC - Combines the FastQC reports.

## Requirements

- Snakemake 8 or above (version 9.27.1 used)
- Conda
- Graphviz
- PyYAML
- SLURM cluster

## How to run

Activate the environment:

```bash
conda activate snakemake
```

Run a dry run:

```bash
snakemake -n --use-conda --configfile config.yaml cluster_paths.yaml
```

Submit the pipeline with default biological parameters:

```bash
sbatch run_snakemake.sbatch cluster_paths.yaml
```

Check the job status:

```bash
squeue -u $USER
```

The original shared data paths were unavailable during my run.
Therefore, cluster_paths.yaml provides the available data and
reference paths without changing the original config.yaml.
These paths must be accessible on the cluster.

## Parameter experiments

Experiment 1: Rarefaction depth changed from 1500 to 3000.

Experiment 2: Forward-read maxEE changed from 2 to 1.

Each experiment changes only one biological parameter.

To reproduce the experiments after saving the default results:

```bash
sbatch run_snakemake.sbatch experiment1.yaml
```

Wait for the first experiment to finish and save its results
before submitting the second experiment.

```bash
sbatch run_snakemake.sbatch experiment2.yaml
```

## Main outputs

| File | Description |
|---|---|
| multiqc_report.html | Combined quality control report |
| read_tracking.tsv | Read counts during denoising and merging |
| seqtab_nochim.rds | ASV table |
| taxa.rds | Taxonomy assignments |
| alpha.tsv | Observed richness and Shannon diversity |
| alpha.pdf | Alpha diversity comparison |
| bray_pcoa.pdf | Microbial community composition comparison |
| genus_barplot.pdf | Relative abundance of genera |
| dag.pdf | Job dependency graph |
| rulegraph.pdf | Workflow rule graph |
| REPORT.md | Results and parameter analysis |
| AI_USE.md | Declaration of AI assistance |

## Saved results

- results_default/ - Default parameter results.
- results_experiment1/ - Rarefaction depth experiment.
- results_experiment2/ - Forward-read filtering experiment.

Final plots and tables are included in the repository.
Raw sequencing data and large intermediate files are excluded.

The biological interpretation and comparison of experiments
are provided in REPORT.md.
