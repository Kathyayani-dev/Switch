# code for switch interface
  ...
  interface switch_if #(parameter ADDR_WIDTH = 8,
                      parameter DATA_WIDTH = 16,
                      parameter ADDR_DIV = 8'd100
                      )(input bit clk);


    logic rst;
    logic vld;
    logic [ADDR_WIDTH-1:0] addr;
    logic [DATA_WIDTH-1:0] data;
    logic [ADDR_WIDTH-1:0] addr_a;
    logic [DATA_WIDTH-1:0] data_a;
    logic [ADDR_WIDTH-1:0] addr_b;
    logic [DATA_WIDTH-1:0] data_b;

    clocking wr_drv @(posedge clk);
       default input #1 output #1;
           output rst;
           output vld;
           output addr;
           output data;
    endclocking

     clocking wr_mon @(posedge clk);
       default input #1 output #1;
           input rst;
           input vld;
           input addr;
           input data;
    endclocking


     clocking rd_mon @(posedge clk);
       default input #1 output #1;
           input addr_a;
           input data_a;
           input addr_b;
           input data_b;
    endclocking

   modport DRV(clocking wr_drv);
   modport MON1(clocking wr_mon);
   modport MON2(clocking rd_mon);

endinterface

...
