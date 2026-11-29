# Rule to align reads using kb count.
rule align_kb:
    input:
        index = "resources/ref_index/index.idx",
        t2g = "resources/ref_index/t2g.txt",
        read1 = INDIR + "/{genotype}/{biosample}/{run}/{run}_2.fastq.gz",
        read2 = INDIR + "/{genotype}/{biosample}/{run}/{run}_3.fastq.gz"
    output:
        OUTDIR + "/{genotype}/{biosample}/{run}/counts_unfiltered/adata.h5ad",
        OUTDIR + "/{genotype}/{biosample}/{run}/counts_unfiltered/cells_x_genes.mtx",
        OUTDIR + "/{genotype}/{biosample}/{run}/counts_unfiltered/cells_x_genes.genes.names.txt",
        OUTDIR + "/{genotype}/{biosample}/{run}/counts_unfiltered/cells_x_genes.barcodes.txt"
    params:
        outdir = OUTDIR + "/{genotype}/{biosample}/{run}"
    conda:
        "../envs/align-kb.yaml"
    shell:
        "kb count -i {input.index} -g {input.t2g} -o {params.outdir} -x 10xv3 --filter bustools  \
        --h5ad -t 2 {input.read1} {input.read2}"
