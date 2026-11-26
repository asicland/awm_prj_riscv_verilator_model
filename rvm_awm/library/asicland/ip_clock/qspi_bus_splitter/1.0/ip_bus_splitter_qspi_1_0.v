module ip_clock_qspi_bus_splitter (
    input  wire i_hclk,
    output wire i_hclk_en,
    input  wire i_sclk,
    output wire i_sclk_en,
    output wire o_hclk,
    input  wire o_hclk_en,
    output wire o_sclk,
    input  wire o_sclk_en
);

    assign o_hclk    = i_hclk;
    assign o_sclk    = i_sclk;
    assign i_hclk_en = o_hclk_en;
    assign i_sclk_en = o_sclk_en;

endmodule
