# code for Read Monitor class
  ...
  class rd_monitor extends uvm_monitor;
  `uvm_component_utils(rd_monitor)

  rd_config r_cfg;
  virtual switch_if #(8,16,8'd100) .MON2 vif;

  function new(string name = "rd_monitor",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
     super.build_phase(phase);
  if(!uvm_config_db#(rd_config)::get(this,"","rd_config",r_cfg))
    `uvm_fatal(get_type_name(),"FAILED")
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase (phase);
    vif=r_cfg.vif;
  endfunction

endclass

...
