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

인스턴스별 연결은 아래다. 버스 묶음과 glue 목록은 [06-design-connections.md](../../overview/06-design-connections.md)다. `irq_id` 루프, `dm_gnt`/`dm_rvalid`, 리셋 AND, `gpio_in` 패딩은 component로 만들지 않는다.

## 인스턴스별 연결

hier는 `aignacio:chip:riscv_soc:1.0`의 경계다. `USE_SAME_CLOCK_CORE_PERIPH=1`이면 내부 클록은 interconnection `core_clk`이고 hier는 `core_clk`다. hier `periph_clk`에는 activeInterface가 없다. 그 파라미터가 0일 때 RTL은 APB 쪽 클록만 `periph_clk`로 바꾼다.

리셋 interconnection `reset_n`의 hier는 `reset_n`이다. `i_rstgen_main.rst`와 `riscv_cpu.rst`는 이 interconnection에 없다.

### `riscv_cpu`

`aignacio:platform:ri5cy_ahb_wrapper:1.0`. 안쪽 연결은 [ri5cy_ahb_wrapper.md](../platform/ri5cy_ahb_wrapper.md)다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | glue. `reset_n & i_rstgen_main.rst_no`. interconnection에 넣지 않는다 |
| 버스 | `ahb_instr` | `ahb_interconnect.mst0`. interconnection `ahb_m0` |
| 버스 | `ahb_data` | `ahb_interconnect.mst1`. interconnection `ahb_m1` |
| 버스 | `apu` | interconnection 없음. 입력 `apu_master_gnt_i`, `apu_master_valid_i`, `apu_master_result_i`, `apu_master_flags_i`는 상수 0. 출력은 연다. `apu_master_type_o`도 그 출력에 포함한다 |
| ad-hoc | `clk_en_i` | 상수 1. ad-hoc `cpu_clk_en` |
| ad-hoc | `boot_addr_i` | `rst_ctrl.rst_addr_o`. ad-hoc `boot_addr` |
| ad-hoc | `core_id_i` | `` `CORE_ID ``. design ad-hoc `cpu_core_id`의 tiedValue는 0 |
| ad-hoc | `cluster_id_i` | `` `CLUSTER_ID ``. design ad-hoc `cpu_cluster_id`의 tiedValue는 0 |
| ad-hoc | `fetch_enable_i` | hier `fetch_enable_i`, `apb_event_unit.fetch_enable_i`. ad-hoc `fetch_enable` |
| ad-hoc | `core_busy_o` | `apb_event_unit.core_busy_i`. ad-hoc `core_busy` |
| ad-hoc | `ext_perf_counters_i` | 상수 0. 폭이 0이어도 포트는 남긴다 |
| ad-hoc | `debug_req_i` | `i_dm_top.debug_req_o[0]`. `` `CORE_MHARTID ``. ad-hoc `debug_req` |
| ad-hoc | `irq_i` | glue. `irq_signals`의 OR. `apb_event_unit.irq_o` |
| ad-hoc | `irq_id_i` | glue. `irq_signals`에서 가장 높은 1의 비트 번호 |
| ad-hoc | `irq_sec_i` | 상수 0. ad-hoc `cpu_irq_sec` |
| ad-hoc | `sec_lvl_o` | 연결 없음 |
| ad-hoc | `irq_ack_o` | 연결 없음 |
| ad-hoc | `irq_id_o` | 연결 없음 |

### `i_dmi_jtag`

`aignacio:ip:dmi_jtag:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `jtag_in` | hier `jtag_in`. `bit0`–`bit3`은 `jtag_tck`, `jtag_tms`, `jtag_tdi`, `jtag_trstn`. interconnection `jtag_in` |
| 버스 | `tdo` | hier `jtag_tdo`. interconnection `jtag_tdo` |
| 버스 | `dmi` | `i_dm_top.dmi`. interconnection `dmi` |
| ad-hoc | `testmode_i` | 상수 0. ad-hoc `jtag_testmode` |
| ad-hoc | `dmi_rst_no` | 연결 없음 |
| ad-hoc | `tdo_oe_o` | 연결 없음 |

### `i_dm_top`

