folders <- c("results_default",
             "results_experiment1",
             "results_experiment2")

for (d in folders) {

    seqtab <- readRDS(
        file.path(d, "dada2/seqtab_nochim.rds")
    )

    taxa <- readRDS(
        file.path(d, "dada2/taxa.rds")
    )

    total <- ncol(seqtab)

    phylum <- sum(!is.na(taxa[, "Phylum"]))
    genus <- sum(!is.na(taxa[, "Genus"]))

    cat("\n", d, "\n")
    cat("Total ASVs:", total, "\n")
    cat("Phylum assigned:", phylum, "\n")
    cat("Phylum percentage:", round(100*phylum/total, 2), "%\n")
    cat("Genus assigned:", genus, "\n")
    cat("Genus percentage:", round(100*genus/total, 2), "%\n")
    cat("Genus unassigned:", total-genus, "\n")
}
