variants <- readRDS(snakemake@input[[1]])
snp_ids <- as.integer(variants$id)
if (!length(snp_ids) || anyNA(snp_ids)) {
    stop("Expected a nonempty table of GDS variant IDs for LD pruning.")
}
saveRDS(snp_ids, snakemake@output[[1]])
