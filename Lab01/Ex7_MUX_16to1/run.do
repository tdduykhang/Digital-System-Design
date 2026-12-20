onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog mux41_GL.v mux161_GL.v lab1_ex7.v tb_lab1_ex7.v
vsim -voptargs=+acc work.tb_lab1_ex7
add wave -r sim:/tb_lab1_ex7/*
run -all
wave zoom full
