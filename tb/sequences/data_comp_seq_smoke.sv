class data_comp_seq_smoke extends data_comp_seq_base;
  `uvm_object_utils(data_comp_seq_smoke)
  function new(string name = "data_comp_seq_smoke"); super.new(name); endfunction
  task body();
    send(1,1,10'd3,10'd5); idle(12);
    send(1,1,10'd5,10'd3); idle(12);
    send(1,1,10'd5,10'd5); idle(12);
  endtask
endclass