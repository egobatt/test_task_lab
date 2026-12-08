class data_comp_seq_reset_init extends data_comp_seq_base;
	`uvm_object_utils(data_comp_seq_reset_init)
	function new(string name = "data_comp_seq_reset_init"); super.new(name); endfunction
	task body();
		repeat (3) send(0, 0, 0, 0);
		idle(2);
	endtask
endclass