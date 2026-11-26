module qspi_dual_splitter (
    output wire clk_in,
    input  wire clk_oe,
    input  wire clk_out,
    output wire cs_n_in,
    input  wire cs_n_oe,
    input  wire cs_n_out,
    output wire miso_in,
    input  wire miso_oe,
    input  wire miso_out,
    output wire mosi_in,
    input  wire mosi_oe,
    input  wire mosi_out,
    output wire hold_n_in,
    input  wire hold_n_oe,
    input  wire hold_n_out,
    output wire wp_n_in,
    input  wire wp_n_oe,
    input  wire wp_n_out,
    input  wire clk_ds,
    input  wire clk_pue,
    input  wire clk_pde,
    input  wire cs_n_ds,
    input  wire cs_n_pue,
    input  wire cs_n_pde,
    input  wire miso_ds,
    input  wire miso_pue,
    input  wire miso_pde,
    input  wire mosi_ds,
    input  wire mosi_pue,
    input  wire mosi_pde,
    input  wire hold_n_ds,
    input  wire hold_n_pue,
    input  wire hold_n_pde,
    input  wire wp_n_ds,
    input  wire wp_n_pue,
    input  wire wp_n_pde,
    output wire pad_clk_i,
    output wire pad_clk_oe,
    input  wire pad_clk_o,
    output wire pad_clk_ds,
    output wire pad_clk_pue,
    output wire pad_cs_n_i,
    output wire pad_cs_n_oe,
    input  wire pad_cs_n_o,
    output wire pad_cs_n_ds,
    output wire pad_cs_n_pue,
    output wire pad_miso_i,
    output wire pad_miso_oe,
    input  wire pad_miso_o,
    output wire pad_miso_ds,
    output wire pad_miso_pue,
    output wire pad_mosi_i,
    output wire pad_mosi_oe,
    input  wire pad_mosi_o,
    output wire pad_mosi_ds,
    output wire pad_mosi_pue,
    output wire pad_hold_n_i,
    output wire pad_hold_n_oe,
    input  wire pad_hold_n_o,
    output wire pad_hold_n_ds,
    output wire pad_hold_n_pue,
    output wire pad_wp_n_i,
    output wire pad_wp_n_oe,
    input  wire pad_wp_n_o,
    output wire pad_wp_n_ds,
    output wire pad_wp_n_pue
);

    assign pad_clk_i   = clk_out;
    assign pad_clk_oe  = clk_oe;
    assign clk_in      = pad_clk_o;
    assign pad_clk_ds  = clk_ds;
    assign pad_clk_pue = clk_pue;

    assign pad_cs_n_i   = cs_n_out;
    assign pad_cs_n_oe  = cs_n_oe;
    assign cs_n_in     = pad_cs_n_o;
    assign pad_cs_n_ds  = cs_n_ds;
    assign pad_cs_n_pue = cs_n_pue;

    assign pad_miso_i   = miso_out;
    assign pad_miso_oe  = miso_oe;
    assign miso_in     = pad_miso_o;
    assign pad_miso_ds  = miso_ds;
    assign pad_miso_pue = miso_pue;

    assign pad_mosi_i   = mosi_out;
    assign pad_mosi_oe  = mosi_oe;
    assign mosi_in     = pad_mosi_o;
    assign pad_mosi_ds  = mosi_ds;
    assign pad_mosi_pue = mosi_pue;

    assign pad_hold_n_i   = hold_n_out;
    assign pad_hold_n_oe  = hold_n_oe;
    assign hold_n_in = pad_hold_n_o;
    assign pad_hold_n_ds  = hold_n_ds;
    assign pad_hold_n_pue = hold_n_pue;

    assign pad_wp_n_i   = wp_n_out;
    assign pad_wp_n_oe  = wp_n_oe;
    assign wp_n_in     = pad_wp_n_o;
    assign pad_wp_n_ds  = wp_n_ds;
    assign pad_wp_n_pue = wp_n_pue;

    // *_pde is a qspi_pad input. iopad_model has no PDE pin.

endmodule
