class data_comp_seq_base extends uvm_sequence#(data_comp_item);

    `uvm_object_utils(data_comp_seq_base);

    function new(string name = "data_comp_seq_item");
        super.new(name);
    endfunction

    task send(bit rst, bit vld, bit [W - 1:0] a, bit [W - 1:0] b);
        data_comp_item it = data_comp_item::type_id::create("it");
        start_item(it);
        it.rst_n    = rst;
        it.valid    = vld;
        it.a        = a;
        it.b        = b;
        finish_item(it);
    endtask 

    task  idle(int n);
        repeat (n) send(1'b1, 1'b0, $urandom, $urandom);
    endtask 
endclass 