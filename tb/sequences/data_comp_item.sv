class data_comp_item extends uvm_sequence_item;
    rand bit         rst_n;
    rand bit         valid;
    rand bit   [W - 1:0] a, b;
    rand bit         near;

    `uvm_object_utils(data_comp_item)

    constraint c_near { near dist {1:=30, 0:=70};
                        near -> b inside {a, a + 10'd1, a - 10'd1}; }
    constraint c_a    { a dist {0:=5, 1023:=5, [1:1022]:/90}; }
    constraint c_b    { !near -> b dist {0:=5, 1023:=5, [1:1022]:/90}; }
    function new(string name="data_comp_item"); super.new(name); endfunction
  endclass

  // Что реально увидел монитор за один такт
  class data_comp_monitor_item extends uvm_sequence_item;
    logic         rst_n, valid_i, out_o, valid_o;
    logic [W - 1:0]   a, b;
    `uvm_object_utils(data_comp_monitor_item)
    function new(string name="data_comp_monitor_item"); super.new(name); endfunction
  endclass