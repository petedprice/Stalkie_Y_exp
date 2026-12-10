process gff_to_gtf {
    cpus = 1
    memory = '4 GB'
    time = '4h'
 
    label 'agat'

    input:

    output:
    file('ref.gtf')

    
    script:
    """
    #!/bin/bash
    agat_convert_sp_gff2gtf.pl --gff $params.gff -o ref.gtf
    cat $params.mito_gtf >> ref.gtf

    """
}
