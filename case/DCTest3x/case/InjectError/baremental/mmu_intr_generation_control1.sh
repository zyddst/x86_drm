#!/bin/bash
echo "Start: MMU interrupt generation control1 test"
export REG_PHYS_BASE=0xf5000000
GCREG_MMU_AHB_CONTROL=$(printf "0x%x" $((REG_PHYS_BASE + 0x0388)))

#get registers original data
MMU_AHB_CONTROL_ORI=$(sys_space_view.rb $GCREG_MMU_AHB_CONTROL 0x4)
MMU_AHB_CONTROL_ORI=$(echo -e "$MMU_AHB_CONTROL_ORI" | awk 'NR==3')

#generate mmu interrupt
dmesg -C
SYS_SPACE_WRITE=$(sys_space_write.rb $GCREG_MMU_AHB_CONTROL 0x4 0x8000003f)
result=$(dmesg | grep "Secure reset done intr")
echo -e "$result"
if [ -n "$result" ]; then
    echo "End: MMU interrupt generation control1 test successful"
else
    echo "End: MMU interrupt generation control1 test failed"
fi

#reset registers
SYS_SPACE_WRITE=$(sys_space_write.rb $GCREG_MMU_AHB_CONTROL 0x4 $MMU_AHB_CONTROL_ORI)
