class data_comp_seq_reset_sweep extends data_comp_seq_base;
	`uvm_object_utils(data_comp_seq_reset_sweep)
	function new(string name = "data_comp_seq_reset_sweep"); super.new(name); endfunction
	task body();
		for (int k = 0; k <= 8; k++) begin
			for (int v = 0; v <= 1; v++) begin
				send(1,1,$urandom,$urandom); idle(k);
				send(0, v, $urandom, $urandom);
				idle(DEPTH+4);
			end
		end
		for (int k = 1; k <= 9; k++) begin
			repeat (k) send(1,1,$urandom,$urandom);
			send(0,0,$urandom,$urandom);
			idle(DEPTH+4);
		end
		send(1,1,$urandom,$urandom); idle(2);
		send(0,0,0,0); send(0,0,0,0);
		send(1,1,10'd7,10'd2); idle(DEPTH+4);
	endtask
endclass