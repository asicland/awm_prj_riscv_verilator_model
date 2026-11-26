module ip_bus_combiner_spi_dual_1_0 (
    input  wire i_pclk,
    input  wire i_pclk_en,
    input  wire i_sclk,
    input  wire i_sclk_en,
    output wire o_pclk,
    output wire o_pclk_en,
    output wire o_sclk,
    output wire o_sclk_en
);

    assign o_pclk    = i_pclk;
    assign o_pclk_en = i_pclk_en;
    assign o_sclk    = i_sclk;
    assign o_sclk_en = i_sclk_en;

endmodule
