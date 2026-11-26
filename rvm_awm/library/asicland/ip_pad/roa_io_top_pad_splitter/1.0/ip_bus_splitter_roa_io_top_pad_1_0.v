module ip_pad_roa_io_top_pad_splitter (
    input  wire i_ext_rstn_O,
    input  wire i_ext_rstn_DS,
    input  wire i_ext_rstn_PUE,
    input  wire i_sw_dbg_clk_O,
    input  wire i_sw_dbg_clk_DS,
    input  wire i_sw_dbg_clk_PUE,
    input  wire i_boot_mode_O,
    input  wire i_boot_mode_DS,
    input  wire i_boot_mode_PUE,
    input  wire i_can0_rxd_O,
    input  wire i_can0_rxd_DS,
    input  wire i_can0_rxd_PUE,
    input  wire i_uart0_sin_O,
    input  wire i_uart0_sin_DS,
    input  wire i_uart0_sin_PUE,
    input  wire i_can0_txd_I,
    input  wire i_can0_txd_DS,
    input  wire i_can0_txd_PUE,
    input  wire i_can0_stby_I,
    input  wire i_can0_stby_DS,
    input  wire i_can0_stby_PUE,
    input  wire i_uart0_sout_I,
    input  wire i_uart0_sout_DS,
    input  wire i_uart0_sout_PUE,
    input  wire i_sw_dbg_io_I,
    input  wire i_sw_dbg_io_OE,
    input  wire i_sw_dbg_io_O,
    input  wire i_sw_dbg_io_DS,
    input  wire i_sw_dbg_io_PUE,
    input  wire i_gpio0_0_I,
    input  wire i_gpio0_0_OE,
    input  wire i_gpio0_0_O,
    input  wire i_gpio0_0_DS,
    input  wire i_gpio0_0_PUE,
    input  wire i_gpio0_1_I,
    input  wire i_gpio0_1_OE,
    input  wire i_gpio0_1_O,
    input  wire i_gpio0_1_DS,
    input  wire i_gpio0_1_PUE,
    input  wire i_gpio0_2_I,
    input  wire i_gpio0_2_OE,
    input  wire i_gpio0_2_O,
    input  wire i_gpio0_2_DS,
    input  wire i_gpio0_2_PUE,
    input  wire i_qspi0_clk_I,
    input  wire i_qspi0_clk_OE,
    input  wire i_clk_in,
    input  wire i_qspi0_clk_DS,
    input  wire i_qspi0_clk_PUE,
    input  wire i_qspi0_clk_PDE,
    input  wire i_qspi0_cs_n_I,
    input  wire i_qspi0_cs_n_OE,
    input  wire i_cs_n_in,
    input  wire i_qspi0_cs_n_DS,
    input  wire i_qspi0_cs_n_PUE,
    input  wire i_qspi0_cs_n_PDE,
    input  wire i_qspi0_miso_I,
    input  wire i_qspi0_miso_OE,
    input  wire i_miso_in,
    input  wire i_qspi0_miso_DS,
    input  wire i_qspi0_miso_PUE,
    input  wire i_qspi0_miso_PDE,
    input  wire i_qspi0_mosi_I,
    input  wire i_qspi0_mosi_OE,
    input  wire i_mosi_in,
    input  wire i_qspi0_mosi_DS,
    input  wire i_qspi0_mosi_PUE,
    input  wire i_qspi0_mosi_PDE,
    input  wire i_qspi0_hold_n_I,
    input  wire i_qspi0_hold_n_OE,
    input  wire i_hold_n_in,
    input  wire i_qspi0_hold_n_DS,
    input  wire i_qspi0_hold_n_PUE,
    input  wire i_qspi0_hold_n_PDE,
    input  wire i_qspi0_wp_n_I,
    input  wire i_qspi0_wp_n_OE,
    input  wire i_wp_n_in,
    input  wire i_qspi0_wp_n_DS,
    input  wire i_qspi0_wp_n_PUE,
    input  wire i_qspi0_wp_n_PDE,
    output wire o_ext_rstn_O,
    output wire o_ext_rstn_DS,
    output wire o_ext_rstn_PUE,
    output wire o_sw_dbg_clk_O,
    output wire o_sw_dbg_clk_DS,
    output wire o_sw_dbg_clk_PUE,
    output wire o_boot_mode_O,
    output wire o_boot_mode_DS,
    output wire o_boot_mode_PUE,
    output wire o_can0_rxd_O,
    output wire o_can0_rxd_DS,
    output wire o_can0_rxd_PUE,
    output wire o_uart0_sin_O,
    output wire o_uart0_sin_DS,
    output wire o_uart0_sin_PUE,
    output wire o_can0_txd_I,
    output wire o_can0_txd_DS,
    output wire o_can0_txd_PUE,
    output wire o_can0_stby_I,
    output wire o_can0_stby_DS,
    output wire o_can0_stby_PUE,
    output wire o_uart0_sout_I,
    output wire o_uart0_sout_DS,
    output wire o_uart0_sout_PUE,
    output wire o_sw_dbg_io_I,
    output wire o_sw_dbg_io_OE,
    output wire o_sw_dbg_io_O,
    output wire o_sw_dbg_io_DS,
    output wire o_sw_dbg_io_PUE,
    output wire o_gpio0_0_I,
    output wire o_gpio0_0_OE,
    output wire o_gpio0_0_O,
    output wire o_gpio0_0_DS,
    output wire o_gpio0_0_PUE,
    output wire o_gpio0_1_I,
    output wire o_gpio0_1_OE,
    output wire o_gpio0_1_O,
    output wire o_gpio0_1_DS,
    output wire o_gpio0_1_PUE,
    output wire o_gpio0_2_I,
    output wire o_gpio0_2_OE,
    output wire o_gpio0_2_O,
    output wire o_gpio0_2_DS,
    output wire o_gpio0_2_PUE,
    output wire o_clk_out,
    output wire o_clk_oe,
    output wire o_qspi0_clk_O,
    output wire o_clk_ds,
    output wire o_clk_pue,
    output wire o_clk_pde,
    output wire o_cs_n_out,
    output wire o_cs_n_oe,
    output wire o_qspi0_cs_n_O,
    output wire o_cs_n_ds,
    output wire o_cs_n_pue,
    output wire o_cs_n_pde,
    output wire o_miso_out,
    output wire o_miso_oe,
    output wire o_qspi0_miso_O,
    output wire o_miso_ds,
    output wire o_miso_pue,
    output wire o_miso_pde,
    output wire o_mosi_out,
    output wire o_mosi_oe,
    output wire o_qspi0_mosi_O,
    output wire o_mosi_ds,
    output wire o_mosi_pue,
    output wire o_mosi_pde,
    output wire o_hold_n_out,
    output wire o_hold_n_oe,
    output wire o_qspi0_hold_n_O,
    output wire o_hold_n_ds,
    output wire o_hold_n_pue,
    output wire o_hold_n_pde,
    output wire o_wp_n_out,
    output wire o_wp_n_oe,
    output wire o_qspi0_wp_n_O,
    output wire o_wp_n_ds,
    output wire o_wp_n_pue,
    output wire o_wp_n_pde
);

    assign o_ext_rstn_O = i_ext_rstn_O;
    assign o_ext_rstn_DS = i_ext_rstn_DS;
    assign o_ext_rstn_PUE = i_ext_rstn_PUE;
    assign o_sw_dbg_clk_O = i_sw_dbg_clk_O;
    assign o_sw_dbg_clk_DS = i_sw_dbg_clk_DS;
    assign o_sw_dbg_clk_PUE = i_sw_dbg_clk_PUE;
    assign o_boot_mode_O = i_boot_mode_O;
    assign o_boot_mode_DS = i_boot_mode_DS;
    assign o_boot_mode_PUE = i_boot_mode_PUE;
    assign o_can0_rxd_O = i_can0_rxd_O;
    assign o_can0_rxd_DS = i_can0_rxd_DS;
    assign o_can0_rxd_PUE = i_can0_rxd_PUE;
    assign o_uart0_sin_O = i_uart0_sin_O;
    assign o_uart0_sin_DS = i_uart0_sin_DS;
    assign o_uart0_sin_PUE = i_uart0_sin_PUE;
    assign o_can0_txd_I = i_can0_txd_I;
    assign o_can0_txd_DS = i_can0_txd_DS;
    assign o_can0_txd_PUE = i_can0_txd_PUE;
    assign o_can0_stby_I = i_can0_stby_I;
    assign o_can0_stby_DS = i_can0_stby_DS;
    assign o_can0_stby_PUE = i_can0_stby_PUE;
    assign o_uart0_sout_I = i_uart0_sout_I;
    assign o_uart0_sout_DS = i_uart0_sout_DS;
    assign o_uart0_sout_PUE = i_uart0_sout_PUE;
    assign o_sw_dbg_io_I = i_sw_dbg_io_I;
    assign o_sw_dbg_io_OE = i_sw_dbg_io_OE;
    assign o_sw_dbg_io_O = i_sw_dbg_io_O;
    assign o_sw_dbg_io_DS = i_sw_dbg_io_DS;
    assign o_sw_dbg_io_PUE = i_sw_dbg_io_PUE;
    assign o_gpio0_0_I = i_gpio0_0_I;
    assign o_gpio0_0_OE = i_gpio0_0_OE;
    assign o_gpio0_0_O = i_gpio0_0_O;
    assign o_gpio0_0_DS = i_gpio0_0_DS;
    assign o_gpio0_0_PUE = i_gpio0_0_PUE;
    assign o_gpio0_1_I = i_gpio0_1_I;
    assign o_gpio0_1_OE = i_gpio0_1_OE;
    assign o_gpio0_1_O = i_gpio0_1_O;
    assign o_gpio0_1_DS = i_gpio0_1_DS;
    assign o_gpio0_1_PUE = i_gpio0_1_PUE;
    assign o_gpio0_2_I = i_gpio0_2_I;
    assign o_gpio0_2_OE = i_gpio0_2_OE;
    assign o_gpio0_2_O = i_gpio0_2_O;
    assign o_gpio0_2_DS = i_gpio0_2_DS;
    assign o_gpio0_2_PUE = i_gpio0_2_PUE;
    assign o_clk_out = i_qspi0_clk_I;
    assign o_clk_oe = i_qspi0_clk_OE;
    assign o_qspi0_clk_O = i_clk_in;
    assign o_clk_ds = i_qspi0_clk_DS;
    assign o_clk_pue = i_qspi0_clk_PUE;
    assign o_clk_pde = i_qspi0_clk_PDE;
    assign o_cs_n_out = i_qspi0_cs_n_I;
    assign o_cs_n_oe = i_qspi0_cs_n_OE;
    assign o_qspi0_cs_n_O = i_cs_n_in;
    assign o_cs_n_ds = i_qspi0_cs_n_DS;
    assign o_cs_n_pue = i_qspi0_cs_n_PUE;
    assign o_cs_n_pde = i_qspi0_cs_n_PDE;
    assign o_miso_out = i_qspi0_miso_I;
    assign o_miso_oe = i_qspi0_miso_OE;
    assign o_qspi0_miso_O = i_miso_in;
    assign o_miso_ds = i_qspi0_miso_DS;
    assign o_miso_pue = i_qspi0_miso_PUE;
    assign o_miso_pde = i_qspi0_miso_PDE;
    assign o_mosi_out = i_qspi0_mosi_I;
    assign o_mosi_oe = i_qspi0_mosi_OE;
    assign o_qspi0_mosi_O = i_mosi_in;
    assign o_mosi_ds = i_qspi0_mosi_DS;
    assign o_mosi_pue = i_qspi0_mosi_PUE;
    assign o_mosi_pde = i_qspi0_mosi_PDE;
    assign o_hold_n_out = i_qspi0_hold_n_I;
    assign o_hold_n_oe = i_qspi0_hold_n_OE;
    assign o_qspi0_hold_n_O = i_hold_n_in;
    assign o_hold_n_ds = i_qspi0_hold_n_DS;
    assign o_hold_n_pue = i_qspi0_hold_n_PUE;
    assign o_hold_n_pde = i_qspi0_hold_n_PDE;
    assign o_wp_n_out = i_qspi0_wp_n_I;
    assign o_wp_n_oe = i_qspi0_wp_n_OE;
    assign o_qspi0_wp_n_O = i_wp_n_in;
    assign o_wp_n_ds = i_qspi0_wp_n_DS;
    assign o_wp_n_pue = i_qspi0_wp_n_PUE;
    assign o_wp_n_pde = i_qspi0_wp_n_PDE;

endmodule
