echo "Start: mmu0 slave not present exception test"
ruby sys_space_write.rb 0x1056d000 1228800 0x0 > /dev/null 2>&1;
ruby sys_space_write.rb 0x10799000 1228800 0x0 > /dev/null 2>&1;
./case/InjectError/mem_rw_data 0x10001000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/frame0_overlay0_buffer.txt;
./case/InjectError/mem_rw_data 0x10241000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/frame0_overlay1_buffer.txt;
./case/InjectError/mem_rw_data 0x103d7000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/frame0_video0_buffer.txt;
./case/InjectError/mem_rw_data 0x109c5000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/page_table.txt;
./case/InjectError/mem_rw_data 0x10ec6000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/table_array.txt;

./case/InjectError/mem_rw_cmd 0xde000000 ./case/InjectError/baremental/test_dc8200_0001_mmu0_slave_not_present_exception/cmd_new.txt;
sleep 10s;

RESULT=$(sys_space_view.rb 0xde000384 0x4)
RESULT=$(echo -e "$RESULT" | awk 'NR==3')

if [ "$((RESULT))" -eq 1 ]; then
    echo "End: mmu0 slave not present exception test successful"
else
    echo "End: mmu0 slave not present exception test failed"
fi

sleep 1s;
./case/InjectError/mem_rw_data 0xde000000 0x00001900;
sleep 5s;
