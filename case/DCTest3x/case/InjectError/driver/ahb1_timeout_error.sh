#!/bin/bash
echo "Start: AHB1 timeout test"
DCREG_FUSA_INTR_ENABLE_STATUS=$(printf "0x%x" $((REG_PHYS_BASE + 0x6D50)))
DCREG_FUSA_AHB_TIMEOUT_COUNT=$(printf "0x%x" $((REG_PHYS_BASE + 0x6C04)))

#get registers original data
NTR_ENABLE_STATUS_ORI=$(sys_space_view.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4)
NTR_ENABLE_STATUS_ORI=$(echo -e "$NTR_ENABLE_STATUS_ORI" | awk 'NR==3')
NTR_ENABLE_STATUS_ORI="${NTR_ENABLE_STATUS_ORI:12}"

AHB_TIMEOUT_COUNT_ORI=$(sys_space_view.rb $DCREG_FUSA_AHB_TIMEOUT_COUNT 0x4)
AHB_TIMEOUT_COUNT_ORI=$(echo -e "$AHB_TIMEOUT_COUNT_ORI" | awk 'NR==3')

#inject ahb timeout error
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4 0xffffffff)
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_AHB_TIMEOUT_COUNT 0x4 0x0)
dmesg -C
./vivDCTestFull -c all -f case/InjectError/driver/list_ahb1_timeout_error.txt -r 0
result=$(dmesg | grep "APB timeout error")

if [ -n "$result" ]; then
    echo "End: AHB1 timeout test successful"
else
    echo "End: AHB1 timeout test failed"
fi

#reset registers
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4 $NTR_ENABLE_STATUS_ORI)
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_AHB_TIMEOUT_COUNT 0x4 $AHB_TIMEOUT_COUNT_ORI)
