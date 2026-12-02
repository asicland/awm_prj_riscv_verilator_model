# `apb_uart_sv`

flat component. VLNV `aignacio:ip:apb_uart_sv:1.0`. `chip` `riscv_soc` 인스턴스 `apb_uart`. 모듈 이름은 `apb_uart_sv`다.

파라미터 `APB_ADDR_WIDTH` 기본값 12. design 값은 `` `APB_ADDR_WIDTH ``, 16이다. 파라미터 `IP_ID`는 `parameterId` `IP_ID`, `resolve` `user`, `type` `longint`, 값 `0`이다.

VHDL `apb_uart` 인스턴스 `apb_uart_vhd`는 이 component가 아니다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `CLK` | in | 1 |
| `RSTN` | in | 1 |
| `PADDR` | in | `APB_ADDR_WIDTH` |
| `PWDATA` | in | 32 |
| `PWRITE` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PRDATA` | out | 32 |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `rx_i` | in | 1 |
| `tx_o` | out | 1 |
| `event_o` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r` slave이고 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`다. logical은 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1`다. `IP_ID`를 쓰지 않는다. 나머지 인덱스는 portMap에 넣지 않는다. `apb`는 `asicland:if_apb:apb4_rtl:core` slave이고 `PADDR`, `PWDATA`, `PWRITE`, `PENABLE`다. `rx`는 `wire_mosi_bit1`의 `bit0` slave다. `tx`는 같은 absDef의 `bit0` master다. `irq`는 `asicland:if_intr:uart:1.0`의 `uart0` master다. `PPROT_n`과 `PSTRB_n`은 `illegal`이라 portMap에서 뺀다. `apb`의 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `CLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `RSTN` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb4_rtl:core` | `PADDR_0`–`PADDR_9` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:core` | `PWDATA_0`–`PWDATA_9` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:core` | `PWRITE_0`–`PWRITE_9` |
| `PSEL` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSEL_1` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:core` | `PENABLE_0`–`PENABLE_9` |
| `PRDATA` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PRDATA_1` |
| `PREADY` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PREADY_1` |
| `PSLVERR` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSLVERR_1` |
| `rx_i` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `tx_o` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `event_o` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:uart:1.0` | `uart0` |

`RSTN`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `irq` portMap은 `uart0`만이다. `rx_i`와 `tx_o`는 이 버스가 아니다. `uart1`, `uart2`, `uart3`는 `required`이지만 핀이 없으므로 portMap에 넣지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `apb_uart_sv.sv`와 `ips/apb_uart/`는 넣지 않는다.

| 파일 | 역할 |
|---|---|
| `ips/apb_uart_sv/apb_uart.sv` | 이 모듈 |
| `ips/apb_uart_sv/uart_rx.sv` | `uart_rx` |
| `ips/apb_uart_sv/uart_tx.sv` | `uart_tx` |
| `ips/apb_uart_sv/uart_interrupt.sv` | `uart_interrupt` |
| `ips/apb_uart_sv/io_generic_fifo.sv` | `uart_rx_fifo_i`, `uart_tx_fifo_i` |

Makefile은 UART 파일 네 개를 직접 나열하고, FIFO는 `ips/utils/io_generic_fifo.sv`를 `utils` 검색으로 넣는다. 모듈은 같다. component fileSet에는 UART 폴더의 사본을 둔다.
