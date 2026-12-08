class data_comp_coverage extends uvm_subscriber#(data_comp_monitor_item);
	`uvm_component_utils(data_comp_coverage)

	bit [W-1:0] a, b;  
	bit c1, c2;  
	int diff;  
	int gap;  
	int idle_cnt = 100;
	bit o;  int rst_stage;  bit rst_v;
	bit [DEPTH-1:0] infl;

	covergroup cg_data;
		cp_a   : coverpoint a { bins zero={0}; bins low={[1:340]}; bins mid={[341:681]}; bins high={[682:1022]}; bins maxv={1023}; }
		cp_b   : coverpoint b { bins zero={0}; bins low={[1:340]}; bins mid={[341:681]}; bins high={[682:1022]}; bins maxv={1023}; }
		cp_rel : coverpoint diff { bins eq={0}; bins a_gt_1={1}; bins b_gt_1={-1}; bins a_gt={[2:$]}; bins a_lt={[$:-2]}; }
		cp_c1  : coverpoint c1;
		cp_c2  : coverpoint c2;
		x_cmp  : cross cp_c1, cp_c2 { ignore_bins impossible = binsof(cp_c1) intersect {0} && binsof(cp_c2) intersect {0}; }
		x_ab   : cross cp_a, cp_b;
		cp_gap : coverpoint gap { bins b2b={0}; bins g1={1}; bins g2_6={[2:6]}; bins g7p={[7:$]}; }
	endgroup

	covergroup cg_out;
		cp_val : coverpoint o;
		cp_tr  : coverpoint o { bins t00=(0=>0); bins t01=(0=>1); bins t10=(1=>0); bins t11=(1=>1); }
	endgroup

	covergroup cg_rst;
		cp_stage : coverpoint rst_stage { bins s[] = {[0:DEPTH-1]}; bins none = {DEPTH}; }
		cp_vin   : coverpoint rst_v;
		x_rst    : cross cp_stage, cp_vin;
	endgroup

	function new(string name, uvm_component parent);
		super.new(name,parent);
		cg_data = new(); cg_out = new(); cg_rst = new();
	endfunction

	function void write(data_comp_monitor_item t);
		if (t.rst_n === 1'b0) begin
			rst_stage = DEPTH;
			for (int i = 0; i < DEPTH; i++) if (infl[i]) rst_stage = i;  // самый старый запрос
			rst_v = (t.valid_i === 1'b1);
			cg_rst.sample();
			infl = '0; idle_cnt = 100;
		end else if (t.rst_n === 1'b1) begin
			if (t.valid_o === 1'b1) begin 
				o = t.out_o; cg_out.sample(); 
			end
			if (t.valid_i === 1'b1) begin
				a = t.a; b = t.b; 
				c1 = cmp1(a,b); 
				c2 = cmp2(a,b);
				diff = int'(a) - int'(b);
				gap = idle_cnt; idle_cnt = 0;
				cg_data.sample();
			end else idle_cnt++;
			infl = {infl[DEPTH-2:0], (t.valid_i === 1'b1)};
		end
	endfunction

	function void report_phase(uvm_phase phase);
		`uvm_info("COV", $sformatf("data=%.1f%% out=%.1f%% rst=%.1f%%",
			cg_data.get_inst_coverage(), cg_out.get_inst_coverage(), cg_rst.get_inst_coverage()), UVM_NONE)
	endfunction
endclass