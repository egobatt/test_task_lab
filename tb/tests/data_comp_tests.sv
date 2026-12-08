 class data_comp_corner_test extends data_comp_base_test;
  `uvm_component_utils(data_comp_corner_test)
  function 
    new(string name, uvm_component parent); 
    super.new(name,parent); 
  endfunction

  task body(); 
    data_comp_seq_corner s = data_comp_seq_corner::type_id::create("s"); 
    s.start(env.agt.sqr); 
  endtask
endclass

 class data_comp_random_test extends data_comp_base_test;   // паузы разной плотности
  `uvm_component_utils(data_comp_random_test)
  function 
  new(string name, uvm_component parent); 
  super.new(name,parent); 
  endfunction

  task body();
  data_comp_seq_rand s = data_comp_seq_rand::type_id::create("s");
  s.n = 500; s.valid_pct = 30; 
  s.start(env.agt.sqr);
  endtask
endclass

class data_comp_b2b_test extends data_comp_base_test;    // valid_i=1 каждый такт
  `uvm_component_utils(data_comp_b2b_test)
  function 
  new(string name, uvm_component parent); 
  super.new(name,parent); 
  endfunction

  task body();
  data_comp_seq_rand s = data_comp_seq_rand::type_id::create("s");
  s.n = 500; s.valid_pct = 100; s.start(env.agt.sqr);
  endtask
endclass

class data_comp_reset_test extends data_comp_base_test;  // направленный sweep reset
  `uvm_component_utils(data_comp_reset_test)
  function 
  new(string name, uvm_component parent); 
  super.new(name,parent); 
  endfunction

  task body(); 
  data_comp_seq_reset_sweep s = data_comp_seq_reset_sweep::type_id::create("s"); 
  s.start(env.agt.sqr); 
  endtask
endclass

class data_comp_reset_rand_test extends data_comp_base_test;   // случайные reset в потоке
  `uvm_component_utils(data_comp_reset_rand_test)
  function 
  new(string name, uvm_component parent); 
  super.new(name,parent); 
  endfunction

  task body();
  data_comp_seq_rand s = data_comp_seq_rand::type_id::create("s");
  s.n = 1000; s.valid_pct = 70; 
  s.rst_pct = 4; s.start(env.agt.sqr);
  endtask
endclass