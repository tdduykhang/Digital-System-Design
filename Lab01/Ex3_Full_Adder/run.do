onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog full_adder_DF.v full_adder_BH.v full_adder_GL.v full_adder_CASE.v full_adder_IF.v lab1_ex3.v tb_lab1_ex3.v
vsim -voptargs=+acc work.tb_lab1_ex3
add wave -r sim:/tb_lab1_ex3/*
run -all
wave zoom full
