module qspi_dual_aggregator (
    inout wire top_clk,
    inout wire top_cs_n,
    inout wire top_miso,
    inout wire top_mosi,
    inout wire top_hold_n,
    inout wire top_wp_n,
    inout wire clk,
    inout wire cs_n,
    inout wire miso,
    inout wire mosi,
    inout wire hold_n,
    inout wire wp_n
);

    tran u_clk (top_clk, clk);
    tran u_cs_n (top_cs_n, cs_n);
    tran u_miso (top_miso, miso);
    tran u_mosi (top_mosi, mosi);
    tran u_hold_n (top_hold_n, hold_n);
    tran u_wp_n (top_wp_n, wp_n);

endmodule
