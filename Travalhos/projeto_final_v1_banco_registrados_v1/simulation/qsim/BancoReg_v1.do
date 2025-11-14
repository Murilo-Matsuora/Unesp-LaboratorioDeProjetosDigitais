onerror {quit -f}
vlib work
vlog -work work BancoReg_v1.vo
vlog -work work BancoReg_v1.vt
vsim -novopt -c -t 1ps -L cycloneive_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.BancoReg_v1_vlg_vec_tst
vcd file -direction BancoReg_v1.msim.vcd
vcd add -internal BancoReg_v1_vlg_vec_tst/*
vcd add -internal BancoReg_v1_vlg_vec_tst/i1/*
add wave /*
run -all
