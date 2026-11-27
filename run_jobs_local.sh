#!/bin/bash

cd ~/GitHub/mf-gmia-experiment/experiments/exp081
python3 -m mf_gmia.optimise --config config.yaml --optimise --parallelise_outside_python --macrorep 0
