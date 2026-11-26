module ip_clock_qspi_bus_combiner (
    input  wire i_hclk,
    input  wire i_hclk_en,
    input  wire i_sclk,
    input  wire i_sclk_en,
    output wire o_hclk,
    output wire o_hclk_en,
    output wire o_sclk,
    output wire o_sclk_en
);

    assign o_hclk    = i_hclk;
    assign o_hclk_en = i_hclk_en;
    assign o_sclk    = i_sclk;
    assign o_sclk_en = i_sclk_en;

endmodule
