# `riscv_soc` design 연결

design VLNV는 `aignacio:platform:riscv_soc.design:1.0`이다. designConfig VLNV는 `aignacio:platform:riscv_soc.designcfg:1.0`이고, designRef는 위 design이다. 모든 인스턴스 view는 `rtl`이다.

인스턴스 이름과 component는 [05-component-catalog.md](05-component-catalog.md)와 같다. 인스턴스를 추가하거나 이름을 바꾸지 않는다.

## 클록

버스는 `asicland:if_clock:clock:1.0`, abstraction은 `asicland:if_clock:wire_1ch:1.0`이다. logical `clk`를 연결한다.

기본 구성(`USE_SAME_CLOCK_CORE_PERIPH=1`)에서 내부 클록은 전부 hier `core_clk`다.

연결 대상: `riscv_cpu.clk`, `i_dmi_jtag.clk`, `i_dm_top.clk`, `i_rstgen_main.clk`, `debug_unit_ahb_master.clk`, `ahb_slave_debug_unit.clk`, `ahb_interconnect.clk`, `ahb_riscv_rom.clk`, `printf_verilator.clk`, `instr_ram.clk`, `data_ram.clk`, `ahb_to_apb`의 AHB 클록과 APB 클록, `apb_bus.clk`, `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`, `apb_event_unit.clk`, `rst_ctrl.clk`.

hier `periph_clk`에는 아무것도 연결하지 않는다. 포트는 component에 남겨 둔다.

## 리셋

버스는 `asicland:if_reset:reset:1.0`, abstraction은 `asicland:if_reset:wire:hw`이다. logical `reset_hw`를 연결한다.

hier `reset_n`에 직접 연결하는 인스턴스: `i_dmi_jtag.rst`, `i_dm_top.rst`, `debug_unit_ahb_master.rst`, `ahb_slave_debug_unit.rst`, `ahb_interconnect.rst`, `ahb_riscv_rom.rst`, `printf_verilator.rst`, `instr_ram.rst`, `data_ram.rst`, `ahb_to_apb`의 두 리셋, `apb_bus.rst`, `gpio.rst`, `apb_uart.rst`, `apb_timer.rst`, `apb_event_unit.rst`, `rst_ctrl.rst`.

다음 셋은 interconnection으로 적지 않고 description과 ad-hoc으로 남긴다.

- `i_rstgen_main.rst_ni` = `reset_n & ~i_dm_top.ndmreset_o`
- `riscv_cpu.core_rstn` = `reset_n & i_rstgen_main.rst_no`
- `i_dm_top.ndmreset_o`는 `i_rstgen_main` 입력 식에만 쓰인다

## AHB

interconnect의 slave 인터페이스가 마스터 장치에 붙는다.

| interconnection | 쪽 A | 쪽 B |
|---|---|---|
| `ahb_m0` | `riscv_cpu.ahb_instr` | `ahb_interconnect.mst0` |
| `ahb_m1` | `riscv_cpu.ahb_data` | `ahb_interconnect.mst1` |
| `ahb_m2` | `debug_unit_ahb_master.ahb` | `ahb_interconnect.mst2` |
| `ahb_s0` | `ahb_interconnect.slv0` | `ahb_riscv_rom.ahb` |
| `ahb_s1` | `ahb_interconnect.slv1` | `ahb_slave_debug_unit.ahb` |
| `ahb_s2` | `ahb_interconnect.slv2` | `printf_verilator.ahb` |
| `ahb_s3` | `ahb_interconnect.slv3` | `instr_ram.ahb` |
| `ahb_s4` | `ahb_interconnect.slv4` | `data_ram.ahb` |
| `ahb_s5` | `ahb_interconnect.slv5` | `ahb_to_apb.ahb` |

`ahb_interconnect`의 `slv_addr_base[n]`, `slv_addr_mask[n]`, `mst_priority[n]`은 [03-soc-inventory.md](03-soc-inventory.md)의 숫자다. priority는 3개 모두 1이다.

## APB 디코드

