#!/bin/bash
#reset fpga
./case/InjectError/fpga_reset.sh

#run cases
./case/InjectError/driver/ahb0_timeout_error.sh
./case/InjectError/driver/axi0_timeout_error.sh

#dualOS 
./case/InjectError/driver/ahb1_timeout_error.sh
./case/InjectError/driver/axi1_timeout_error.sh

#reset fpga
./case/InjectError/fpga_reset.sh
