#!/bin/bash
#reset fpga
./case/InjectError/fpga_reset.sh

#run cases
./case/InjectError/baremental/mmu_intr_generation_control0.sh
./case/InjectError/baremental/decompress_sw_flush_all_layers.sh
./case/InjectError/baremental/decompress_align_64.sh
./case/InjectError/baremental/mmu0_slave_not_present_exception.sh
./case/InjectError/baremental/mmu1_slave_not_present_exception.sh

#reset fpga
./case/InjectError/fpga_reset.sh
