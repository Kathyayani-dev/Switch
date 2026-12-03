# code for Read Agent Top class
  ...
  class rd_agt_top extends uvm_env;
  `uvm_component_utils(rd_agt_top)

  env_config e_cfg;
  rd_agt r_agt[];
  rd_config r_cfg;

  function new(string name = "rd_agt_top",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
      super.build_phase(phase);
    if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
      `uvm_fatal(get_type_name(),"FAILED")



      r_agt=new[e_cfg.has_agent];
      foreach(r_agt[i])
      begin
      r_agt[i]=rd_agt::type_id::create($sformatf("r_agt[%0d]",i),this);
      uvm_config_db#(rd_config)::set(this,$sformatf("r_agt[%0d]*",i),"rd_config",e_cfg.r_cfg[i]);
      end
  endfunction

endclass
...
