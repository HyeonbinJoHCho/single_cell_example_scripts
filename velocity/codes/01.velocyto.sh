#!/bin/bash
#SBATCH -J velocyto_example
#SBATCH -p cpu
#SBATCH -o ./%x_%j.out
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=64G


ml purge

CONDA_PATH=/data1/software/anaconda3
ENV_PATH=/data1/hyunbin/HPC_conda/velocyto_10x_tutorial
source "$CONDA_PATH/bin/activate" "$ENV_PATH"

VELOCYTO_BIN="${ENV_PATH}/bin/velocyto"
ANNOTATION_GTF="/data1/software/cellranger-7.0.0/references/refdata-gex-GRCh38-2020-A/genes/genes.gtf"
BAM="/data1/singlecell_study/velocity/data/example_cellranger/sc5p_v2_hs_B_1k_multi_5gex_b_sc5p_v2_hs_B_1k_multi_5gex_b_count_sample_alignments.bam"
OUTDIR="/data1/singlecell_study/velocity/data/example_cellranger/velocyto"

mkdir -p "${OUTDIR}"

echo "[run] cpus=${SLURM_CPUS_PER_TASK}"
"${VELOCYTO_BIN}" run \
    -o "${OUTDIR}" \
    -e example_sc5p \
    -@ "${SLURM_CPUS_PER_TASK}" \
    "${BAM}" \
    "${ANNOTATION_GTF}"

echo "[done] exit $?"
