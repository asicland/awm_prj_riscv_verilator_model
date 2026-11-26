module ip_reset_roa_rst_top_combiner_hw (
    input  wire i_cm3_poresetn_hw,
    input  wire i_cm3_sysresetn_hw,
    input  wire i_ahb_bus_hresetn_hw,
    input  wire i_apb_ss_hresetn_hw,
    input  wire i_sram0_hresetn_hw,
    input  wire i_dma0_hresetn_hw,
    input  wire i_gpio0_presetn_hw,
    input  wire i_qspi0_hresetn_hw,
    input  wire i_qspi0_spi_rstn_hw,
    input  wire i_spi_dual0_presetn_hw,
    input  wire i_spi_dual0_spi_rstn_hw,
    input  wire i_timer0_presetn_hw,
    input  wire i_timer1_presetn_hw,
    input  wire i_uart0_presetn_hw,
    input  wire i_uart0_urstn_hw,
    input  wire i_sfr0_presetn_hw,
    input  wire i_sfr1_presetn_hw,
    input  wire i_wdt0_presetn_hw,
    input  wire i_wdt0_wdogresn_hw,
    input  wire i_can0_hresetn_hw,
    input  wire i_can0_resetn_hw,
    input  wire i_can0_timer_rstn_hw,
    input  wire i_sys_reset_hw,
    output wire o_cm3_poresetn_hw,
    output wire o_cm3_sysresetn_hw,
    output wire o_ahb_bus_hresetn_hw,
    output wire o_apb_ss_hresetn_hw,
    output wire o_sram0_hresetn_hw,
    output wire o_dma0_hresetn_hw,
    output wire o_gpio0_presetn_hw,
    output wire o_qspi0_hresetn_hw,
    output wire o_qspi0_spi_rstn_hw,
    output wire o_spi_dual0_presetn_hw,
    output wire o_spi_dual0_spi_rstn_hw,
    output wire o_timer0_presetn_hw,
    output wire o_timer1_presetn_hw,
    output wire o_uart0_presetn_hw,
    output wire o_uart0_urstn_hw,
    output wire o_sfr0_presetn_hw,
    output wire o_sfr1_presetn_hw,
    output wire o_wdt0_presetn_hw,
    output wire o_wdt0_wdogresn_hw,
    output wire o_can0_hresetn_hw,
    output wire o_can0_resetn_hw,
    output wire o_can0_timer_rstn_hw,
    output wire o_sys_reset_hw
);
    assign o_cm3_poresetn_hw = i_cm3_poresetn_hw;
    assign o_cm3_sysresetn_hw = i_cm3_sysresetn_hw;
    assign o_ahb_bus_hresetn_hw = i_ahb_bus_hresetn_hw;
    assign o_apb_ss_hresetn_hw = i_apb_ss_hresetn_hw;
    assign o_sram0_hresetn_hw = i_sram0_hresetn_hw;
    assign o_dma0_hresetn_hw = i_dma0_hresetn_hw;
    assign o_gpio0_presetn_hw = i_gpio0_presetn_hw;
    assign o_qspi0_hresetn_hw = i_qspi0_hresetn_hw;
    assign o_qspi0_spi_rstn_hw = i_qspi0_spi_rstn_hw;
    assign o_spi_dual0_presetn_hw = i_spi_dual0_presetn_hw;
    assign o_spi_dual0_spi_rstn_hw = i_spi_dual0_spi_rstn_hw;
    assign o_timer0_presetn_hw = i_timer0_presetn_hw;
    assign o_timer1_presetn_hw = i_timer1_presetn_hw;
    assign o_uart0_presetn_hw = i_uart0_presetn_hw;
    assign o_uart0_urstn_hw = i_uart0_urstn_hw;
    assign o_sfr0_presetn_hw = i_sfr0_presetn_hw;
    assign o_sfr1_presetn_hw = i_sfr1_presetn_hw;
    assign o_wdt0_presetn_hw = i_wdt0_presetn_hw;
    assign o_wdt0_wdogresn_hw = i_wdt0_wdogresn_hw;
    assign o_can0_hresetn_hw = i_can0_hresetn_hw;
    assign o_can0_resetn_hw = i_can0_resetn_hw;
    assign o_can0_timer_rstn_hw = i_can0_timer_rstn_hw;
    assign o_sys_reset_hw = i_sys_reset_hw;
endmodule
