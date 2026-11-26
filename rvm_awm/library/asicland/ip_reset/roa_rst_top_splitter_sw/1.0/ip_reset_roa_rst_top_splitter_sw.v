module ip_reset_roa_rst_top_splitter_sw (
    input  wire i_gpio0_presetn_sw,
    input  wire i_spi_dual0_presetn_sw,
    input  wire i_spi_dual0_spi_rstn_sw,
    input  wire i_timer0_presetn_sw,
    input  wire i_timer1_presetn_sw,
    input  wire i_uart0_presetn_sw,
    input  wire i_uart0_urstn_sw,
    input  wire i_wdt0_presetn_sw,
    input  wire i_wdt0_wdogresn_sw,
    input  wire i_can0_hresetn_sw,
    input  wire i_can0_resetn_sw,
    input  wire i_can0_timer_rstn_sw,
    input  wire i_sys_reset_sw,
    output wire o_gpio0_presetn_sw,
    output wire o_spi_dual0_presetn_sw,
    output wire o_spi_dual0_spi_rstn_sw,
    output wire o_timer0_presetn_sw,
    output wire o_timer1_presetn_sw,
    output wire o_uart0_presetn_sw,
    output wire o_uart0_urstn_sw,
    output wire o_wdt0_presetn_sw,
    output wire o_wdt0_wdogresn_sw,
    output wire o_can0_hresetn_sw,
    output wire o_can0_resetn_sw,
    output wire o_can0_timer_rstn_sw,
    output wire o_sys_reset_sw
);
    assign o_gpio0_presetn_sw = i_gpio0_presetn_sw;
    assign o_spi_dual0_presetn_sw = i_spi_dual0_presetn_sw;
    assign o_spi_dual0_spi_rstn_sw = i_spi_dual0_spi_rstn_sw;
    assign o_timer0_presetn_sw = i_timer0_presetn_sw;
    assign o_timer1_presetn_sw = i_timer1_presetn_sw;
    assign o_uart0_presetn_sw = i_uart0_presetn_sw;
    assign o_uart0_urstn_sw = i_uart0_urstn_sw;
    assign o_wdt0_presetn_sw = i_wdt0_presetn_sw;
    assign o_wdt0_wdogresn_sw = i_wdt0_wdogresn_sw;
    assign o_can0_hresetn_sw = i_can0_hresetn_sw;
    assign o_can0_resetn_sw = i_can0_resetn_sw;
    assign o_can0_timer_rstn_sw = i_can0_timer_rstn_sw;
    assign o_sys_reset_sw = i_sys_reset_sw;
endmodule
