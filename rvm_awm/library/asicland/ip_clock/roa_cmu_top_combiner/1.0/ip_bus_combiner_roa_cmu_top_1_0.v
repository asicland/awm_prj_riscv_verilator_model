module ip_bus_combiner_roa_cmu_top_1_0 (
    input  wire i_sfr0_pclk,
    input  wire i_cm3_fclk,
    input  wire i_cm3_hclk,
    input  wire i_ahb_bus_hclk,
    input  wire i_apb_ss_hclk,
    input  wire i_qspi0_hclk,
    input  wire i_qspi0_sclk,
    input  wire i_sram0_hclk,
    input  wire i_dma0_hclk,
    input  wire i_can0_hclk,
    input  wire i_gpio0_pclk,
    input  wire i_gpio0_extclk,
    input  wire i_timer0_pclk,
    input  wire i_timer0_pclkg,
    input  wire i_timer0_extin,
    input  wire i_timer1_pclk,
    input  wire i_timer1_pclkg,
    input  wire i_timer1_extin,
    input  wire i_spi_dual0_pclk,
    input  wire i_spi_dual0_sclk,
    input  wire i_uart0_pclk,
    input  wire i_uart0_uclk,
    input  wire i_wdt0_pclk,
    input  wire i_wdt0_wdogclk,
    input  wire i_can0_clk,
    input  wire i_can0_timer_hclk,
    input  wire i_apb_ss_hclk_en,
    input  wire i_apb_ss_pclk_en,
    input  wire i_qspi0_hclk_en,
    input  wire i_qspi0_sclk_en,
    input  wire i_sram0_hclk_en,
    input  wire i_dma0_hclk_en,
    input  wire i_can0_hclk_en,
    input  wire i_gpio0_pclk_en,
    input  wire i_gpio0_extclk_en,
    input  wire i_timer0_pclk_en,
    input  wire i_timer0_pclkg_en,
    input  wire i_timer0_extin_en,
    input  wire i_timer1_pclk_en,
    input  wire i_timer1_pclkg_en,
    input  wire i_timer1_extin_en,
    input  wire i_spi_dual0_pclk_en,
    input  wire i_spi_dual0_sclk_en,
    input  wire i_uart0_pclk_en,
    input  wire i_uart0_uclk_en,
    input  wire i_wdt0_pclk_en,
    input  wire i_wdt0_wdogclk_en,
    input  wire i_can0_clk_en,
    input  wire i_can0_timer_hclk_en,
    output wire o_sfr0_pclk,
    output wire o_cm3_fclk,
    output wire o_cm3_hclk,
    output wire o_ahb_bus_hclk,
    output wire o_apb_ss_hclk,
    output wire o_qspi0_hclk,
    output wire o_qspi0_sclk,
    output wire o_sram0_hclk,
    output wire o_dma0_hclk,
    output wire o_can0_hclk,
    output wire o_gpio0_pclk,
    output wire o_gpio0_extclk,
    output wire o_timer0_pclk,
    output wire o_timer0_pclkg,
    output wire o_timer0_extin,
    output wire o_timer1_pclk,
    output wire o_timer1_pclkg,
    output wire o_timer1_extin,
    output wire o_spi_dual0_pclk,
    output wire o_spi_dual0_sclk,
    output wire o_uart0_pclk,
    output wire o_uart0_uclk,
    output wire o_wdt0_pclk,
    output wire o_wdt0_wdogclk,
    output wire o_can0_clk,
    output wire o_can0_timer_hclk,
    output wire o_apb_ss_hclk_en,
    output wire o_apb_ss_pclk_en,
    output wire o_qspi0_hclk_en,
    output wire o_qspi0_sclk_en,
    output wire o_sram0_hclk_en,
    output wire o_dma0_hclk_en,
    output wire o_can0_hclk_en,
    output wire o_gpio0_pclk_en,
    output wire o_gpio0_extclk_en,
    output wire o_timer0_pclk_en,
    output wire o_timer0_pclkg_en,
    output wire o_timer0_extin_en,
    output wire o_timer1_pclk_en,
    output wire o_timer1_pclkg_en,
    output wire o_timer1_extin_en,
    output wire o_spi_dual0_pclk_en,
    output wire o_spi_dual0_sclk_en,
    output wire o_uart0_pclk_en,
    output wire o_uart0_uclk_en,
    output wire o_wdt0_pclk_en,
    output wire o_wdt0_wdogclk_en,
    output wire o_can0_clk_en,
    output wire o_can0_timer_hclk_en
);
    assign o_sfr0_pclk = i_sfr0_pclk;
    assign o_cm3_fclk = i_cm3_fclk;
    assign o_cm3_hclk = i_cm3_hclk;
    assign o_ahb_bus_hclk = i_ahb_bus_hclk;
    assign o_apb_ss_hclk = i_apb_ss_hclk;
    assign o_qspi0_hclk = i_qspi0_hclk;
    assign o_qspi0_sclk = i_qspi0_sclk;
    assign o_sram0_hclk = i_sram0_hclk;
    assign o_dma0_hclk = i_dma0_hclk;
    assign o_can0_hclk = i_can0_hclk;
    assign o_gpio0_pclk = i_gpio0_pclk;
    assign o_gpio0_extclk = i_gpio0_extclk;
    assign o_timer0_pclk = i_timer0_pclk;
    assign o_timer0_pclkg = i_timer0_pclkg;
    assign o_timer0_extin = i_timer0_extin;
    assign o_timer1_pclk = i_timer1_pclk;
    assign o_timer1_pclkg = i_timer1_pclkg;
    assign o_timer1_extin = i_timer1_extin;
    assign o_spi_dual0_pclk = i_spi_dual0_pclk;
    assign o_spi_dual0_sclk = i_spi_dual0_sclk;
    assign o_uart0_pclk = i_uart0_pclk;
    assign o_uart0_uclk = i_uart0_uclk;
    assign o_wdt0_pclk = i_wdt0_pclk;
    assign o_wdt0_wdogclk = i_wdt0_wdogclk;
    assign o_can0_clk = i_can0_clk;
    assign o_can0_timer_hclk = i_can0_timer_hclk;
    assign o_apb_ss_hclk_en = i_apb_ss_hclk_en;
    assign o_apb_ss_pclk_en = i_apb_ss_pclk_en;
    assign o_qspi0_hclk_en = i_qspi0_hclk_en;
    assign o_qspi0_sclk_en = i_qspi0_sclk_en;
    assign o_sram0_hclk_en = i_sram0_hclk_en;
    assign o_dma0_hclk_en = i_dma0_hclk_en;
    assign o_can0_hclk_en = i_can0_hclk_en;
    assign o_gpio0_pclk_en = i_gpio0_pclk_en;
    assign o_gpio0_extclk_en = i_gpio0_extclk_en;
    assign o_timer0_pclk_en = i_timer0_pclk_en;
    assign o_timer0_pclkg_en = i_timer0_pclkg_en;
    assign o_timer0_extin_en = i_timer0_extin_en;
    assign o_timer1_pclk_en = i_timer1_pclk_en;
    assign o_timer1_pclkg_en = i_timer1_pclkg_en;
    assign o_timer1_extin_en = i_timer1_extin_en;
    assign o_spi_dual0_pclk_en = i_spi_dual0_pclk_en;
    assign o_spi_dual0_sclk_en = i_spi_dual0_sclk_en;
    assign o_uart0_pclk_en = i_uart0_pclk_en;
    assign o_uart0_uclk_en = i_uart0_uclk_en;
    assign o_wdt0_pclk_en = i_wdt0_pclk_en;
    assign o_wdt0_wdogclk_en = i_wdt0_wdogclk_en;
    assign o_can0_clk_en = i_can0_clk_en;
    assign o_can0_timer_hclk_en = i_can0_timer_hclk_en;
endmodule
