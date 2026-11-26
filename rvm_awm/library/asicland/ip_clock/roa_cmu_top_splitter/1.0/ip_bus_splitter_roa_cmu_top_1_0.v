module ip_bus_splitter_roa_cmu_top_1_0 (
    input  wire i_sys_main_clk,
    input  wire i_sys_main_clk_en,
    input  wire i_sys_sync_clk,
    input  wire i_sys_sync_clk_en,
    input  wire i_cm3_fclk,
    input  wire i_cm3_fclk_en,
    input  wire i_cm3_hclk,
    input  wire i_cm3_hclk_en,
    input  wire i_ahb_bus_hclk,
    input  wire i_ahb_bus_hclk_en,
    input  wire i_apb_ss_hclk,
    input  wire i_apb_ss_hclk_en,
    input  wire i_sfr0_pclk,
    input  wire i_sfr0_pclk_en,
    input  wire i_uart0_pclk,
    input  wire i_uart0_pclk_en,
    input  wire i_uart0_uclk,
    input  wire i_uart0_uclk_en,
    input  wire i_gpio0_pclk,
    input  wire i_gpio0_pclk_en,
    input  wire i_gpio0_extclk,
    input  wire i_gpio0_extclk_en,
    input  wire i_qspi0_hclk,
    input  wire i_qspi0_hclk_en,
    input  wire i_qspi0_sclk,
    input  wire i_qspi0_sclk_en,
    input  wire i_spi_dual0_pclk,
    input  wire i_spi_dual0_pclk_en,
    input  wire i_spi_dual0_sclk,
    input  wire i_spi_dual0_sclk_en,
    input  wire i_timer0_pclk,
    input  wire i_timer0_pclk_en,
    input  wire i_timer0_pclkg,
    input  wire i_timer0_pclkg_en,
    input  wire i_timer0_extin,
    input  wire i_timer0_extin_en,
    input  wire i_dma0_hclk,
    input  wire i_dma0_hclk_en,
    input  wire i_sram0_hclk,
    input  wire i_sram0_hclk_en,
    input  wire i_wdt0_pclk,
    input  wire i_wdt0_pclk_en,
    input  wire i_wdt0_wdogclk,
    input  wire i_wdt0_wdogclk_en,
    input  wire i_can0_clk,
    input  wire i_can0_clk_en,
    input  wire i_can0_hclk,
    input  wire i_can0_hclk_en,
    input  wire i_can0_timer_hclk,
    input  wire i_can0_timer_hclk_en,
    input  wire i_sfr1_pclk,
    input  wire i_sfr1_pclk_en,
    input  wire i_uart1_pclk,
    input  wire i_uart1_pclk_en,
    input  wire i_uart1_uclk,
    input  wire i_uart1_uclk_en,
    input  wire i_gpio1_pclk,
    input  wire i_gpio1_pclk_en,
    input  wire i_gpio1_extclk,
    input  wire i_gpio1_extclk_en,
    input  wire i_qspi1_hclk,
    input  wire i_qspi1_hclk_en,
    input  wire i_qspi1_sclk,
    input  wire i_qspi1_sclk_en,
    input  wire i_spi_dual1_pclk,
    input  wire i_spi_dual1_pclk_en,
    input  wire i_spi_dual1_sclk,
    input  wire i_spi_dual1_sclk_en,
    input  wire i_timer1_pclk,
    input  wire i_timer1_pclk_en,
    input  wire i_timer1_pclkg,
    input  wire i_timer1_pclkg_en,
    input  wire i_timer1_extin,
    input  wire i_timer1_extin_en,
    input  wire i_dma1_hclk,
    input  wire i_dma1_hclk_en,
    input  wire i_sram1_hclk,
    input  wire i_sram1_hclk_en,
    input  wire i_wdt1_pclk,
    input  wire i_wdt1_pclk_en,
    input  wire i_wdt1_wdogclk,
    input  wire i_wdt1_wdogclk_en,
    input  wire i_can1_clk,
    input  wire i_can1_clk_en,
    input  wire i_can1_hclk,
    input  wire i_can1_hclk_en,
    input  wire i_can1_timer_hclk,
    input  wire i_can1_timer_hclk_en,
    input  wire i_sfr2_pclk,
    input  wire i_sfr2_pclk_en,
    input  wire i_uart2_pclk,
    input  wire i_uart2_pclk_en,
    input  wire i_uart2_uclk,
    input  wire i_uart2_uclk_en,
    input  wire i_gpio2_pclk,
    input  wire i_gpio2_pclk_en,
    input  wire i_gpio2_extclk,
    input  wire i_gpio2_extclk_en,
    input  wire i_qspi2_hclk,
    input  wire i_qspi2_hclk_en,
    input  wire i_qspi2_sclk,
    input  wire i_qspi2_sclk_en,
    input  wire i_spi_dual2_pclk,
    input  wire i_spi_dual2_pclk_en,
    input  wire i_spi_dual2_sclk,
    input  wire i_spi_dual2_sclk_en,
    input  wire i_timer2_pclk,
    input  wire i_timer2_pclk_en,
    input  wire i_timer2_pclkg,
    input  wire i_timer2_pclkg_en,
    input  wire i_timer2_extin,
    input  wire i_timer2_extin_en,
    input  wire i_dma2_hclk,
    input  wire i_dma2_hclk_en,
    input  wire i_sram2_hclk,
    input  wire i_sram2_hclk_en,
    input  wire i_wdt2_pclk,
    input  wire i_wdt2_pclk_en,
    input  wire i_wdt2_wdogclk,
    input  wire i_wdt2_wdogclk_en,
    input  wire i_can2_clk,
    input  wire i_can2_clk_en,
    input  wire i_can2_hclk,
    input  wire i_can2_hclk_en,
    input  wire i_can2_timer_hclk,
    input  wire i_can2_timer_hclk_en,
    input  wire i_apb_ss_pclk_en,
    output wire o_sys_main_clk,
    output wire o_sys_main_clk_en,
    output wire o_sys_sync_clk,
    output wire o_sys_sync_clk_en,
    output wire o_cm3_fclk,
    output wire o_cm3_fclk_en,
    output wire o_cm3_hclk,
    output wire o_cm3_hclk_en,
    output wire o_ahb_bus_hclk,
    output wire o_ahb_bus_hclk_en,
    output wire o_apb_ss_hclk,
    output wire o_apb_ss_hclk_en,
    output wire o_sfr0_pclk,
    output wire o_sfr0_pclk_en,
    output wire o_uart0_pclk,
    output wire o_uart0_pclk_en,
    output wire o_uart0_uclk,
    output wire o_uart0_uclk_en,
    output wire o_gpio0_pclk,
    output wire o_gpio0_pclk_en,
    output wire o_gpio0_extclk,
    output wire o_gpio0_extclk_en,
    output wire o_qspi0_hclk,
    output wire o_qspi0_hclk_en,
    output wire o_qspi0_sclk,
    output wire o_qspi0_sclk_en,
    output wire o_spi_dual0_pclk,
    output wire o_spi_dual0_pclk_en,
    output wire o_spi_dual0_sclk,
    output wire o_spi_dual0_sclk_en,
    output wire o_timer0_pclk,
    output wire o_timer0_pclk_en,
    output wire o_timer0_pclkg,
    output wire o_timer0_pclkg_en,
    output wire o_timer0_extin,
    output wire o_timer0_extin_en,
    output wire o_dma0_hclk,
    output wire o_dma0_hclk_en,
    output wire o_sram0_hclk,
    output wire o_sram0_hclk_en,
    output wire o_wdt0_pclk,
    output wire o_wdt0_pclk_en,
    output wire o_wdt0_wdogclk,
    output wire o_wdt0_wdogclk_en,
    output wire o_can0_clk,
    output wire o_can0_clk_en,
    output wire o_can0_hclk,
    output wire o_can0_hclk_en,
    output wire o_can0_timer_hclk,
    output wire o_can0_timer_hclk_en,
    output wire o_sfr1_pclk,
    output wire o_sfr1_pclk_en,
    output wire o_uart1_pclk,
    output wire o_uart1_pclk_en,
    output wire o_uart1_uclk,
    output wire o_uart1_uclk_en,
    output wire o_gpio1_pclk,
    output wire o_gpio1_pclk_en,
    output wire o_gpio1_extclk,
    output wire o_gpio1_extclk_en,
    output wire o_qspi1_hclk,
    output wire o_qspi1_hclk_en,
    output wire o_qspi1_sclk,
    output wire o_qspi1_sclk_en,
    output wire o_spi_dual1_pclk,
    output wire o_spi_dual1_pclk_en,
    output wire o_spi_dual1_sclk,
    output wire o_spi_dual1_sclk_en,
    output wire o_timer1_pclk,
    output wire o_timer1_pclk_en,
    output wire o_timer1_pclkg,
    output wire o_timer1_pclkg_en,
    output wire o_timer1_extin,
    output wire o_timer1_extin_en,
    output wire o_dma1_hclk,
    output wire o_dma1_hclk_en,
    output wire o_sram1_hclk,
    output wire o_sram1_hclk_en,
    output wire o_wdt1_pclk,
    output wire o_wdt1_pclk_en,
    output wire o_wdt1_wdogclk,
    output wire o_wdt1_wdogclk_en,
    output wire o_can1_clk,
    output wire o_can1_clk_en,
    output wire o_can1_hclk,
    output wire o_can1_hclk_en,
    output wire o_can1_timer_hclk,
    output wire o_can1_timer_hclk_en,
    output wire o_sfr2_pclk,
    output wire o_sfr2_pclk_en,
    output wire o_uart2_pclk,
    output wire o_uart2_pclk_en,
    output wire o_uart2_uclk,
    output wire o_uart2_uclk_en,
    output wire o_gpio2_pclk,
    output wire o_gpio2_pclk_en,
    output wire o_gpio2_extclk,
    output wire o_gpio2_extclk_en,
    output wire o_qspi2_hclk,
    output wire o_qspi2_hclk_en,
    output wire o_qspi2_sclk,
    output wire o_qspi2_sclk_en,
    output wire o_spi_dual2_pclk,
    output wire o_spi_dual2_pclk_en,
    output wire o_spi_dual2_sclk,
    output wire o_spi_dual2_sclk_en,
    output wire o_timer2_pclk,
    output wire o_timer2_pclk_en,
    output wire o_timer2_pclkg,
    output wire o_timer2_pclkg_en,
    output wire o_timer2_extin,
    output wire o_timer2_extin_en,
    output wire o_dma2_hclk,
    output wire o_dma2_hclk_en,
    output wire o_sram2_hclk,
    output wire o_sram2_hclk_en,
    output wire o_wdt2_pclk,
    output wire o_wdt2_pclk_en,
    output wire o_wdt2_wdogclk,
    output wire o_wdt2_wdogclk_en,
    output wire o_can2_clk,
    output wire o_can2_clk_en,
    output wire o_can2_hclk,
    output wire o_can2_hclk_en,
    output wire o_can2_timer_hclk,
    output wire o_can2_timer_hclk_en,
    output wire o_apb_ss_pclk_en
);
    assign o_sys_main_clk = i_sys_main_clk;
    assign o_sys_main_clk_en = i_sys_main_clk_en;
    assign o_sys_sync_clk = i_sys_sync_clk;
    assign o_sys_sync_clk_en = i_sys_sync_clk_en;
    assign o_cm3_fclk = i_cm3_fclk;
    assign o_cm3_fclk_en = i_cm3_fclk_en;
    assign o_cm3_hclk = i_cm3_hclk;
    assign o_cm3_hclk_en = i_cm3_hclk_en;
    assign o_ahb_bus_hclk = i_ahb_bus_hclk;
    assign o_ahb_bus_hclk_en = i_ahb_bus_hclk_en;
    assign o_apb_ss_hclk = i_apb_ss_hclk;
    assign o_apb_ss_hclk_en = i_apb_ss_hclk_en;
    assign o_sfr0_pclk = i_sfr0_pclk;
    assign o_sfr0_pclk_en = i_sfr0_pclk_en;
    assign o_uart0_pclk = i_uart0_pclk;
    assign o_uart0_pclk_en = i_uart0_pclk_en;
    assign o_uart0_uclk = i_uart0_uclk;
    assign o_uart0_uclk_en = i_uart0_uclk_en;
    assign o_gpio0_pclk = i_gpio0_pclk;
    assign o_gpio0_pclk_en = i_gpio0_pclk_en;
    assign o_gpio0_extclk = i_gpio0_extclk;
    assign o_gpio0_extclk_en = i_gpio0_extclk_en;
    assign o_qspi0_hclk = i_qspi0_hclk;
    assign o_qspi0_hclk_en = i_qspi0_hclk_en;
    assign o_qspi0_sclk = i_qspi0_sclk;
    assign o_qspi0_sclk_en = i_qspi0_sclk_en;
    assign o_spi_dual0_pclk = i_spi_dual0_pclk;
    assign o_spi_dual0_pclk_en = i_spi_dual0_pclk_en;
    assign o_spi_dual0_sclk = i_spi_dual0_sclk;
    assign o_spi_dual0_sclk_en = i_spi_dual0_sclk_en;
    assign o_timer0_pclk = i_timer0_pclk;
    assign o_timer0_pclk_en = i_timer0_pclk_en;
    assign o_timer0_pclkg = i_timer0_pclkg;
    assign o_timer0_pclkg_en = i_timer0_pclkg_en;
    assign o_timer0_extin = i_timer0_extin;
    assign o_timer0_extin_en = i_timer0_extin_en;
    assign o_dma0_hclk = i_dma0_hclk;
    assign o_dma0_hclk_en = i_dma0_hclk_en;
    assign o_sram0_hclk = i_sram0_hclk;
    assign o_sram0_hclk_en = i_sram0_hclk_en;
    assign o_wdt0_pclk = i_wdt0_pclk;
    assign o_wdt0_pclk_en = i_wdt0_pclk_en;
    assign o_wdt0_wdogclk = i_wdt0_wdogclk;
    assign o_wdt0_wdogclk_en = i_wdt0_wdogclk_en;
    assign o_can0_clk = i_can0_clk;
    assign o_can0_clk_en = i_can0_clk_en;
    assign o_can0_hclk = i_can0_hclk;
    assign o_can0_hclk_en = i_can0_hclk_en;
    assign o_can0_timer_hclk = i_can0_timer_hclk;
    assign o_can0_timer_hclk_en = i_can0_timer_hclk_en;
    assign o_sfr1_pclk = i_sfr1_pclk;
    assign o_sfr1_pclk_en = i_sfr1_pclk_en;
    assign o_uart1_pclk = i_uart1_pclk;
    assign o_uart1_pclk_en = i_uart1_pclk_en;
    assign o_uart1_uclk = i_uart1_uclk;
    assign o_uart1_uclk_en = i_uart1_uclk_en;
    assign o_gpio1_pclk = i_gpio1_pclk;
    assign o_gpio1_pclk_en = i_gpio1_pclk_en;
    assign o_gpio1_extclk = i_gpio1_extclk;
    assign o_gpio1_extclk_en = i_gpio1_extclk_en;
    assign o_qspi1_hclk = i_qspi1_hclk;
    assign o_qspi1_hclk_en = i_qspi1_hclk_en;
    assign o_qspi1_sclk = i_qspi1_sclk;
    assign o_qspi1_sclk_en = i_qspi1_sclk_en;
    assign o_spi_dual1_pclk = i_spi_dual1_pclk;
    assign o_spi_dual1_pclk_en = i_spi_dual1_pclk_en;
    assign o_spi_dual1_sclk = i_spi_dual1_sclk;
    assign o_spi_dual1_sclk_en = i_spi_dual1_sclk_en;
    assign o_timer1_pclk = i_timer1_pclk;
    assign o_timer1_pclk_en = i_timer1_pclk_en;
    assign o_timer1_pclkg = i_timer1_pclkg;
    assign o_timer1_pclkg_en = i_timer1_pclkg_en;
    assign o_timer1_extin = i_timer1_extin;
    assign o_timer1_extin_en = i_timer1_extin_en;
    assign o_dma1_hclk = i_dma1_hclk;
    assign o_dma1_hclk_en = i_dma1_hclk_en;
    assign o_sram1_hclk = i_sram1_hclk;
    assign o_sram1_hclk_en = i_sram1_hclk_en;
    assign o_wdt1_pclk = i_wdt1_pclk;
    assign o_wdt1_pclk_en = i_wdt1_pclk_en;
    assign o_wdt1_wdogclk = i_wdt1_wdogclk;
    assign o_wdt1_wdogclk_en = i_wdt1_wdogclk_en;
    assign o_can1_clk = i_can1_clk;
    assign o_can1_clk_en = i_can1_clk_en;
    assign o_can1_hclk = i_can1_hclk;
    assign o_can1_hclk_en = i_can1_hclk_en;
    assign o_can1_timer_hclk = i_can1_timer_hclk;
    assign o_can1_timer_hclk_en = i_can1_timer_hclk_en;
    assign o_sfr2_pclk = i_sfr2_pclk;
    assign o_sfr2_pclk_en = i_sfr2_pclk_en;
    assign o_uart2_pclk = i_uart2_pclk;
    assign o_uart2_pclk_en = i_uart2_pclk_en;
    assign o_uart2_uclk = i_uart2_uclk;
    assign o_uart2_uclk_en = i_uart2_uclk_en;
    assign o_gpio2_pclk = i_gpio2_pclk;
    assign o_gpio2_pclk_en = i_gpio2_pclk_en;
    assign o_gpio2_extclk = i_gpio2_extclk;
    assign o_gpio2_extclk_en = i_gpio2_extclk_en;
    assign o_qspi2_hclk = i_qspi2_hclk;
    assign o_qspi2_hclk_en = i_qspi2_hclk_en;
    assign o_qspi2_sclk = i_qspi2_sclk;
    assign o_qspi2_sclk_en = i_qspi2_sclk_en;
    assign o_spi_dual2_pclk = i_spi_dual2_pclk;
    assign o_spi_dual2_pclk_en = i_spi_dual2_pclk_en;
    assign o_spi_dual2_sclk = i_spi_dual2_sclk;
    assign o_spi_dual2_sclk_en = i_spi_dual2_sclk_en;
    assign o_timer2_pclk = i_timer2_pclk;
    assign o_timer2_pclk_en = i_timer2_pclk_en;
    assign o_timer2_pclkg = i_timer2_pclkg;
    assign o_timer2_pclkg_en = i_timer2_pclkg_en;
    assign o_timer2_extin = i_timer2_extin;
    assign o_timer2_extin_en = i_timer2_extin_en;
    assign o_dma2_hclk = i_dma2_hclk;
    assign o_dma2_hclk_en = i_dma2_hclk_en;
    assign o_sram2_hclk = i_sram2_hclk;
    assign o_sram2_hclk_en = i_sram2_hclk_en;
    assign o_wdt2_pclk = i_wdt2_pclk;
    assign o_wdt2_pclk_en = i_wdt2_pclk_en;
    assign o_wdt2_wdogclk = i_wdt2_wdogclk;
    assign o_wdt2_wdogclk_en = i_wdt2_wdogclk_en;
    assign o_can2_clk = i_can2_clk;
    assign o_can2_clk_en = i_can2_clk_en;
    assign o_can2_hclk = i_can2_hclk;
    assign o_can2_hclk_en = i_can2_hclk_en;
    assign o_can2_timer_hclk = i_can2_timer_hclk;
    assign o_can2_timer_hclk_en = i_can2_timer_hclk_en;
    assign o_apb_ss_pclk_en = i_apb_ss_pclk_en;
endmodule
