class data_comp_seq_corner extends data_comp_seq_base;
  `uvm_object_utils(data_comp_seq_corner)
  function new(string name = "data_comp_seq_corner"); super.new(name); endfunction
  task body();
    bit [W - 1:0] pa[$] = '{0,0,1023,1023,5,5,6,512,511,0,1023,1,1022};
    bit [W - 1:0] pb[$] = '{0,1023,0,1023,5,6,5,511,512,1,1022,0,1023};
      
    foreach (pa[i]) begin 
      send(1,1,pa[i],pb[i]); idle(DEPTH+3); 
      send(1,1,10'd0,   10'd500); idle(DEPTH+3);
      send(1,1,10'd0,   10'd900); idle(DEPTH+3);
      send(1,1,10'd500, 10'd0);   idle(DEPTH+3);
      send(1,1,10'd900, 10'd0);   idle(DEPTH+3);
    end
  endtask
endclass