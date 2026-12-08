package data_comp_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  localparam int W     = 10;
  localparam int DEPTH = 7;

  function automatic bit cmp1(bit [W-1:0] a, bit [W-1:0] b);
    return (a >= b);          
  endfunction

  function automatic bit cmp2(bit [W-1:0] a, bit [W-1:0] b);
    return (a <= b);         
  endfunction

  function automatic bit calc_exp(bit [W-1:0] a, bit [W-1:0] b);
    return cmp1(a, b) ^ cmp2(a, b);
  endfunction

  `include "../sequences/data_comp_item.sv"
  `include "../agent/data_comp_sequencer.sv"
  `include "../sequences/data_comp_seq_base.sv"
  `include "../sequences/data_comp_seq_reset_init.sv"
	`include "../sequences/data_comp_seq_corner.sv"
	`include "../sequences/data_comp_seq_rand.sv"
	`include "../sequences/data_comp_seq_reset_sweep.sv"
	`include "../sequences/data_comp_seq_smoke.sv"
  `include "../agent/data_comp_driver.sv"
  `include "../agent/data_comp_monitor.sv"
  `include "../agent/data_comp_agent.sv"
  `include "../env/data_comp_scoreboard.sv"
  `include "../env/data_comp_coverage.sv"
  `include "../env/data_comp_env.sv"
  `include "../tests/data_comp_base_test.sv"
  `include "../tests/data_comp_smoke_test.sv"
  
  `include "../tests/data_comp_tests.sv"

endpackage