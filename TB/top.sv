# code for Top module
  ...
  module top();

   import uvm_pkg::*;
   import pkg::*;
   `include "uvm_macros.svh"

  parameter ADDR_WIDTH = 8;
   parameter DATA_WIDTH = 16;
   parameter ADDR_DIV = 8'd100;

   bit clk = 0;
   always #5 clk = ~clk;

   switch_if#(ADDR_WIDTH,DATA_WIDTH,ADDR_DIV) vif(clk);

   switch#(.ADDR_WIDTH(ADDR_WIDTH),
               .DATA_WIDTH(DATA_WIDTH),
               .ADDR_DIV(ADDR_DIV)
             ) DUT(.clk(vif.clk),
                   .rst(vif.rst),
                   .vld(vif.vld),
                   .addr(vif.addr),
                   .data(vif.data),
                   .addr_a(vif.addr_a),
                   .data_a(vif.data_a),
                   .addr_b(vif.addr_b),
                   .data_b(vif.data_b)
                  );

       initial
          begin
             uvm_config_db#(virtual switch_if#(ADDR_WIDTH,DATA_WIDTH,ADDR_DIV))::set(null,"*","vif",vif);
              run_test("test");
          end

endmodule

...
