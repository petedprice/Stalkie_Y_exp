process seurat_doublet {

    cpus { 8 * task.attempt }
    errorStrategy 'retry'
    //maxRetries 6
    memory { 84.GB * task.attempt }
    
    label 'seurat'

    publishDir 'seurat_objects', mode: 'copy', overwrite: true, pattern: '*RData'

    input: 
    tuple val(sample), file("seurat_soupX.RData")

    output:
    tuple val(sample), file("${sample}_doublet_seurat.RData")

    script:
    """    
    #!/bin/bash

    Rscript ${projectDir}/Rscripts/seurat/doublet_finder_souped.R \
	seurat_soupX.RData \
	. \
	${task.cpus} \
	TRUE \
	${projectDir}
	
    mv outdata/doublet_seurat.RData  ./${sample}_doublet_seurat.RData
    """

}


