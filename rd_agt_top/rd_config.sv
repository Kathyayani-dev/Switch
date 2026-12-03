# code for Read Agent configuration class
...
class rd_config extends uvm_object;
   `uvm_object_utils(rd_config)

  virtual switch_if #(8,16,8'd100) vif;
  uvm_active_passive_enum is_active = UVM_PASSIVE;

  function new(string name = "rd_config");
     super.new(name);
  endfunction


endclass
...
