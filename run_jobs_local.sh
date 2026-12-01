#!/bin/bash

cd ~/GitHub/mf-gmia-experiment/experiments/exp081
python3 -m mf_gmia.optimise --config config.yaml --get_objective_surface --parallelise_outside_python --macrorep 0 > ./data_50000_reps.txt
