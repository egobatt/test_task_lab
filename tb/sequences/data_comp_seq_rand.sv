class data_comp_seq_rand extends data_comp_seq_base;
  `uvm_object_utils(data_comp_seq_rand)
  int n = 300; int valid_pct = 50; int rst_pct = 0;
  function 
		new(string name = "data_comp_seq_rand"); 
		super.new(name); 
	endfunction
	task body();
		repeat (n) begin
			data_comp_item it = data_comp_item::type_id::create("it");
			start_item(it);
			if (!it.randomize() with {
						valid dist {1:=valid_pct, 0:=100-valid_pct};
						rst_n dist {0:=rst_pct,   1:=100-rst_pct}; })
				`uvm_error("RAND","randomize failed")
			finish_item(it);
		end
		idle(DEPTH+3);
	endtask
endclass
