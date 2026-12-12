## Task 5: Reproducibility Probe

### Parameter modification

The parameter `diversity.rarefy_depth` was changed from 1500 to 3000 in `my_params.yaml`. All other biological parameters remained unchanged.

### Dry-run command

```bash
snakemake -n --use-conda --configfile config.yaml cluster_paths.yaml my_params.yaml
```
The original Task 5 parameter settings are preserved in
my_params_experiment1.yaml because my_params.yaml was later
updated for Experiment 2.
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


## Task 6: Biological Interpretation and Parameter Analysis

### Default results

The pipeline analysed 19 mouse gut samples, including 9 Early and 10 Late samples. A total of 91.70% of read pairs passed filtering, and the merging success rate was 93.84%. All 19 samples survived rarefaction.

A total of 218 ASVs were identified. All were assigned to a phylum, while 115 were assigned to a genus. The remaining 103 ASVs had no genus assignment, which is expected in mouse gut data. Therefore, the sanity checks passed.

Early samples showed higher median alpha diversity than Late samples. However, the Shannon p-value was 0.1128, so the difference was not statistically significant.

The PCoA plot showed clear separation between Early and Late samples. The first two axes explained 61.7% of the variation. Late samples formed a tighter cluster.

The genus barplot showed a higher proportion of unassigned reads in Late samples. Bacteroides and Alistipes were present in both groups.

Plots:
- [Alpha diversity](results_default/diversity/alpha.pdf)
- [PCoA](results_default/diversity/bray_pcoa.pdf)
- [Genus barplot](results_default/diversity/genus_barplot.pdf)

### Experiment 1: Rarefaction depth

I increased the rarefaction depth from 1500 to 3000. Only the diversity analysis needed to rerun.

Two Late samples, F3D142_S208 and F3D143_S209, were removed because they had fewer than 3000 reads after chimera removal.

The number of samples decreased from 19 to 17, while the total ASV count remained at 218. Observed richness generally increased because more reads were sampled from each retained sample.

The Shannon p-value was 0.1388, and the PCoA separation remained similar.

Plots:
- [Alpha diversity](results_experiment1/diversity/alpha.pdf)
- [PCoA](results_experiment1/diversity/bray_pcoa.pdf)
- [Genus barplot](results_experiment1/diversity/genus_barplot.pdf)

### Experiment 2: Forward-read maxEE

I reduced maxee_f from 2 to 1 and restored the rarefaction depth to 1500.

Due to stricter quality filtering, 10,801 fewer read pairs passed filtering. The filtering retention decreased from 91.70% to 84.38%, and the ASV count decreased from 218 to 208.

All 19 samples survived rarefaction, and merging success remained almost unchanged. The Shannon p-value was 0.1333, and the PCoA separation was still visible.

Plots:
- [Alpha diversity](results_experiment2/diversity/alpha.pdf)
- [PCoA](results_experiment2/diversity/bray_pcoa.pdf)
- [Genus barplot](results_experiment2/diversity/genus_barplot.pdf)

### Comparison of results

| Measurement | Default | Exp. 1 | Exp. 2 |
|---|---:|---:|---:|
| Rarefaction depth | 1500 | 3000 | 1500 |
| Forward maxEE | 2 | 2 | 1 |
| Input read pairs | 147581 | 147581 | 147581 |
| Filtered read pairs | 135328 | 135328 | 124527 |
| Filtering retention (%) | 91.70 | 91.70 | 84.38 |
| Merging success (%) | 93.84 | 93.84 | 93.86 |
| Non-chimeric reads | 119941 | 119941 | 110516 |
| ASVs before rarefaction | 218 | 218 | 208 |
| Samples retained | 19 | 17 | 19 |
| Phylum assignment (%) | 100 | 100 | 100 |
| Genus assignment (%) | 52.75 | 52.75 | 51.44 |
| Median observed richness (Early) | 90 | 98 | 88 |
| Median observed richness (Late) | 74 | 80.5 | 74.5 |
| Shannon p-value | 0.1128 | 0.1388 | 0.1333 |

### Conclusion

The main biological results remained similar across all three runs. Early samples generally showed higher alpha diversity, and the PCoA plots showed clear separation between Early and Late samples.

However, read retention, sample retention, ASV counts and exact diversity values depended on the parameters used.

The Shannon diversity difference was not statistically significant in any run. The PCoA separation was consistent but was not statistically tested. Relative abundance also does not represent absolute bacterial abundance.

Overall, the main community composition pattern was stable across the two parameter changes tested.
