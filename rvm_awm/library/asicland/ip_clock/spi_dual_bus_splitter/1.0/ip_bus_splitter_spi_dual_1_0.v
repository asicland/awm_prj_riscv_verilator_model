module ip_clock_spi_dual_bus_splitter (
    input  wire i_pclk,
    output wire i_pclk_en,
    input  wire i_sclk,
    output wire i_sclk_en,
    output wire o_pclk,
    input  wire o_pclk_en,
    output wire o_sclk,
    input  wire o_sclk_en
);

    assign o_pclk    = i_pclk;
    assign o_sclk    = i_sclk;
    assign i_pclk_en = o_pclk_en;
    assign i_sclk_en = o_sclk_en;

endmodule