`aignacio:ip:dm_top:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `dmi` | `i_dmi_jtag.dmi`. interconnection `dmi` |
| 버스 | `sb` | `debug_unit_ahb_master.mem`. interconnection `sb`. `gnt`, `rvalid`를 포함한다 |
| 버스 | `sba` | `ahb_slave_debug_unit.mem`. interconnection `sba`. 이 absDef에는 `gnt`, `rvalid`가 없다 |
| ad-hoc | `testmode_i` | 상수 0. ad-hoc `dm_testmode` |
| ad-hoc | `ndmreset_o` | glue. `i_rstgen_main.rst_ni`의 식 `reset_n & ~ndmreset_o`에만 쓴다 |
| ad-hoc | `debug_req_o[0]` | `riscv_cpu.debug_req_i`. ad-hoc `debug_req` |
| ad-hoc | `unavailable_i` | `` ~`SELECTABLE_HARTS `` |
| ad-hoc | `hartinfo_i` | 상수 0 |
| ad-hoc | `dmi_rst_ni` | hier `reset_n` |
| ad-hoc | `dmactive_o` | 연결 없음 |

`sba`의 `gnt`는 `req`와 같고, `rvalid`는 그 값을 한 사이클 늦춘 플롭이다. 둘 다 `riscv_soc.sv`의 glue이고 인스턴스가 아니다.

### `i_rstgen_main`

`aignacio:ip:rstgen:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | glue. `reset_n & ~i_dm_top.ndmreset_o`. interconnection에 넣지 않는다 |
| ad-hoc | `test_mode_i` | 상수 0. ad-hoc `rstgen_testmode` |
| ad-hoc | `rst_no` | glue. `riscv_cpu.core_rstn`의 식 `reset_n & rst_no` |
| ad-hoc | `init_no` | 연결 없음 |

### `debug_unit_ahb_master`

`aignacio:ip:ri5cy_to_ahb:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `mem` | `i_dm_top.sb`. interconnection `sb` |
| 버스 | `ahb` | `ahb_interconnect.mst2`. interconnection `ahb_m2`. absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`. `HSEL`은 이 absDef에 없다 |
| 버스 | `hsel` | RTL의 `hsel_o`는 `ahb_interconnect.mst2`의 `HSEL`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel`. design interconnection `ahb_m2`에는 이 인터페이스가 없다 |

### `ahb_slave_debug_unit`

`aignacio:ip:ahb_to_ri5cy:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `ahb` | `ahb_interconnect.slv1`. interconnection `ahb_s1` |
| 버스 | `mem` | `i_dm_top.sba`. interconnection `sba`. `gnt`, `rvalid`는 위 glue |

### `ahb_interconnect`

`aignacio:ip:ahb3lite_interconnect:1.0`. slave 인터페이스가 마스터 장치에 붙는다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `mst0` | `riscv_cpu.ahb_instr`. interconnection `ahb_m0` |
| 버스 | `mst1` | `riscv_cpu.ahb_data`. interconnection `ahb_m1` |
| 버스 | `mst2` | `debug_unit_ahb_master.ahb`. interconnection `ahb_m2` |
| 버스 | `slv0` | `ahb_riscv_rom.ahb`. interconnection `ahb_s0` |
| 버스 | `slv1` | `ahb_slave_debug_unit.ahb`. interconnection `ahb_s1` |
| 버스 | `slv2` | `printf_verilator.ahb`. interconnection `ahb_s2` |
| 버스 | `slv3` | `instr_ram.ahb`. interconnection `ahb_s3` |
| 버스 | `slv4` | `data_ram.ahb`. interconnection `ahb_s4` |
| 버스 | `slv5` | `ahb_to_apb.ahb`. interconnection `ahb_s5` |
| ad-hoc | `mst_priority[2:0]` | 상수 1. ad-hoc `mst_priority_0`–`mst_priority_2` |
| ad-hoc | `slv_addr_base[0]` | `32'h1A000000`. ad-hoc `slv_addr_base_0` |
| ad-hoc | `slv_addr_mask[0]` | `32'hFFFF0000`. ad-hoc `slv_addr_mask_0` |
| ad-hoc | `slv_addr_base[1]` | `32'h1B000000`. ad-hoc `slv_addr_base_1` |
| ad-hoc | `slv_addr_mask[1]` | `32'hFFFF0000`. ad-hoc `slv_addr_mask_1` |
| ad-hoc | `slv_addr_base[2]` | `32'h1C000000`. ad-hoc `slv_addr_base_2` |
| ad-hoc | `slv_addr_mask[2]` | `32'hFFFF0000`. ad-hoc `slv_addr_mask_2` |
| ad-hoc | `slv_addr_base[3]` | `32'h20000000`. ad-hoc `slv_addr_base_3` |
| ad-hoc | `slv_addr_mask[3]` | `32'hFFF00000`. ad-hoc `slv_addr_mask_3` |
| ad-hoc | `slv_addr_base[4]` | `32'h30000000`. ad-hoc `slv_addr_base_4` |
| ad-hoc | `slv_addr_mask[4]` | `32'hFFF00000`. ad-hoc `slv_addr_mask_4` |
| ad-hoc | `slv_addr_base[5]` | `32'h40000000`. ad-hoc `slv_addr_base_5` |
| ad-hoc | `slv_addr_mask[5]` | `32'hFFF00000`. ad-hoc `slv_addr_mask_5` |

