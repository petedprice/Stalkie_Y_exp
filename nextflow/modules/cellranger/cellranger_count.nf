process cellranger_count {
    cache 'lenient' 
    cpus 32
    memory '128 GB'
    time '24h'


    tag {'Cellranger_count_' + '_' + sample }

    //publishDir 'cellranger_out', mode: 'copy', overwrite: true, pattern: '*crdata'

    input:
    tuple file("cellranger_reference"), val(sample)

    output:
    tuple val(sample), file("${sample}_crdata")

    script:
    """
    #!/bin/bash
    $params.cellranger count \
	--id=$sample \
	--fastqs=${params.read_dir}/${sample} \
	--transcriptome=cellranger_reference \
	--localcores=${task.cpus} \
	--localmem=\$(( ${task.memory.giga} - 8 )) \
	--create-bam true
    
    mv $sample ${sample}_crdata

    """

}
