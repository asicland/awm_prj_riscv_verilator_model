module ip_clock_roa_io_top_splitter (
    input  wire i_apb_ss_hclk,
    input  wire i_ahb_bus_hclk,
    input  wire i_cm3_hclk,
    input  wire i_sram0_hclk,
    input  wire i_timer0_pclk,
    input  wire i_timer1_pclk,
    input  wire i_wdt0_pclk,
    input  wire i_wdt0_wdogclk,
    input  wire i_dma0_hclk,
    input  wire i_qspi0_hclk,
    input  wire i_qspi0_sclk,
    input  wire i_gpio0_pclk,
    input  wire i_sfr0_pclk,
    input  wire i_sfr1_pclk,
    input  wire i_spi_dual0_pclk,
    input  wire i_spi_dual0_sclk,
    input  wire i_uart0_pclk,
    input  wire i_uart0_uclk,
    input  wire i_can0_clk,
    input  wire i_can0_hclk,
    input  wire i_can0_timer_hclk,
    output wire o_apb_ss_hclk,
    output wire o_ahb_bus_hclk,
    output wire o_cm3_hclk,
    output wire o_sram0_hclk,
    output wire o_timer0_pclk,
    output wire o_timer1_pclk,
    output wire o_wdt0_pclk,
    output wire o_wdt0_wdogclk,
    output wire o_dma0_hclk,
    output wire o_qspi0_hclk,
    output wire o_qspi0_sclk,
    output wire o_gpio0_pclk,
    output wire o_sfr0_pclk,
    output wire o_sfr1_pclk,
    output wire o_spi_dual0_pclk,
    output wire o_spi_dual0_sclk,
    output wire o_uart0_pclk,
    output wire o_uart0_uclk,
    output wire o_can0_clk,
    output wire o_can0_hclk,
    output wire o_can0_timer_hclk
);

    assign o_apb_ss_hclk = i_apb_ss_hclk;
    assign o_ahb_bus_hclk = i_ahb_bus_hclk;
    assign o_cm3_hclk = i_cm3_hclk;
    assign o_sram0_hclk = i_sram0_hclk;
    assign o_timer0_pclk = i_timer0_pclk;
    assign o_timer1_pclk = i_timer1_pclk;
    assign o_wdt0_pclk = i_wdt0_pclk;
    assign o_wdt0_wdogclk = i_wdt0_wdogclk;
    assign o_dma0_hclk = i_dma0_hclk;
    assign o_qspi0_hclk = i_qspi0_hclk;
    assign o_qspi0_sclk = i_qspi0_sclk;
    assign o_gpio0_pclk = i_gpio0_pclk;
    assign o_sfr0_pclk = i_sfr0_pclk;
    assign o_sfr1_pclk = i_sfr1_pclk;
    assign o_spi_dual0_pclk = i_spi_dual0_pclk;
    assign o_spi_dual0_sclk = i_spi_dual0_sclk;
    assign o_uart0_pclk = i_uart0_pclk;
    assign o_uart0_uclk = i_uart0_uclk;
    assign o_can0_clk = i_can0_clk;
    assign o_can0_hclk = i_can0_hclk;
    assign o_can0_timer_hclk = i_can0_timer_hclk;

endmodule
