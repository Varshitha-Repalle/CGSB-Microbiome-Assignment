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

When I increased the rarefaction depth, only the diversity rule and the all rule were scheduled to run again.
The all rule was scheduled because it depends on the updated diversity outputs.

The diversity rule uses rarefaction depth to sample an equal number of reads from each sample. Changing this value affects the diversity table and plots.

FastQC, filtering, denoising, taxonomy and MultiQC did not need to run again because their parameters were unchanged.

Initially, the dry run showed 62 jobs. After including `--use-conda`, it showed only two jobs because the software environment settings matched the previous run.

I used `cluster_paths.yaml` because the original data paths were unavailable on the cluster. The original `config.yaml` was not modified.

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

From the three runs, I observed that Early samples generally had higher alpha diversity than Late samples. The PCoA plots also showed a similar separation between the two groups in all three runs.

Increasing the rarefaction depth reduced the number of samples retained, while stricter filtering reduced the number of reads and ASVs.

The Shannon diversity difference was not statistically significant in any run. The PCoA separation was visible, but no statistical test was performed for it. Relative abundance does not indicate absolute bacterial abundance.

Overall, the main biological pattern remained similar even though some numerical results changed with the parameters.
