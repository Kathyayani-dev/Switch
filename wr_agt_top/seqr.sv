# code for Write sequencer
  ...
  class wr_seqr extends uvm_sequencer;
  `uvm_component_utils(wr_seqr)

  function new(string name = "wr_seqr",uvm_component parent);
     super.new(name,parent);
  endfunction

endclass
...
