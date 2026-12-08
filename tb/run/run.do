set SRC      ..                      ;
set RTL_DIR  $SRC/../rtl             ;
set COMPILE_OPTS "-sv +acc +incdir+$SRC/pkg"

set rtl   data_comparator_bug.sv     ;
set test  data_comp_smoke_test       ;

quit -sim
if {![file exists work]} {vlib work}
vlog {*}$COMPILE_OPTS $SRC/if/data_comp_if.sv $RTL_DIR/$rtl
vlog {*}$COMPILE_OPTS $SRC/pkg/data_comp_pkg.sv $SRC/top/tb_top.sv

vsim -voptargs="+acc" work.tb_top +UVM_TESTNAME=$test +UVM_NO_RELNOTES

view wave
delete wave *
add wave -divider IN
add wave /tb_top/clk
add wave /tb_top/vif/rst_n
add wave /tb_top/vif/valid_i
add wave -radix unsigned /tb_top/vif/inp_a
add wave -radix unsigned /tb_top/vif/inp_b
add wave -divider OUT
add wave /tb_top/vif/valid_o
add wave /tb_top/vif/out_o
add wave -divider DUT_INTERNAL
add wave -radix binary /tb_top/DUT/valid_pipe
run -all
