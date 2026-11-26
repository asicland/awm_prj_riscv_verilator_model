# `rvm_design` 계층

AWorldMagic design library는 위에서 아래로 `system`, `chip`, `platform`, `subplat0`, `subplat1`이다. 하위 design은 바로 위 library에만 넣는다. `system`은 다른 design에 넣지 않는다.

`flat`은 design library가 아니다. leaf component의 view 이름이다. `ip` library의 component이며 `system`부터 `subplat1`까지 어느 design에나 둔다.

원본은 `rvm_design/tb/wrappers/riscv_soc.sv`다. 인스턴스 이름과 모듈 이름은 그 파일과 같다. 주소와 연결은 [03-soc-inventory.md](03-soc-inventory.md), [06-design-connections.md](06-design-connections.md)와 같다. `USE_RI5CY`와 `USE_RI5CY_JTAG`가 켜진 Verilator 구성이다.

## 분류

| library | 이 트리 | 첫 생성 |
|---|---|---|
| `system` | `artix_wrapper` | 제외. [design/system/artix_wrapper.md](design/system/artix_wrapper.md) |
| `chip` | `riscv_soc` | 포함. 첫 design의 최상위. [design/chip/riscv_soc.md](design/chip/riscv_soc.md) |
| `platform` | `riscv_cpu` (`ri5cy_ahb_wrapper`) | 포함. `chip` 안의 유일한 하위 design. [design/platform/ri5cy_ahb_wrapper.md](design/platform/ri5cy_ahb_wrapper.md) |
| `subplat0` | 없음 | 래퍼를 새로 만들지 않는다 |
| `subplat1` | 없음 | 래퍼를 새로 만들지 않는다 |
| `flat` | 아래 표의 leaf | `chip`에 직접 있는 17개 인스턴스. component 문서는 [library/component](library/component) |

```mermaid
flowchart TB
  sys["system<br/>artix_wrapper"]
  chip["chip<br/>riscv_soc"]
  plat["platform<br/>riscv_cpu<br/>ri5cy_ahb_wrapper"]
  flatChip["flat<br/>chip에 직접 있는 leaf 17개"]
  flatCpu["flat<br/>riscv_core_i · ri5cy_to_ahb 2 · filter_oor 2"]
  flatSys["flat<br/>clk_mmcm · mmcm"]

  sys --> chip
  sys --> flatSys
  chip --> plat
  chip --> flatChip
  plat --> flatCpu
```

`subplat0`와 `subplat1`은 이 그림에 없다.

## `chip` `riscv_soc`

`rvm_design/tb/wrappers/riscv_soc.sv`. vendor는 `aignacio`, library는 `chip`이다.

직접 인스턴스 18개 중 `riscv_cpu`만 `platform`이다. 나머지 17개는 `flat`이다.

| 인스턴스 | 모듈 | 계층 |
|---|---|---|
| `riscv_cpu` | `ri5cy_ahb_wrapper` | `platform` |
| `i_dmi_jtag` | `dmi_jtag` | `flat` |
| `i_dm_top` | `dm_top` | `flat` |
| `i_rstgen_main` | `rstgen` | `flat` |
| `debug_unit_ahb_master` | `ri5cy_to_ahb` | `flat` |
| `ahb_slave_debug_unit` | `ahb_to_ri5cy` | `flat` |
| `ahb_interconnect` | `ahb3lite_interconnect` | `flat` |
| `ahb_riscv_rom` | `ahb_ri5cy_rom` | `flat` |
| `printf_verilator` | `ahb_dummy` | `flat` |
| `instr_ram` | `ahb3lite_sram1rw` | `flat` |
| `data_ram` | `ahb3lite_sram1rw` | `flat` |
| `ahb_to_apb` | `ahb3lite_apb_bridge` | `flat` |
| `apb_bus` | `apb_mux` | `flat` |
| `gpio` | `apb_gpio` | `flat` |
| `apb_uart` | `apb_uart_sv` | `flat` |
| `apb_timer` | `apb_timer` | `flat` |
| `apb_event_unit` | `apb_event_unit` | `flat` |
| `rst_ctrl` | `rst_ctrl_unit` | `flat` |

AHB 마스터는 `riscv_cpu`의 instruction·data와 `debug_unit_ahb_master`다. AHB 슬레이브 순서는 ROM, debug slave, dump, IRAM, DRAM, APB 브리지다. APB 슬레이브 순서는 GPIO, UART, timer, event unit, reset control이다. `instr_ram`과 `data_ram`은 모듈이 같고 component는 하나다.

flat component 문서는 모듈당 하나다. 포트와 Verilog 목록은 [library/component](library/component)에 있다.

## `platform` `riscv_cpu`

`rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv`. `chip`이 이 design 하나만 인스턴스한다.

안쪽 다섯 인스턴스는 `flat` component다. design이 그 인스턴스를 연결한다. [design/platform/ri5cy_ahb_wrapper.md](../design/platform/ri5cy_ahb_wrapper.md). 파이프라인 스테이지는 `riscv_core` fileSet에 남긴다.

| 인스턴스 | 모듈 | component |
|---|---|---|
| `riscv_core_i` | `riscv_core` | `aignacio:ip:riscv_core:1.0` |
| `instr_ahb` | `ri5cy_to_ahb` | `aignacio:ip:ri5cy_to_ahb:1.0` |
| `data_ahb` | `ri5cy_to_ahb` | `aignacio:ip:ri5cy_to_ahb:1.0` |
| `ahb_instr_filter` | `filter_oor` | `aignacio:ip:filter_oor:1.0` |
| `ahb_data_filter` | `filter_oor` | `aignacio:ip:filter_oor:1.0` |

`instr_ahb`와 `data_ahb`는 `chip`의 `debug_unit_ahb_master`와 component가 같다. `filter_oor`는 `riscv_soc`의 직접 인스턴스가 아니다.

## `system` `artix_wrapper`

`rvm_design/tb/wrappers/fpga_wrapper/fpga_wrapper.sv`. 첫 생성에 넣지 않는다. 인스턴스 `riscv`의 `USE_SAME_CLOCK_CORE_PERIPH`는 0이다.

| 인스턴스 | 모듈 | 계층 |
|---|---|---|
| `clk_mmcm` | `mmcm` | `flat` |
| `riscv` | `riscv_soc` | `chip` |

`ifdef VERILATOR` 밖의 VHDL `apb_uart` 인스턴스 `apb_uart_vhd`는 `flat`이 아니다. 첫 생성에 넣지 않는다.

## 계층이 아닌 glue

`riscv_soc` 안에 모듈 인스턴스 없이 적힌 식이다. `flat` component로 만들지 않는다.

- `irq_id` 우선순위 루프. CPU `irq_i`는 `irq_signals`의 OR이다.
- `dm_gnt = dm_req`, `dm_rvalid` 플롭
- `i_rstgen_main.rst_ni = reset_n & ~ndmreset`
- `riscv_cpu.core_rstn = reset_n & ndmreset_n`
- `gpio_in`을 32비트로 패딩하는 연결
