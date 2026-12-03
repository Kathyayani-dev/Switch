# code for Test class
  ...
  class test extends uvm_test;
  `uvm_component_utils(test)

  env envh;
  env_config e_cfg;
   bit has_agent=1;
   int has_no_of_agents=1;

   wr_config w_cfg[];
   rd_config r_cfg[];

  function new(string name = "test",uvm_component parent);
     super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

   e_cfg=env_config::type_id::create("e_cfg");

    e_cfg.has_agent=has_agent;
    e_cfg.has_no_of_agents=has_no_of_agents;
    e_cfg.w_cfg=new[has_no_of_agents];
    e_cfg.r_cfg=new[has_no_of_agents];
    w_cfg=new[has_no_of_agents];
    r_cfg=new[has_no_of_agents];

   if(e_cfg.has_agent)
     begin
       w_cfg=new[has_no_of_agents];
        foreach(w_cfg[i])
         begin
           w_cfg[i]=wr_config::type_id::create($sformatf("w_cfg[%0d]",i));
           if(!uvm_config_db#(virtual switch_if #(8,16,8'd100))::get(this,"","vif",w_cfg[i].vif))
             `uvm_fatal(get_type_name(),"FAILED")

           w_cfg[i].is_active=UVM_ACTIVE;
           e_cfg.w_cfg[i]=w_cfg[i];
         end
     end

     if(e_cfg.has_agent)
     begin
       r_cfg=new[has_no_of_agents];
        foreach(r_cfg[i])
         begin
           r_cfg[i]=rd_config::type_id::create($sformatf("r_cfg[%0d]",i));
           if(!uvm_config_db#(virtual switch_if #(8,16,8'd100))::get(this,"","vif",r_cfg[i].vif))
             `uvm_fatal(get_type_name(),"FAILED")

           r_cfg[i].is_active=UVM_ACTIVE;
           e_cfg.r_cfg[i]=r_cfg[i];
         end
     end


    envh=env::type_id::create("envh",this);
     uvm_config_db#(env_config)::set(this,"*","env_config",e_cfg);

  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);
         uvm_top.print_topology();
  endfunction


endclass
...
