module load Nextflow/25.10.2

nextflow run  /users/bi1pp/personal_git/Stalkie_Y_exp/nextflow/main.nf \
	--cellranger /users/bi1pp/software/cellranger-9.0.0/cellranger \
	--gff /mnt/parscratch/users/bi1pp/stalkie_y/refs/wilk_merged_v30_11_2026.gff \
	--fasta /mnt/parscratch/users/bi1pp/stalkie_y/refs/mito_wilk_y.fa \
	--mito_gtf /mnt/parscratch/users/bi1pp/stalkie_y/refs/mito.gtf \
	--metadata /users/bi1pp/personal_git/Stalkie_Y_exp/nextflow/ST_md.csv \
	--read_dir /mnt/parscratch/users/bi1pp/stalkie_y/reads \
	--cellcycle_markers \
	--mt_genes /users/bi1pp/personal_git/Stalkie_Y_exp/nextflow/data/mt_genes.txt \
	-resume
