onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog four_bit_adder_DF.v four_bit_adder_BH.v four_bit_adder_GL.v full_adder_GL.v lab1_ex4.v tb_lab1_ex4.v
vsim -voptargs=+acc work.tb_lab1_ex4
add wave -r sim:/tb_lab1_ex4/*
run -all
wave zoom full
