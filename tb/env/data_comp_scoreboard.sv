class   data_comp_scoreboard extends uvm_subscriber#(  data_comp_monitor_item);
	`uvm_component_utils(  data_comp_scoreboard)
	bit [DEPTH - 1:0] v, d;      
	bit seen_rst;
	int n_chk, n_resp, n_err, n_rst;
	int n_vld_err, n_dat_err;
	time first_err_t;
	function 
		new(string name, uvm_component parent); 
		super.new(name,parent); 
	endfunction

	function void write(  data_comp_monitor_item t);
		if (t.rst_n === 1'b1 && seen_rst) begin
			n_chk++;
			if (t.valid_o !== v[DEPTH - 1]) begin
				n_err++;
				`uvm_error("SB", $sformatf("valid_o mismatch: exp=%0b got=%0b (a=%0d b=%0d vin=%0b)",
																		v[DEPTH - 1], t.valid_o, t.a, t.b, t.valid_i))
				n_vld_err++; if (n_err == 1) first_err_t = $time;
			end else if (v[DEPTH - 1]) begin
				n_resp++;
				if (t.out_o !== d[DEPTH - 1]) begin
					n_err++;
					`uvm_error("SB", $sformatf("out_o mismatch: exp=%0b got=%0b", d[DEPTH - 1], t.out_o))
					n_dat_err++; if (n_err == 1) first_err_t = $time;
				end
			end
		end
		// 2) обновление модели
		if (t.rst_n === 1'b0) begin
			v = '0; d = '0; seen_rst = 1; n_rst++;
		end else if (t.rst_n === 1'b1 && seen_rst) begin
			v = {v[DEPTH - 2:0], (t.valid_i === 1'b1)};
			d = {d[DEPTH - 2:0], calc_exp(t.a, t.b)};
		end
	endfunction

	function void report_phase(uvm_phase phase);
		`uvm_info("SB_REPORT", $sformatf("checked=%0d resp=%0d valid_err=%0d data_err=%0d first@%0t", n_chk, n_resp, n_vld_err, n_dat_err, first_err_t), UVM_NONE)
	endfunction
endclass