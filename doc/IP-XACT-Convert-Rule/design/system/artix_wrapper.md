# `artix_wrapper`

[09-hierarchy.md](../../09-hierarchy.md)의 `system`이다. 첫 생성에서 제외한다. XML을 만들지 않는다. [01-scope.md](../../01-scope.md)의 FPGA 래퍼와 같다.

RTL은 `rvm_design/tb/wrappers/fpga_wrapper/fpga_wrapper.sv`다. 모듈 이름은 `artix_wrapper`다. `system`은 다른 design 안에 넣지 않는다.

포함하게 되면 vendor는 `aignacio`, library는 `system`, name은 `artix_wrapper`, version은 `1.0`이다. 이번 생성의 component·design·designConfig는 없다.

## 직접 인스턴스

| 인스턴스 | 모듈 | 계층 |
|---|---|---|
| `clk_mmcm` | `mmcm` | `flat` |
| `riscv` | `riscv_soc` | `chip` |

`riscv`는 [design/chip/riscv_soc.md](../chip/riscv_soc.md)의 `aignacio:chip:riscv_soc:1.0`이다. 파라미터 `USE_SAME_CLOCK_CORE_PERIPH`는 0이다. `mmcm`은 첫 생성의 flat component가 아니다.

`jtag_trstn`은 포트가 아니라 `reset_n`에 묶여 있다. `fetch_enable_i`는 `mmcm`의 `locked`다.

## 경계 포트

첫 생성에서는 이 component XML을 만들지 않는다. 경계를 만들 때의 버스는 `chip`과 같은 absDef다. `clk_sys`는 MMCM 입력이라 `core_clk`와 다른 인터페이스다.

| 포트 | 방향 | 폭 | 버스 | logical |
|---|---|---|---|---|
| `clk_sys` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:clk` | `clk` |
| `reset_n` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_hw` |
| `jtag_tck` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit0` |
| `jtag_tms` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit1` |
| `jtag_tdi` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit2` |
| `jtag_tdo` | out | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `rx_i` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `tx_o` | out | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `rx_mirror_i` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `tx_mirror_o` | out | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `gpio_out` | out | 12 | ad-hoc | |
| `gpio_in` | in | 4 | ad-hoc | |
| `clk_locked` | out | 1 | ad-hoc | |

| 인터페이스 | role | 물리 포트 |
|---|---|---|
| `clk_sys` | slave | `clk_sys` |
| `reset_n` | slave | `reset_n` |
| `jtag_in` | slave | `jtag_tck`, `jtag_tms`, `jtag_tdi` |
| `jtag_tdo` | master | `jtag_tdo` |
| `serial_rx` | slave | `rx_i` |
| `serial_tx` | master | `tx_o` |
| `serial_rx_mirror` | slave | `rx_mirror_i` |
| `serial_tx_mirror` | master | `tx_mirror_o` |

`clk_sys`에는 enable 핀이 없으므로 `asicland:if_clock:wire_1ch:clk`를 쓴다. 그 absDef에서 `clk_en`은 illegal이다. `reset_n`은 active-low다. `wire:hw`에는 `reset_sw`가 없다. `jtag_in`은 `bit0`–`bit2`만 연결한다. `bit3`에 해당하는 `jtag_trstn` 핀은 없고, 모듈 안에서 `riscv.jtag_trstn`을 `reset_n`에 묶는다. `bit4`부터 `bit31`도 뺀다. `serial_rx`와 `serial_tx`는 한 인터페이스에 넣지 않는다. mirror 둘도 서로 나누고, `rx_mirror_i`는 `riscv_soc`에 연결되지 않는다.

`gpio_out`, `gpio_in`, `clk_locked`는 버스로 올리지 않는다. `aignacio:if_apu:apu_master:1.0`은 `riscv_soc` 경계에 없으므로 이 래퍼에도 없다.

`ifdef VERILATOR` 밖의 VHDL `apb_uart` 인스턴스 `apb_uart_vhd`는 이 모듈의 인스턴스가 아니다. `flat` component로 만들지 않는다.
