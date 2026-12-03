# code for write Monitor class
  ...
  class wr_monitor extends uvm_monitor;
  `uvm_component_utils(wr_monitor)

  wr_config w_cfg;
  virtual switch_if #(8,16,8'd100) .MON1 vif;

  function new(string name = "wr_monitor",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
     super.build_phase(phase);
  if(!uvm_config_db#(wr_config)::get(this,"","wr_config",w_cfg))
    `uvm_fatal(get_type_name(),"FAILED")
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase (phase);
    vif=w_cfg.vif;
  endfunction

endclass

...
