module periph_clk_mux #(
  parameter USE_SAME_CLOCK_CORE_PERIPH = 1
) (
  input  logic core_clk_i,
  input  logic periph_clk_i,
  output logic clk_o
);
  assign clk_o = USE_SAME_CLOCK_CORE_PERIPH ? core_clk_i : periph_clk_i;
endmodule
