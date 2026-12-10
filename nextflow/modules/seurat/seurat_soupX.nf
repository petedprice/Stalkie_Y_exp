process seurat_soupX {

    cpus { 8 * task.attempt }
    errorStrategy 'retry'
    //maxRetries 6
    memory { 84.GB * task.attempt }
    
    label 'seurat'


    input: 
    tuple val(sample), file("filtered_seurat.RData"), file("${sample}_crdata"), file("${sample}_initial_QC_plots"), file("${sample}_web_summary.html")

    output:
    tuple val(sample), file("seurat_soupX.RData")

    script:
    """    
    #!/bin/bash


    Rscript ${projectDir}/Rscripts/seurat/soupX.R \
	filtered_seurat.RData \
	. \
	${task.cpus} \
	${sample}_crdata/outs/raw_feature_bc_matrix



    """

}


