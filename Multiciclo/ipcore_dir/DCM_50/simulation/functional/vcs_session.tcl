gui_open_window Wave
gui_sg_create DCM_50_group
gui_list_add_group -id Wave.1 {DCM_50_group}
gui_sg_addsignal -group DCM_50_group {DCM_50_tb.test_phase}
gui_set_radix -radix {ascii} -signals {DCM_50_tb.test_phase}
gui_sg_addsignal -group DCM_50_group {{Input_clocks}} -divider
gui_sg_addsignal -group DCM_50_group {DCM_50_tb.CLK_IN1}
gui_sg_addsignal -group DCM_50_group {{Output_clocks}} -divider
gui_sg_addsignal -group DCM_50_group {DCM_50_tb.dut.clk}
gui_list_expand -id Wave.1 DCM_50_tb.dut.clk
gui_sg_addsignal -group DCM_50_group {{Counters}} -divider
gui_sg_addsignal -group DCM_50_group {DCM_50_tb.COUNT}
gui_sg_addsignal -group DCM_50_group {DCM_50_tb.dut.counter}
gui_list_expand -id Wave.1 DCM_50_tb.dut.counter
gui_zoom -window Wave.1 -full
