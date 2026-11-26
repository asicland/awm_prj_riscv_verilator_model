module ip_xclk_splitter_xclk_to_clock (
    input  wire xclk_clk0,
    input  wire xclk_clk1,
    output wire clock_clk0,
    output wire clock_clk1
);

    assign clock_clk0 = xclk_clk0;
    assign clock_clk1 = xclk_clk1;

endmodule