칸 0은 ROM, 1은 debug, 2는 printf, 3은 `instr_ram`, 4는 `data_ram`, 5는 APB 브리지다.

### `ahb_riscv_rom`

`aignacio:ip:ahb_ri5cy_rom:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `ahb` | `ahb_interconnect.slv0`. interconnection `ahb_s0`. 베이스 `32'h1A000000`, 마스크 `32'hFFFF0000` |

### `printf_verilator`

`aignacio:ip:ahb_dummy:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `ahb` | `ahb_interconnect.slv2`. interconnection `ahb_s2`. 베이스 `32'h1C000000`, 마스크 `32'hFFFF0000` |

### `instr_ram`

`aignacio:ip:ahb3lite_sram1rw:1.0`. `data_ram`과 같은 component다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `ahb` | `ahb_interconnect.slv3`. interconnection `ahb_s3`. 베이스 `32'h20000000`, 마스크 `32'hFFF00000` |

### `data_ram`

`aignacio:ip:ahb3lite_sram1rw:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `ahb` | `ahb_interconnect.slv4`. interconnection `ahb_s4`. 베이스 `32'h30000000`, 마스크 `32'hFFF00000` |

### `ahb_to_apb`

`aignacio:ip:ahb3lite_apb_bridge:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk`. 물리 포트 `HCLK` |
| 버스 | `clk_apb` | 같은 interconnection `core_clk`. 물리 포트 `PCLK` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n`. 물리 포트 `HRESETn` |
| 버스 | `rst_apb` | 같은 interconnection `reset_n`. 물리 포트 `PRESETn` |
| 버스 | `ahb` | `ahb_interconnect.slv5`. interconnection `ahb_s5`. 베이스 `32'h40000000`, 마스크 `32'hFFF00000` |
| 버스 | `decode` | `apb_bus.mst`. interconnection `apb_decode_mst`. absDef `asicland:if_apb:apb4_rtl:dec_r_0`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| ad-hoc | `PADDR` | `apb_bus.MST_PADDR`. ad-hoc `apb_decode_mst_paddr` |
| ad-hoc | `PENABLE` | `gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PENABLE` |
| 버스 | `penable` | `rst_ctrl.penable`. interconnection `apb_penable_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:penable` |
| ad-hoc | `PWRITE` | `gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PWRITE` |
| 버스 | `pwrite` | `rst_ctrl.pwrite`. interconnection `apb_pwrite_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:pwrite` |
| ad-hoc | `PWDATA` | `gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PWDATA` |
| 버스 | `pwdata` | `rst_ctrl.pwdata`. interconnection `apb_pwdata_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:pwdata` |
| ad-hoc | `PADDR[15:0]` | `gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PADDR` |
| 버스 | `paddr` | `rst_ctrl.paddr`. interconnection `apb_paddr_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:paddr`. partSelect는 없다. RTL은 하위 16비트다 |
| ad-hoc | `PPROT` | 슬레이브에 연결하지 않는다 |
| ad-hoc | `PSTRB` | 슬레이브에 연결하지 않는다 |

### `apb_bus`

