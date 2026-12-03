# code for Test package
  ...
  package pkg;

   import uvm_pkg::*;
   `include "uvm_macros.svh"

   `include "rd_config.sv"
   `include "wr_config.sv"
   `include "env_config.sv"

    `include "seqs.sv"
    `include "seqr.sv"
    `include "driver.sv"
    `include "monitor.sv"
    `include "wr_agt.sv"
    `include "wr_agt_top.sv"

   `include "rd_monitor.sv"
    `include "rd_agt.sv"
    `include "rd_agt_top.sv"

   `include "scoreboard.sv"
   `include "env.sv"
   `include "test.sv"

 endpackage
...
