#!/bin/bash

#SBATCH -J inventory-gmia
#SBATCH -o inventory-gmia_%A_%a.out
#SBATCH --array=0-149%20
#SBATCH -c 1
#SBATCH --ntasks=1
#SBATCH --mem-per-cpu=5GB
#SBATCH --mail-type=ALL
#SBATCH --mail-user=g.burgess1@lancaster.ac.uk

# start pyenv
source ~/start-pyenv

# move into project directory and setup environ
cd ~/mf-gmia-experiment
source .venv/bin/activate

# debuging
echo "Array task ID: '$SLURM_ARRAY_TASK_ID'"

# run
cd ~/mf-gmia-experiment/experiments/exp081
srun python -m mf_gmia.optimise --config config.yaml --optimise --parallelise_outside_python --macrorep "$SLURM_ARRAY_TASK_ID" > ./results/results_$SLURM_ARRAY_TASK_ID.txt

cd ~/mf-gmia-experiment/experiments/exp082
srun python -m mf_gmia.optimise --config config.yaml --optimise --parallelise_outside_python --macrorep "$SLURM_ARRAY_TASK_ID" > ./results/results_$SLURM_ARRAY_TASK_ID.txt
