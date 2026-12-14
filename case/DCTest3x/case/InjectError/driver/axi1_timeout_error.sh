#!/bin/bash
echo "Start: AXI1 timeout test"
DCREG_FUSA_INTR_ENABLE_STATUS=$(printf "0x%x" $((REG_PHYS_BASE + 0x6D50)))
DCREG_FUSA_AXI_TIMEOUT_COUNT=$(printf "0x%x" $((REG_PHYS_BASE + 0x6C00)))

#get registers original data
INTR_ENABLE_STATUS_ORI=$(sys_space_view.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4)
INTR_ENABLE_STATUS_ORI=$(echo -e "$INTR_ENABLE_STATUS_ORI" | awk 'NR==3')
INTR_ENABLE_STATUS_ORI="${INTR_ENABLE_STATUS_ORI:12}"

AXI_TIMEOUT_COUNT_ORI=$(sys_space_view.rb $DCREG_FUSA_AXI_TIMEOUT_COUNT 0x4)
AXI_TIMEOUT_COUNT_ORI=$(echo -e "$AXI_TIMEOUT_COUNT_ORI" | awk 'NR==3')
AXI_TIMEOUT_COUNT_ORI="${AXI_TIMEOUT_COUNT_ORI:12}"

#inject axi timeout error
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4 0xffffffff)
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_AXI_TIMEOUT_COUNT 0x4 0x0)
dmesg -C
./vivDCTestFull -c all -f case/InjectError/driver/list_axi1_timeout_error.txt -r 0
dmesg | grep "AXI timeout error"
result=$(dmesg | grep "AXI timeout error")

if [ -n "$result" ]; then
    echo "End: AXI1 timeout test successful"
else
    echo "End: AXI1 timeout test failed"
fi

#reset registers
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_INTR_ENABLE_STATUS 0x4 $INTR_ENABLE_STATUS_ORI)
SYS_SPACE_WRITE=$(sys_space_write.rb $DCREG_FUSA_AXI_TIMEOUT_COUNT 0x4 $AXI_TIMEOUT_COUNT_ORI)