`aignacio:ip:apb_mux:1.0`. `PENABLE`, `PWRITE`, `PWDATA` 포트는 없다. `mst`는 `asicland:if_apb:apb4_rtl:dec_r_0`이다. `slv`는 `asicland:if_apb:apb4_rtl:dec_r` master 하나다. logical `n`은 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`이다. `PADDR`는 이 absDef에 없다. `n=0`은 `gpio.decode`, `n=1`은 `apb_uart.decode`, `n=2`는 `apb_timer.decode`, `n=3`은 `apb_event_unit.decode`, `n=4`는 `rst_ctrl.decode`다. `MST_PADDR`, `slv_addr`, `slv_mask`는 ad-hoc이다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `mst` | `ahb_to_apb.decode`. interconnection `apb_decode_mst`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| ad-hoc | `MST_PADDR` | `ahb_to_apb.PADDR`. ad-hoc `apb_decode_mst_paddr` |
| 버스 | `slv` | absDef `asicland:if_apb:apb4_rtl:dec_r`. logical `0`은 `gpio.decode`, `1`은 `apb_uart.decode`, `2`는 `apb_timer.decode`, `3`은 `apb_event_unit.decode`, `4`는 `rst_ctrl.decode`. 각 번호의 logical은 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n` |
| ad-hoc | `slv_addr[0]` | `32'h40000000`. ad-hoc `apb_slv_addr_0` |
| ad-hoc | `slv_mask[0]` | `32'hFFFF0000`. ad-hoc `apb_slv_mask_0` |
| ad-hoc | `slv_addr[1]` | `32'h40010000`. ad-hoc `apb_slv_addr_1` |
| ad-hoc | `slv_mask[1]` | `32'hFFFF0000`. ad-hoc `apb_slv_mask_1` |
| ad-hoc | `slv_addr[2]` | `32'h40020000`. ad-hoc `apb_slv_addr_2` |
| ad-hoc | `slv_mask[2]` | `32'hFFFF0000`. ad-hoc `apb_slv_mask_2` |
| ad-hoc | `slv_addr[3]` | `32'h40030000`. ad-hoc `apb_slv_addr_3` |
| ad-hoc | `slv_mask[3]` | `32'hFFFF0000`. ad-hoc `apb_slv_mask_3` |
| ad-hoc | `slv_addr[4]` | `32'h40040000`. ad-hoc `apb_slv_addr_4` |
| ad-hoc | `slv_mask[4]` | `32'hFFFF0000`. ad-hoc `apb_slv_mask_4` |

### `gpio`

