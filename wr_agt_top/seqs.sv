# code for Sequence class
  ...
  class wr_seqs extends uvm_sequence;
   `uvm_object_utils(wr_seqs)

  function new(string name = "wr_seqs");
     super.new(name);
  endfunction


endclass
  ...
