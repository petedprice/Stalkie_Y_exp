process cellranger_mkref {

    cpus 16
    memory '256 GB'
    time '4h'

    input:
    file('ref.gtf')

    output:
    file("cellranger_reference")
    
    script:
    """
    #!/bin/bash

    $params.cellranger telemetry disable 

    $params.cellranger mkgtf \
	ref.gtf \
	cr.gtf

    $params.cellranger mkref \
	--genome=cellranger_reference \
	--fasta=$params.fasta \
        --genes=cr.gtf

    """
}

