`timescale 1ns/1ps


module tb_top;
  import uvm_pkg::*;
  import data_comp_pkg::*;
  `include "uvm_macros.svh"

  logic clk;
  
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

    data_comp_if vif(clk);


  data_comparator DUT (
    .clk(clk),
    .rst_n(vif.rst_n),
    .inp_a_i(vif.inp_a),
    .inp_b_i(vif.inp_b),
    .valid_i(vif.valid_i),
    .out_o(vif.out_o),
    .valid_o(vif.valid_o)
  );
  
    initial begin
      uvm_config_db#(virtual data_comp_if)::set(null, "*", "vif", vif);
      run_test();
    end

    initial begin
      $dumpfile("wave.vcd"); 
      $dumpvars(0, tb_top);
    end
endmodule