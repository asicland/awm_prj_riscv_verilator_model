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

클록과 리셋은 slave다. APB는 busDef `asicland:if_apb:apb:1.0`이다. `if_apb_w`는 `absDef aignacio:riscv_soc:ahb_to_apb:if_apb_w` slave이고 `PWRITE`/`PWDATA`/`PENABLE`/`PADDR`를 `apb3_00_PWRITE`/`apb3_00_PWDATA`/`apb3_00_PENABLE`/`apb3_00_PADDR`에 매핑한다. `if_apb_r`는 `absDef aignacio:riscv_soc:apb_bus:if_apb_r` slave이고 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`를 `apb3_00_PSEL`/`apb3_00_PRDATA`/`apb3_00_PREADY`/`apb3_00_PSLVERR`에 매핑한다. `IP_ID == n` 다중 매핑은 쓰지 않는다. `PPROT`와 `PSTRB`는 이 인터페이스에 없다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다. `memoryMapRef` `mem`은 `if_apb_w`에 둔다. `rx`는 `wire_mosi_bit1`의 `bit0` slave다. `tx`는 같은 absDef의 `bit0` master다. `irq`는 `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:uart:a0`의 `uart_00` master다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `CLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `RSTN` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PADDR` |
| `PWDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWDATA` |
| `PWRITE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWRITE` |
| `PSEL` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL` |
| `PENABLE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PENABLE` |
| `PRDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PRDATA` |
| `PREADY` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PREADY` |
| `PSLVERR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSLVERR` |
| `rx_i` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `tx_o` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `event_o` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:uart:a0` | `uart_00` |

`RSTN`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 `asicland:if_reset:ahb_bus:hw`에서 illegal이라 portMap에 넣지 않는다. `irq` portMap은 `uart_00`만이다. `rx_i`와 `tx_o`는 이 버스가 아니다. 나머지 상속 포트는 `absDef asicland:if_irq:uart:a0`에서 illegal이라 portMap에 넣지 않는다.

memory map `mem`의 address block `regs` range는 `'h10000`이고 `addressUnitBits`는 8이다. 레지스터 오프셋은 `PADDR[2:0]` 인덱스 `0`부터 `7`이고 `size`는 8이다. 필드는 `DATA`, `bitOffset` 0, `bitWidth` 8이다.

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
