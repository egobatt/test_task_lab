class data_comp_env extends uvm_env;
	`uvm_component_utils(data_comp_env)

	data_comp_agent agt; 
	data_comp_scoreboard sb; 
	data_comp_coverage cov;
	function 
		new(string name, uvm_component parent); 
		super.new(name,parent); 
	endfunction

	function 
		void build_phase(uvm_phase phase);
		super.build_phase(phase);
		agt = data_comp_agent::type_id::create("agt", this);
		sb  = data_comp_scoreboard::type_id::create("sb", this);
		cov = data_comp_coverage::type_id::create("cov", this);
	endfunction

	function void connect_phase(uvm_phase phase);
		agt.mon.ap.connect(sb.analysis_export);
		agt.mon.ap.connect(cov.analysis_export);
	endfunction
endclass