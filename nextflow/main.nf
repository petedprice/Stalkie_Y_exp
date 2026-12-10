nextflow.enable.dsl=2

include { get_mt_genes } from './modules/ncbi/get_mt_genes.nf'

include { gff_to_gtf } from './modules/cellranger/gff_to_gtf.nf'
include { cellranger_mkref } from './modules/cellranger/cellranger_mkref.nf'
include { cellranger_count } from './modules/cellranger/cellranger_count.nf'
include { cellranger_map_class } from './modules/cellranger/cellranger_map_class.nf'

include { seurat_filter } from './modules/seurat/seurat_filter.nf'
include { seurat_soupX } from './modules/seurat/seurat_soupX.nf'
include { seurat_doublet } from './modules/seurat/seurat_doublet.nf'
include { seurat_SCT_integrate } from './modules/seurat/seurat_SCT_integrate.nf'

workflow {
    //Channels species name and reference name

    //Channels sample name and species name

    //Get's list of contig names, in:species, ref ;out:species, contig.txt
  //  mt_genes=get_mt_genes(seqs)

    //Channels sample name and species name
    samples_ch = Channel
	.fromPath(params.metadata)
	.splitCsv()
	.map {row -> tuple(row[0])}
	.view()

    //make cellranger index
    gtf_made=gff_to_gtf()
    ref_made=cellranger_mkref(gtf_made)

    //Quantifies cellranger data, in:species, species_cr_ref, sample; out: species, sample, bam, bam_index
    counted=cellranger_count(ref_made.combine(samples_ch))
    map_class=cellranger_map_class(counted)


    //READ IN CELLRANGER DATA AND FILTER SEURAT OBJECTS
    seurat_filtered=seurat_filter(counted)    
    

    //REMOVE THE SOUP 
    seurat_soupXed=seurat_soupX(seurat_filtered)


    //REMOVE DOUBLETS 
    seurat_doubleted=seurat_doublet(seurat_soupXed)

    //INTEGRATE
    //seurat_integrated=seurat_SCT_integrate(seurat_doubleted.groupTuple(by: [0,1,2]))

}



