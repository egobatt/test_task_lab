`timescale 1ns/1ps
interface data_comp_if(input logic clk);
  logic rst_n; 
  logic [9:0] inp_a; 
  logic [9:0] inp_b; 
  logic valid_i; 
  logic out_o; 
  logic valid_o;

  clocking drv_cb @(posedge clk);
    default output #1;      
    output rst_n, inp_a, inp_b, valid_i;
  endclocking

  clocking mon_cb @(posedge clk);
    default input #1step;   
    input rst_n, inp_a, inp_b, valid_i, out_o, valid_o;   
  endclocking
endinterface 