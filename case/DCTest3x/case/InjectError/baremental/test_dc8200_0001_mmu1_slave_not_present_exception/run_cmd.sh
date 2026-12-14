echo "Start: mmu1 slave not present exception test"
ruby sys_space_write.rb 0x10777000 1228800 0x0 > /dev/null 2>&1;
ruby sys_space_write.rb 0x109a3000 1228800 0x0 > /dev/null 2>&1;
./case/InjectError/mem_rw_data 0x110cf000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/table_array.txt;
./case/InjectError/mem_rw_data 0x10001000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/frame0_overlay2_buffer.txt;
./case/InjectError/mem_rw_data 0x10197000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/frame0_overlay3_buffer.txt;
./case/InjectError/mem_rw_data 0x10bcf000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/page_table.txt;
./case/InjectError/mem_rw_data 0x103c3000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/frame0_video1_buffer.txt;
./case/InjectError/mem_rw_data 0x1053b000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/frame0_video1_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x10659000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/frame0_video1_buffer_vplanar.txt;
./case/InjectError/mem_rw_cmd 0xde000000 ./case/InjectError/baremental/test_dc8200_0001_mmu1_slave_not_present_exception/cmd_new.txt;
sleep 10s;

RESULT=$(sys_space_view.rb 0xde000384 0x4)
RESULT=$(echo -e "$RESULT" | awk 'NR==3')

if [ "$((RESULT))" -eq 1 ]; then
    echo "End: mmu1 slave not present exception test successful"
else
    echo "End: mmu1 slave not present exception test failed"
fi

sleep 1s;
./case/InjectError/mem_rw_data 0xde000000 0x00001900;
sleep 5s;
