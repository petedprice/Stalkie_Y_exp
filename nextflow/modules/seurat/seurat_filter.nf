process seurat_filter {

    label 'seurat'

    cpus { 8 * task.attempt }
    errorStrategy 'retry'
    maxRetries 6
    memory { 96.GB * task.attempt }

    publishDir 'cellranger_htmls', mode: 'copy', overwrite: true, pattern: '*html'

    input: 
    tuple val(sample), file("${sample}_crdata")

    output:
    tuple val(sample), file("filtered_seurat.RData"), file("${sample}_crdata"), file("${sample}_initial_QC_plots"), file("${sample}_web_summary.html")

    
    script:
    """
    #!/bin/bash

    Rscript ${projectDir}/Rscripts/seurat/seurat_filter.R \
	 ${projectDir} \
	 ${sample}_crdata/outs/filtered_feature_bc_matrix \
	 . \
	$params.mt_genes \
	200 \
	0.2 \
	0 \
	$sample
    

    mv plots ${sample}_initial_QC_plots
    mv outdata/filtered_seurat.RData .
    cp ${sample}_crdata/outs/web_summary.html ${sample}_web_summary.html



    """
}