`aignacio:ip:apb_gpio:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `decode` | `apb_bus.slv`의 logical `0`. absDef `asicland:if_apb:apb4_rtl:dec_r_0`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| ad-hoc | `PADDR` | `ahb_to_apb.PADDR[15:0]`. ad-hoc `apb_paddr_gpio` |
| ad-hoc | `PENABLE` | `ahb_to_apb.PENABLE`. ad-hoc `apb_penable_gpio` |
| ad-hoc | `PWRITE` | `ahb_to_apb.PWRITE`. ad-hoc `apb_pwrite_gpio` |
| ad-hoc | `PWDATA` | `ahb_to_apb.PWDATA`. ad-hoc `apb_pwdata_gpio` |
| ad-hoc | `gpio_out[11:0]` | hier `gpio_out`. ad-hoc `gpio_out`. IP 포트는 32비트 |
| ad-hoc | `gpio_in[31:28]` | hier `gpio_in`. ad-hoc `gpio_in_high` |
| ad-hoc | `gpio_in[27:0]` | 상수 0. ad-hoc `gpio_in_low` |
| ad-hoc | `dft_cg_enable_i` | 상수 0. ad-hoc `gpio_dft` |
| 버스 | `irq` | `apb_event_unit.if_irq` (`gpio_00` -> `irq_i[24]`). interconnection `gpio_irq_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:gpio:a0` |
| ad-hoc | `gpio_in_sync` | 연결 없음 |
| ad-hoc | `gpio_dir` | 연결 없음 |
| ad-hoc | `gpio_padcfg` | 연결 없음 |

### `apb_uart`

`aignacio:ip:apb_uart_sv:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `rx` | hier `serial_rx`. interconnection `serial_rx` |
| 버스 | `tx` | hier `serial_tx`. interconnection `serial_tx` |
| 버스 | `decode` | `apb_bus.slv`의 logical `1`. absDef `asicland:if_apb:apb4_rtl:dec_r_1`. logical은 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1` |
| ad-hoc | `PADDR` | `ahb_to_apb.PADDR[15:0]`. ad-hoc `apb_paddr_apb_uart` |
| ad-hoc | `PENABLE` | `ahb_to_apb.PENABLE`. ad-hoc `apb_penable_apb_uart` |
| ad-hoc | `PWRITE` | `ahb_to_apb.PWRITE`. ad-hoc `apb_pwrite_apb_uart` |
| ad-hoc | `PWDATA` | `ahb_to_apb.PWDATA`. ad-hoc `apb_pwdata_apb_uart` |
| 버스 | `irq` | `apb_event_unit.if_irq` (`uart_00` -> `irq_i[23]`). interconnection `apb_uart_irq_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:uart:a0` |

### `apb_timer`

`aignacio:ip:apb_timer:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `decode` | `apb_bus.slv`의 logical `2`. absDef `asicland:if_apb:apb4_rtl:dec_r`. logical은 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2` |
| ad-hoc | `PADDR` | `ahb_to_apb.PADDR[15:0]`. ad-hoc `apb_paddr_apb_timer` |
| ad-hoc | `PENABLE` | `ahb_to_apb.PENABLE`. ad-hoc `apb_penable_apb_timer` |
| ad-hoc | `PWRITE` | `ahb_to_apb.PWRITE`. ad-hoc `apb_pwrite_apb_timer` |
| ad-hoc | `PWDATA` | `ahb_to_apb.PWDATA`. ad-hoc `apb_pwdata_apb_timer` |
| 버스 | `irq0` | `apb_event_unit.if_irq` (`timer_00_overflow`, `timer_00_output_compare` -> `irq_i[26:25]`). interconnection `apb_timer_irq0_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:timer:a0` |
| 버스 | `irq1` | `apb_event_unit.if_irq` (`timer_01_overflow`, `timer_01_output_compare` -> `irq_i[28:27]`). interconnection `apb_timer_irq1_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:timer:a1` |

### `apb_event_unit`

`aignacio:ip:apb_event_unit:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk`. 물리 포트 `HCLK` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| ad-hoc | `clk_i` | hier `core_clk` |
| 버스 | `decode` | `apb_bus.slv`의 logical `3`. absDef `asicland:if_apb:apb4_rtl:dec_r`. logical은 `PSEL_3`, `PRDATA_3`, `PREADY_3`, `PSLVERR_3` |
| ad-hoc | `PADDR` | `ahb_to_apb.PADDR[15:0]`. ad-hoc `apb_paddr_apb_event_unit` |
| ad-hoc | `PENABLE` | `ahb_to_apb.PENABLE`. ad-hoc `apb_penable_apb_event_unit` |
| ad-hoc | `PWRITE` | `ahb_to_apb.PWRITE`. ad-hoc `apb_pwrite_apb_event_unit` |
| ad-hoc | `PWDATA` | `ahb_to_apb.PWDATA`. ad-hoc `apb_pwdata_apb_event_unit` |
| 버스 | `if_irq` | `apb_uart.irq`, `gpio.irq`, `apb_timer.irq0`, `apb_timer.irq1` 연결 (`irq_i[28:23]`). `absDef aignacio:riscv_soc:apb_event_unit:if_irq` |
| ad-hoc | `irq_i[22:0]` | 상수 0. ad-hoc `apb_event_unit_irq_i_low` |
| ad-hoc | `irq_i[31:29]` | 상수 0. ad-hoc `apb_event_unit_irq_i_high` |
| 버스 | `irq_in` | legacy 미연결 (`absDef asicland:if_event:absdef_ip0:1.0`) |
| ad-hoc | `event_i` | glue. `irq_i`와 같은 32비트 식 |
| 버스 | `irq_out` | glue. `irq_o`는 `irq_signals`. CPU `irq_i`는 그 OR이고 `irq_id_i`는 최상위 1의 번호 |
| ad-hoc | `fetch_enable_i` | hier `fetch_enable_i`. ad-hoc `fetch_enable` |
| ad-hoc | `core_busy_i` | `riscv_cpu.core_busy_o`. ad-hoc `core_busy` |
| ad-hoc | `fetch_enable_o` | 연결 없음 |
| ad-hoc | `clk_gate_core_o` | 연결 없음 |

### `rst_ctrl`

`aignacio:ip:rst_ctrl_unit:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `decode` | `apb_bus.slv`의 logical `4`. absDef `asicland:if_apb:apb4_rtl:dec_r_4`. logical은 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4` |
| 버스 | `paddr` | `ahb_to_apb.paddr`. interconnection `apb_paddr_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:paddr`. RTL은 하위 16비트 |
| 버스 | `penable` | `ahb_to_apb.penable`. interconnection `apb_penable_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:penable` |
| 버스 | `pwrite` | `ahb_to_apb.pwrite`. interconnection `apb_pwrite_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:pwrite` |
| 버스 | `pwdata` | `ahb_to_apb.pwdata`. interconnection `apb_pwdata_rst_ctrl`. absDef `asicland:if_apb:apb4_rtl:pwdata` |
| ad-hoc | `rst_addr_o` | `riscv_cpu.boot_addr_i`. ad-hoc `boot_addr` |
