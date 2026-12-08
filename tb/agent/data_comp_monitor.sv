class data_comp_monitor extends uvm_monitor;
	`uvm_component_utils(data_comp_monitor)
	virtual data_comp_if vif;

	uvm_analysis_port#(data_comp_monitor_item) ap;

	function 
			new(string name, uvm_component parent); 
			super.new(name,parent); 
	endfunction

	function 
			void build_phase(uvm_phase phase);
			super.build_phase(phase);
			ap = new("ap", this);
			if (!uvm_config_db#(virtual data_comp_if)::get(this,"","vif",vif)) `uvm_fatal("NOVIF","vif not set")
	endfunction

	task run_phase(uvm_phase phase);
		forever begin
			data_comp_monitor_item t;
			@(vif.mon_cb);
			t = data_comp_monitor_item::type_id::create("t");
			t.rst_n   = vif.mon_cb.rst_n;
			t.valid_i = vif.mon_cb.valid_i;
			t.a       = vif.mon_cb.inp_a;
			t.b       = vif.mon_cb.inp_b;
			t.out_o   = vif.mon_cb.out_o;
			t.valid_o = vif.mon_cb.valid_o;
			if (t.valid_i === 1'b1 && t.rst_n === 1'b1) begin
				`uvm_info("MON_IN", $sformatf("req a=%0d b=%0d", t.a, t.b), UVM_HIGH)
			end
			if (t.valid_o === 1'b1 && t.rst_n === 1'b1) begin 
				`uvm_info("MON_OUT", $sformatf("resp out=%0b", t.out_o), UVM_HIGH)
			end
			ap.write(t);
		end
	endtask
endclass