# code for Read Transaction class
  ...
  class rd_txn extends uvm_sequence_item;
   `uvm_object_utils(rd_txn)

  function new(string name = "rd_txn");
     super.new(name);
  endfunction


endclass
...
