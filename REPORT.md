## Task 5: Reproducibility Probe

### Parameter modification

The parameter `diversity.rarefy_depth` was changed from 1500 to 3000 in `my_params.yaml`. All other biological parameters remained unchanged.

### Dry-run command

```bash
snakemake -n --use-conda --configfile config.yaml cluster_paths.yaml my_params.yaml
```

### Dry-run job summary

| Rule | Count |
|---|---:|
| diversity | 1 |
| all | 1 |
| Total | 2 |

### Explanation

Increasing the rarefaction depth affects the diversity analysis because this rule uses the parameter to subsample reads to an equal sequencing depth.

The diversity rule is scheduled to regenerate the alpha diversity table, alpha diversity plot, Bray–Curtis PCoA plot and genus composition plot.

The upstream FastQC, filtering, denoising, taxonomy and MultiQC jobs do not need to rerun because their inputs and parameters remain unchanged.

The rule `all` is scheduled because it depends on the updated diversity outputs.

This demonstrates incremental execution and reproducibility in Snakemake.

The initial dry run without `--use-conda` scheduled 62 jobs due to software environment provenance differences. Including `--use-conda`, consistent with the original batch execution, isolated the parameter change and reduced the scheduled jobs to two.

The additional `cluster_paths.yaml` configuration provides the available cluster data paths without modifying the original `config.yaml`.
