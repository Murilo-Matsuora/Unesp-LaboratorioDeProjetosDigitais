onerror {quit -f}
vlib work
vlog -work work circuito_monociclo.vo
vlog -work work circuito_monociclo.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.circuito_monociclo_vlg_vec_tst
vcd file -direction circuito_monociclo.msim.vcd
vcd add -internal circuito_monociclo_vlg_vec_tst/*
vcd add -internal circuito_monociclo_vlg_vec_tst/i1/*
add wave /*
run -all
