# code for Transaction class
  ...
  class wr_txn extends uvm_sequence_item;
   `uvm_object_utils(wr_txn)

  function new(string name = "wr_txn");
     super.new(name);
  endfunction


endclass

...
