class data_comp_sequencer extends uvm_sequencer#(data_comp_item);
  `uvm_component_utils(data_comp_sequencer)
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass