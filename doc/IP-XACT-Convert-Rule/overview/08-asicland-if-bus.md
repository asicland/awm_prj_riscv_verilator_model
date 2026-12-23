# 이미 있는 `asicland:if_*` 버스

공통 busDef와 absDef는 `rvm_awm/library/asicland/`에 있다. vendor는 `asicland`다. 이 프로젝트의 새 객체 vendor는 `aignacio`이고, interconnection은 이 기존 버스를 참조한다. 같은 VLNV를 다시 만들거나 vendor를 바꾸지 않는다.

design의 interconnection은 아래 버스를 쓴다. 클록, 리셋, 단방향 와이어를 `riscv_clk`, `riscv_rstn`, `uart_serial`, `jtag`, `irq_level` 같은 새 버스로 바꾸지 않는다.

이 SoC의 AHB와 APB는 `asicland:if_ahb`와 `asicland:if_apb`다. 목록은 [04-bus-catalog.md](04-bus-catalog.md)다. DMI와 RI5CY 메모리 포트도 그 문서다.

## interconnection에 쓰는 버스

| 역할 | busDef | absDef | logical | master 방향 |
|---|---|---|---|---|
| 클록 | `asicland:if_clock:clock:1.0` | leaf는 단일 클럭 absDef, 칩 `core_clk`는 `aignacio:riscv_soc:riscv_soc:core_clk`, 칩 `periph_clk`는 `aignacio:riscv_soc:riscv_soc:peri_clk` | 블록 logical (`cpu_00_hclk` 등) | out |
| 리셋 | `asicland:if_reset:reset:1.0` | `asicland:if_reset:wire:hw` | `reset_hw` | out |
| 1비트 와이어 | `asicland:if_wire:wire_mosi:1.0` | `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` | out |
| 32비트 와이어 | `asicland:if_wire:wire_mosi:1.0` | `asicland:if_wire:wire_mosi_bit32:1.0` | `bit0`–`bit31` | out |
| 512비트 와이어 | `asicland:if_wire:wire_mosi:1.0` | `asicland:if_wire:wire_mosi_bit512:1.0` | `bit0`–`bit511` | out |

`onSlave`는 master의 반대다. `wire_mosi`는 비트가 항상 master 출력, slave 입력이다. 한 인터페이스에 반대 방향 신호를 넣지 않는다.

파일:

| VLNV | 파일 |
|---|---|
| `asicland:if_clock:clock:1.0` | `rvm_awm/library/asicland/if_clock/clock/1.0/clock.1.0.xml` |
| `asicland:if_clock:absdef_ip:0` | `rvm_awm/library/asicland/if_clock/absdef_ip/0/absdef_ip.absDef.0.xml` |
| `asicland:if_clock:absdef_last:1.0` | `rvm_awm/library/asicland/if_clock/absdef_last/1.0/absdef_last.absDef.1.0.xml` |
| `asicland:if_clock:cpu:hclk0` | `rvm_awm/library/asicland/if_clock/cpu/hclk0/cpu.absDef.hclk0.xml` |
| `aignacio:riscv_soc:riscv_soc:core_clk` | `rvm_awm/library/aignacio/riscv_soc/riscv_soc/core_clk/riscv_soc.absDef.core_clk.xml` |
| `aignacio:riscv_soc:riscv_soc:peri_clk` | `rvm_awm/library/aignacio/riscv_soc/riscv_soc/peri_clk/riscv_soc.absDef.peri_clk.xml` |
| `asicland:if_reset:reset:1.0` | `rvm_awm/library/asicland/if_reset/reset/1.0/reset.1.0.xml` |
| `asicland:if_reset:wire:hw` | `rvm_awm/library/asicland/if_reset/wire/hw/wire.absDef.hw.xml` |
| `asicland:if_wire:wire_mosi:1.0` | `rvm_awm/library/asicland/if_wire/wire_mosi/1.0/wire_mosi.1.0.xml` |
| `asicland:if_wire:wire_mosi_bit1:1.0` | `rvm_awm/library/asicland/if_wire/wire_mosi_bit1/1.0/wire_mosi_bit1.absDef.1.0.xml` |
| `asicland:if_wire:wire_mosi_bit32:1.0` | `rvm_awm/library/asicland/if_wire/wire_mosi_bit32/1.0/wire_mosi_bit32.absDef.1.0.xml` |
| `asicland:if_wire:wire_mosi_bit512:1.0` | `rvm_awm/library/asicland/if_wire/wire_mosi_bit512/1.0/wire_mosi_bit512.absDef.1.0.xml` |

if_clock 상속은 `asicland:if_clock:absdef_ip:0` → `asicland:if_clock:absdef_ip:1` → `asicland:if_clock:absdef_ip:2` → `asicland:if_clock:absdef_last:1.0`이다. `absdef_ip`는 인스턴스 `00`/`01`/`02`의 논리 포트 25개를 `illegal`로 모은다. 블록 absDef는 `absdef_last:1.0`을 extend하고 해당 클럭만 `required`로 연다. 폭 1, default `1'b0`, master `out`, slave `in`. 새 모델에는 `clk_en`이 없다. 블록은 `system`, `cpu`, `sfr`, `uart`, `gpio`, `qspi`, `spi_dual`, `timer`, `dma`, `sram`, `wdt`, `can`이다. 합계 블록 absDef 148개다. 논리 이름은 `uart_00_pclk`, `sram_00_hclk`처럼 `{block}_{nn}_{clock}`이다.

