# `riscv_soc`

[09-hierarchy.md](../../09-hierarchy.md)의 `chip`이다. 첫 생성에 포함한다. 첫 design의 최상위이고, `system` `artix_wrapper`는 넣지 않는다.

RTL은 `rvm_design/tb/wrappers/riscv_soc.sv`다. vendor는 `aignacio`, library는 `chip`, version은 `1.0`이다.

| 객체 | VLNV |
|---|---|
| component | `aignacio:chip:riscv_soc:1.0` |
| design | `aignacio:chip:riscv_soc.design:1.0` |
| designConfig | `aignacio:chip:riscv_soc.designcfg:1.0` |

view 이름은 `hierarchy`다. designRef는 위 design이다. leaf용 fileSet은 없다. 인스턴스 view는 `rtl`이다.

## 직접 인스턴스

18개다. `riscv_cpu`만 하위 design이고, 나머지 17개는 `flat`이다. `subplat0`와 `subplat1`은 없다.

| 인스턴스 | component | 계층 |
|---|---|---|
| `riscv_cpu` | `aignacio:platform:ri5cy_ahb_wrapper:1.0` | `platform` |
| `i_dmi_jtag` | `aignacio:ip:dmi_jtag:1.0` | `flat` |
| `i_dm_top` | `aignacio:ip:dm_top:1.0` | `flat` |
| `i_rstgen_main` | `aignacio:ip:rstgen:1.0` | `flat` |
| `debug_unit_ahb_master` | `aignacio:ip:ri5cy_to_ahb:1.0` | `flat` |
| `ahb_slave_debug_unit` | `aignacio:ip:ahb_to_ri5cy:1.0` | `flat` |
| `ahb_interconnect` | `aignacio:ip:ahb3lite_interconnect:1.0` | `flat` |
| `ahb_riscv_rom` | `aignacio:ip:ahb_ri5cy_rom:1.0` | `flat` |
| `printf_verilator` | `aignacio:ip:ahb_dummy:1.0` | `flat` |
| `instr_ram` | `aignacio:ip:ahb3lite_sram1rw:1.0` | `flat` |
| `data_ram` | `aignacio:ip:ahb3lite_sram1rw:1.0` | `flat` |
| `ahb_to_apb` | `aignacio:ip:ahb3lite_apb_bridge:1.0` | `flat` |
| `apb_bus` | `aignacio:ip:apb_mux:1.0` | `flat` |
| `gpio` | `aignacio:ip:apb_gpio:1.0` | `flat` |
| `apb_uart` | `aignacio:ip:apb_uart_sv:1.0` | `flat` |
| `apb_timer` | `aignacio:ip:apb_timer:1.0` | `flat` |
| `apb_event_unit` | `aignacio:ip:apb_event_unit:1.0` | `flat` |
| `rst_ctrl` | `aignacio:ip:rst_ctrl_unit:1.0` | `flat` |

`instr_ram`과 `data_ram`은 component가 하나다. flat 포트와 Verilog는 [library/component](../../library/component)다.

`riscv_cpu`의 안쪽 `riscv_core_i`, `instr_ahb`, `data_ahb`, `ahb_instr_filter`, `ahb_data_filter`는 이 design의 인스턴스가 아니다. `aignacio:platform:ri5cy_ahb_wrapper.design:1.0`에 둔다.

## 경계 포트

| 포트 | 방향 | 폭 | 버스 | logical |
|---|---|---|---|---|
| `core_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `clk` |
| `periph_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `clk` |
| `reset_n` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_hw` |
| `rx_i` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `tx_o` | out | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `jtag_tck` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit0` |
| `jtag_tms` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit1` |
| `jtag_tdi` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit2` |
| `jtag_trstn` | in | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit3` |
| `jtag_tdo` | out | 1 | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |

이 포트가 design의 hier 버스다. 밖에서는 이 인터페이스가 slave이면 상대가 master다.

| 인터페이스 | role | busDef / absDef | 물리 포트 | logical |
|---|---|---|---|---|
| `core_clk` | slave | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `core_clk` | `clk` |
| `periph_clk` | slave | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `periph_clk` | `clk` |
| `reset_n` | slave | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_n` | `reset_hw` |
| `serial_rx` | slave | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `rx_i` | `bit0` |
| `serial_tx` | master | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `tx_o` | `bit0` |
| `jtag_in` | slave | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `jtag_tck`, `jtag_tms`, `jtag_tdi`, `jtag_trstn` | `bit0`–`bit3` |
| `jtag_tdo` | master | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `jtag_tdo` | `bit0` |

`core_clk`와 `periph_clk`는 absDef가 같고 인터페이스가 둘이다. `wire_1ch`의 `clk`는 master 출력, slave 입력이다. `clk_en`도 required지만 핀이 없으므로 두 portMap 모두에서 뺀다. 기본 구성 `USE_SAME_CLOCK_CORE_PERIPH=1`에서는 내부 클록이 `core_clk`에만 연결되고 `periph_clk` 포트는 남는다.

`reset_hw`는 master 출력, slave 입력이다. `reset_n`은 active-low이고 polarity는 description에 적는다. `wire:hw`에는 `reset_sw`가 없다.

`wire_mosi`의 비트는 master 출력, slave 입력이다. `serial_rx`와 `serial_tx`를 한 인터페이스에 넣지 않는다. `jtag_in`과 `jtag_tdo`도 나눈다. `wire_mosi_bit32`의 `bit4`부터 `bit31`은 핀이 없으므로 portMap에서 뺀다. `bit0` presence는 `wire_mosi_bit1`에서 optional이다.

`fetch_enable_i`, `gpio_out[11:0]`, `gpio_in[3:0]`는 ad-hoc이다. GPIO를 핀 버스로 올리지 않는다.

`riscv_cpu.apu`는 `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` master다. 이 버스는 `chip` 경계로 나가지 않는다. interconnection을 만들지 않는다. 입력 logical은 상수 0이고 출력 logical은 열린다. `artix_wrapper`에도 이 포트가 없다.

인스턴스 사이 연결과 glue는 [06-design-connections.md](../../06-design-connections.md)다. `irq_id` 루프, `dm_gnt`/`dm_rvalid`, 리셋 AND, `gpio_in` 패딩은 component로 만들지 않는다.
