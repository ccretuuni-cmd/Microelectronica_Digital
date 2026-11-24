module tb_tang_hiper;

  logic clk;
  localparam TCLK = 50 ns;

  test_tang_hiper Test_Tg_H(

  );

  initial begin
    clk = 1'b0;
    forever #(TCLK/2) clk = ~clk;
  end



endmodule