이 SoC leaf는 RTL 핀에 맞는 단일 클럭 absDef를 쓴다. 예: `aignacio:ip:apb_uart_sv:1.0`은 `asicland:if_clock:uart:pclk0` / `uart_00_pclk`, `aignacio:ip:riscv_core:1.0`은 `asicland:if_clock:cpu:hclk0` / `cpu_00_hclk`. 칩 `core_clk`는 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:core_clk`이고 required logical 7개를 물리 `core_clk`에 portMap한다. 칩 `periph_clk`는 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:peri_clk`이고 `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`를 물리 `periph_clk`에 portMap한다. RTL enable 핀(`clock_en_i`, `clk_en_i`)은 ad-hoc다.

리셋 absDef `asicland:if_reset:wire:hw`의 `ipxact:name`은 `wire`, version은 `hw`다. `busType`은 `asicland:if_reset:reset:1.0`이고, `asicland:if_reset:wire:base`를 extend한다. logical `reset_hw`만 required다. 이 SoC의 리셋 포트는 active-low다. polarity는 description에 적고, logical 이름을 `rstn`으로 바꾸지 않는다. `reset_sw`가 있는 `asicland:if_reset:wire:1ch`는 이 연결에 쓰지 않는다.

`wire_mosi_bit1`의 `bit0` presence는 optional이다. `wire_mosi_bit32`와 `wire_mosi_bit512`는 비트마다 logical 하나이고 폭은 1이다. RTL 벡터가 더 짧으면 쓰는 `bitN`만 portMap한다.

## 이 SoC에서의 대응

| RTL | 버스 |
|---|---|
| `core_clk` | `aignacio:riscv_soc:riscv_soc:core_clk`. 칩 쪽은 slave |
| `periph_clk` | `aignacio:riscv_soc:riscv_soc:peri_clk`. 칩 쪽은 slave |
| 블록 클록 | 단일 클럭 absDef의 해당 logical. 블록 쪽은 slave |
| `reset_n`, `rst_ni`, `HRESETn`, `RSTN`, `RESETn` | `wire:hw`의 `reset_hw`. 블록 쪽은 slave |
| GPIO `interrupt` | `asicland:if_intr:gpio:gpio0`의 `gpio0`. 소스가 master |
| UART `event_o` | `asicland:if_intr:uart:uart0`의 `uart0`. 소스가 master |
| 타이머 `irq_o[3:0]` | `asicland:if_intr:timer_4irq:1.0`의 `timer0_0`–`timer0_3`. 타이머가 master |
| event unit `irq_i`, `irq_o` | `asicland:if_event:absdef_ip0:1.0`의 `event0_irq_ik`, `event0_irq_ok` |
| UART `rx_i` | `wire_mosi_bit1`. 칩 핀이 master, UART가 slave |
| UART `tx_o` | `wire_mosi_bit1`. UART가 master, 칩 핀이 slave |
| JTAG `tck`, `tms`, `tdi`, `trstn` | `wire_mosi_bit32`의 `bit0`–`bit3`. 칩 핀이 master |
| JTAG `tdo` | `wire_mosi_bit1`. `dmi_jtag`가 master |

UART의 `rx`와 `tx`, JTAG의 입력과 `tdo`는 방향이 반대다. 한 `wire_mosi` 인터페이스에 넣지 않는다. 32비트 IRQ를 CPU `irq_i`로 모으는 식과 `irq_id` 인코더는 glue다. [06-design-connections.md](06-design-connections.md)의 ad-hoc를 유지한다.

## 같은 트리의 다른 `if_*` 라이브러리

이 폴더에도 busDef가 있다. 이 SoC의 첫 interconnection은 위 표만 쓴다. if_clock에서는 매뉴얼 카탈로그 absDef를 쓰고, 카탈로그에 없는 옛 VLNV(`ahb_bus`, `wire_1ch`, `cm3` 등)는 두지 않는다.

| library | 공통 busDef | 이 SoC |
|---|---|---|
| `if_clock` | `asicland:if_clock:clock:1.0` | 클록 interconnection |
| `if_reset` | `asicland:if_reset:reset:1.0` | 리셋 interconnection |
| `if_wire` | `asicland:if_wire:wire_mosi:1.0` | 단방향 와이어 |
| `if_hw_reset` | `asicland:if_hw_reset:hw_reset:1.0` | 쓰지 않는다. 리셋은 `if_reset` |
| `if_pad` | `asicland:if_pad:pad:1.0`, `asicland:if_pad:qspi_dual:1.0` | 쓰지 않는다 |
| `if_signal` | `asicland:if_signal:signal_bit1:1.0` | 쓰지 않는다 |
| `if_top` | `asicland:if_top:qspi_dual:1.0` | 쓰지 않는다 |
| `if_xclk` | `asicland:if_xclk:xclk:1.0` | 쓰지 않는다 |
| `if_xrst` | `asicland:if_xrst:xrst:1.0` | 쓰지 않는다 |

`if_signal` absDef의 `ipxact:name`은 파일에 `signal_bit1.absDef`로 적혀 있다. 이 SoC 연결에는 그 파일을 쓰지 않으므로 이름을 고치지 않는다.

## 만들지 않는 VLNV

- `asicland:if_clock:riscv_clk:1.0`
- `asicland:if_clock:riscv_clk_1bit:1.0`
- `asicland:if_reset:riscv_rstn:1.0`
- `asicland:if_reset:riscv_rstn_1bit:1.0`
- `asicland:if_wire:uart_serial:1.0`, `asicland:if_wire:uart_serial_pin:1.0`
- `asicland:if_wire:jtag:1.0`, `asicland:if_wire:jtag_pin:1.0`
- `asicland:if_wire:irq_level:1.0`
- `asicland:if_wire:irq_level_1bit:1.0`, `asicland:if_wire:irq_level_4bit:1.0`, `asicland:if_wire:irq_level_32bit:1.0`
