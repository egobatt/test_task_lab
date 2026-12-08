class data_comp_driver extends uvm_driver#(data_comp_item);
	`uvm_component_utils(data_comp_driver)
	virtual data_comp_if vif;
	
	function 
			new(string name, uvm_component parent); 
			super.new(name,parent); 
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if (!uvm_config_db#(virtual data_comp_if)::get(this,"","vif",vif)) `uvm_fatal("NOVIF","vif not set")
	endfunction

	task run_phase(uvm_phase phase);
		vif.drv_cb.rst_n     <= 0; 
		vif.drv_cb.valid_i   <= 0;
		vif.drv_cb.inp_a     <= 0; 
		vif.drv_cb.inp_b     <= 0;
		forever begin
			seq_item_port.get_next_item(req);
			@(vif.drv_cb);
			vif.drv_cb.rst_n   <= req.rst_n;
			vif.drv_cb.valid_i <= req.valid;
			vif.drv_cb.inp_a   <= req.a;
			vif.drv_cb.inp_b   <= req.b;
			seq_item_port.item_done();
		end
	endtask
endclass