| interconnection | 쪽 A | 쪽 B |
|---|---|---|
| `apb_decode_mst` | `ahb_to_apb.decode` | `apb_bus.mst`. absDef `asicland:if_apb:apb4_rtl:dec_r_0`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| `apb_bus.slv` | `asicland:if_apb:apb4_rtl:dec_r` master 하나 | logical `0` `gpio.decode`, `1` `apb_uart.decode`, `2` `apb_timer.decode`, `3` `apb_event_unit.decode`, `4` `rst_ctrl.decode`. 각 번호는 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n` |

`gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `ahb_to_apb`의 APB master에서 ad-hoc 연결한다. `PADDR`는 그 슬레이브에서 하위 16비트만 받는다. `rst_ctrl`의 그 네 신호는 포트별 버스다. interconnection은 `apb_paddr_rst_ctrl`, `apb_penable_rst_ctrl`, `apb_pwrite_rst_ctrl`, `apb_pwdata_rst_ctrl`이고 absDef는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`다. `rst_ctrl`의 `PADDR`에는 partSelect가 없다. RTL은 하위 16비트다. `PPROT`와 `PSTRB`는 슬레이브에 연결하지 않는다.

`apb_bus.MST_PADDR`는 `ahb_to_apb.PADDR`에 ad-hoc `apb_decode_mst_paddr`다. `dec_r_0`와 `dec_r`에 `PADDR`는 없다. `apb_bus.slv_addr`와 `slv_mask`는 APB 표의 베이스와 `0xFFFF0000`이다.

## 핀, IRQ, debug

| 종류 | 연결 |
|---|---|
| hier `serial_rx` | `apb_uart.rx`. `asicland:if_wire:wire_mosi_bit1:1.0` |
| `apb_uart.tx` | hier `serial_tx`. 같은 absDef |
| hier `jtag_in` | `i_dmi_jtag.jtag_in`. `wire_mosi_bit32`의 `bit0`–`bit3` |
| `i_dmi_jtag.tdo` | hier `jtag_tdo`. `wire_mosi_bit1` |
| `i_dmi_jtag.dmi` | `i_dm_top.dmi` |
| `i_dm_top.sb` | `debug_unit_ahb_master.mem` |
| `ahb_slave_debug_unit.mem` | `i_dm_top.sba` |
| `gpio.irq` | event unit `irq_in`의 비트 `[24]`에 해당하는 소스. 32비트 묶음은 아래 glue |
| `apb_uart.irq` | 같은 묶음의 비트 `[23]` |
| `apb_timer.irq` | 같은 묶음의 비트 `[28:25]` |
| `apb_event_unit.irq_out` | CPU `irq_i`와 `irq_id_i`로 가기 전의 `irq_signals` |

32비트 IRQ 묶음과 `irq_id` 인코더는 glue다. 식은 [03-soc-inventory.md](03-soc-inventory.md)에 있다. OR 게이트나 우선순위 인코더 component를 만들지 않는다.

그 밖에 ad-hoc로 적는 RTL 연결:

| 소스 | 목적지 |
|---|---|
| hier `fetch_enable_i` | `riscv_cpu.fetch_enable_i`, `apb_event_unit.fetch_enable_i` |
| `rst_ctrl.rst_addr_o` | `riscv_cpu.boot_addr_i` |
| `i_dm_top.debug_req_o[CORE_MHARTID]` | `riscv_cpu.debug_req_i` |
| `riscv_cpu.core_busy_o` | `apb_event_unit.core_busy_i` |
| `apb_event_unit.event_i` | `irq_i`와 같은 32비트 식 |
| hier `gpio_out[11:0]` | `gpio.gpio_out`의 하위 12비트. IP 포트는 32비트 |
| hier `gpio_in` | `gpio.gpio_in` = `{gpio_in, {28{1'b0}}}` |
| 상수 0 | `riscv_cpu`의 `clk_en_i`는 1, `ext_perf_counters_i`는 0, `irq_sec_i`는 0. `ext_perf_counters_i`는 폭이 0이어도 `riscv_cpu` 포트로 남긴다. `riscv_cpu.apu`(`aignacio:if_apu:apu_master_rtl:all`) 입력 logical은 0. `apu_master_type_o`는 폭 `WAPUTYPE`(0)이어도 포트로 남기고 연결은 연다. `i_dmi_jtag.testmode_i`와 `i_dm_top.testmode_i`와 `i_rstgen_main.test_mode_i`는 0. `gpio.dft_cg_enable_i`는 0 |

CPU `core_id_i`와 `cluster_id_i`는 `` `CORE_ID ``, `` `CLUSTER_ID ``다. 헤더에 정의가 있으면 그 숫자를 적고, 없으면 configurable 값을 비운 채 헤더 경로를 description에 적는다.

## glue라서 design에 인스턴스가 없는 것

- `irq_id` 우선순위 루프
- `dm_gnt = dm_req`, `dm_rvalid` 플롭
- AHB/APB 주소 마스크 식 자체. 결과 숫자는 interconnect 포트 값으로 적는다
- `{gpio_in, {28{1'b0}}}`
- `reset_n & ndmreset_n`, `reset_n & ~ndmreset`
- Verilator public 함수 `getbufferReq`, `printfbufferReq`, `writeRstAddr`, `writeWordIRAM`, `writeWordDRAM`

이 식은 `riscv_soc` description에 RTL 파일과 함께 적는다. 동작을 다른 모듈로 바꾸지 않는다.

## 열지 않는 포트

RTL에서 열려 있는 포트는 design에서 연결하지 않는다.

- `i_dmi_jtag.dmi_rst_no`, `tdo_oe_o`
- `i_dm_top.dmactive_o`
- `i_rstgen_main.init_no`
- `riscv_cpu`의 `sec_lvl_o`, `irq_ack_o`, `irq_id_o`, `apu` 출력 logical
- `apb_event_unit.fetch_enable_o`, `clk_gate_core_o`
- `gpio.gpio_in_sync`, `gpio_dir`, `gpio_padcfg`
