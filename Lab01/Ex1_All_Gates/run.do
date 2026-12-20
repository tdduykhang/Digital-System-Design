onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog allgate_DF.v allgate_BH.v allgate_GL.v lab1_ex1.v tb_lab1_ex1.v
vsim -voptargs=+acc work.tb_lab1_ex1
add wave -r sim:/tb_lab1_ex1/*
run -all
wave zoom full
