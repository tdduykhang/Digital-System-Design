onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog half_adder_DF.v half_adder_BH.v half_adder_GL.v lab1_ex2.v tb_lab1_ex2.v
vsim -voptargs=+acc work.tb_lab1_ex2
add wave -r sim:/tb_lab1_ex2/*
run -all
wave zoom full
