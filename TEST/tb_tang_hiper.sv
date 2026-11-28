import tg_pkg::*;
module tb_tang_hiper;

  logic clk;
  localparam TCLK = 50ns;
  
  tangente_bus tang_bus(clk);

  tang_hiper tangente (
    .tgif(tang_bus.tg)
  );

  test_tang_hiper testTANG(
    .tgif(tang_bus.test)
  );

  initial begin
    clk = 1'b0;
    forever #(TCLK/2) clk = ~clk;
  end



endmodule
