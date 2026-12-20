onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog mux41_DF.v mux41_BH.v mux41_GL.v mux41_IF.v lab1_ex6.v tb_lab1_ex6.v
vsim -voptargs=+acc work.tb_lab1_ex6
add wave -r sim:/tb_lab1_ex6/*
run -all
wave zoom full
