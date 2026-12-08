class data_comp_smoke_test extends data_comp_base_test;

  `uvm_component_utils(data_comp_smoke_test)

  function 
    new(string name, uvm_component parent); 
    super.new(name,parent); 
  endfunction

  task body(); 
    data_comp_seq_smoke s = data_comp_seq_smoke::type_id::create("s"); 
    s.start(env.agt.sqr); 
  endtask
endclass