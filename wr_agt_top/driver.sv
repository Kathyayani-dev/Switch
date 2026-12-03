# code for Write Driver class
  ...
  class wr_driver extends uvm_driver;
  `uvm_component_utils(wr_driver)

  wr_config w_cfg;
  virtual switch_if #(8,16,8'd100) .DRV vif;

  function new(string name = "wr_driver",uvm_component parent);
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
  
