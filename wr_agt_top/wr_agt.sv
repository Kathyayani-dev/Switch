# code for write Agent class
  ...
  class wr_agt extends uvm_agent;
  `uvm_component_utils(wr_agt)

  wr_config w_cfg;
  wr_driver drvh;
  wr_monitor monh;
  wr_seqr seqrh;

  function new(string name = "wr_agt",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

  if(!uvm_config_db#(wr_config)::get(this,"","wr_config",w_cfg))
     `uvm_fatal(get_type_name(),"FAILED")

   monh=wr_monitor::type_id::create("monh",this);

   if(w_cfg.is_active==UVM_ACTIVE)
      begin
       drvh=wr_driver::type_id::create("drvh",this);
       seqrh=wr_seqr::type_id::create("seqrh",this);
       end
  endfunction

  function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
   drvh.seq_item_port.connect(seqrh.seq_item_export);
  endfunction

endclass
...
