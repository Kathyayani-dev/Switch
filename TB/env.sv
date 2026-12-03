# code for environment class
  ...
  class env extends uvm_env;
  `uvm_component_utils(env)

  env_config e_cfg;
  wr_agt_top w_top;
  rd_agt_top r_top;
  scoreboard scb;

  function new(string name = "env",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

   if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
      `uvm_fatal(get_type_name(),"FAILED")

      begin

        w_top=wr_agt_top::type_id::create("w_top",this);
        r_top=rd_agt_top::type_id::create("r_top",this);

    end

     scb=scoreboard::type_id::create("scb",this);

  endfunction

endclass
...
