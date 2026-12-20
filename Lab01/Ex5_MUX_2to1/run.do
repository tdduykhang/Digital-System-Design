onerror {quit -code 1}
if {![file exists work]} {vlib work}
vlog mux21_DF.v mux21_BH.v mux21_GL.v lab1_ex5.v tb_lab1_ex5.v
vsim -voptargs=+acc work.tb_lab1_ex5
add wave -r sim:/tb_lab1_ex5/*
run -all
wave zoom full
