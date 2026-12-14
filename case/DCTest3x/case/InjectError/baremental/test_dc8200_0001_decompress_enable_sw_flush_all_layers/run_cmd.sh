echo "Start: decompress enable sw flush all layers test"
ruby sys_space_write.rb 0x1332b000 262144 0x0 > /dev/null 2>&1;
ruby sys_space_write.rb 0x1346b000 262144 0x0 > /dev/null 2>&1;
./case/InjectError/mem_rw_data 0x10000000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream0.txt;
./case/InjectError/mem_rw_data 0x10100000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream10.txt;
./case/InjectError/mem_rw_data 0x10200000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream11.txt;
./case/InjectError/mem_rw_data 0x10300000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream12.txt;
./case/InjectError/mem_rw_data 0x10400000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream16.txt;
./case/InjectError/mem_rw_data 0x10500000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream17.txt;
./case/InjectError/mem_rw_data 0x10600000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream18.txt;
./case/InjectError/mem_rw_data 0x10700000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream19.txt;
./case/InjectError/mem_rw_data 0x10800000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream1.txt;
./case/InjectError/mem_rw_data 0x10900000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream20.txt;
./case/InjectError/mem_rw_data 0x10a00000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream21.txt;
./case/InjectError/mem_rw_data 0x10b00000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream22.txt;
./case/InjectError/mem_rw_data 0x10c01000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream23.txt;
./case/InjectError/mem_rw_data 0x10d01000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream24.txt;
./case/InjectError/mem_rw_data 0x10e01000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream26.txt;
./case/InjectError/mem_rw_data 0x10f01000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream27.txt;
./case/InjectError/mem_rw_data 0x11001000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream28.txt;
./case/InjectError/mem_rw_data 0x11101000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream2.txt;
./case/InjectError/mem_rw_data 0x11201000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream3.txt;
./case/InjectError/mem_rw_data 0x11301000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream4.txt;
./case/InjectError/mem_rw_data 0x11401000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream5.txt;
./case/InjectError/mem_rw_data 0x11501000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream6.txt;
./case/InjectError/mem_rw_data 0x11602000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream7.txt;
./case/InjectError/mem_rw_data 0x11702000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_dec_tile_status_stream8.txt;
./case/InjectError/mem_rw_data 0x11802000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay0_buffer.txt;
./case/InjectError/mem_rw_data 0x1192d000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay0_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x11a37000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay0_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x11b42000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay1_buffer.txt;
./case/InjectError/mem_rw_data 0x11c82000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay1_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x11d92000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay1_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x11ea2000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay2_buffer.txt;
./case/InjectError/mem_rw_data 0x1203b000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay2_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x12161000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay2_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x12287000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay3_buffer.txt;
./case/InjectError/mem_rw_data 0x123aa000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay3_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x124b3000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay3_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x125bc000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay4_buffer.txt;
./case/InjectError/mem_rw_data 0x126e6000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay4_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x127f1000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay4_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x128fb000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay5_buffer.txt;
./case/InjectError/mem_rw_data 0x12a43000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay5_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x12b55000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_overlay5_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x12c67000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video0_buffer.txt;
./case/InjectError/mem_rw_data 0x12db9000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video0_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x12ece000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video0_buffer_vplanar.txt;
./case/InjectError/mem_rw_data 0x12fe2000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video1_buffer.txt;
./case/InjectError/mem_rw_data 0x13113000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video1_buffer_uplanar.txt;
./case/InjectError/mem_rw_data 0x1321f000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_video1_buffer_vplanar.txt;
./case/InjectError/mem_rw_cmd 0xde000000 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/cmd_new.txt;
sleep 10s;
./case/InjectError/mem_rw_data 0x1332b000 262144 > ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt;
chmod 777 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_*;
sleep 1s;
./case/InjectError/mem_rw_data 0x1346b000 262144 > ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt;
chmod 777 ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_*;

sed -i '1d' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt
sed -i 's/[^:]*: //' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt
sed -i 's/ /\n/g' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt
sed -i '/^\s*$/d' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt

sed -i '1d' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt
sed -i 's/[^:]*: //' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt
sed -i 's/ /\n/g' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt
sed -i '/^\s*$/d' ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt

if diff ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel0_gld_data_wb.txt ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_panel0_gld_data_wb.txt &> /dev/null; then
    if diff ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/res_frame0_panel1_gld_data_wb.txt ./case/InjectError/baremental/test_dc8200_0001_decompress_enable_sw_flush_all_layers/frame0_panel1_gld_data_wb.txt &> /dev/null; then
        echo "End: decompress enable sw flush all layers test successful"
    else
        echo "End: decompress enable sw flush all layers test failed"
    fi
else
    echo "End: decompress enable sw flush all layers test failed"
fi

sleep 1s;
./case/InjectError/mem_rw_data 0xde000000 0x00001900;
sleep 5s;
