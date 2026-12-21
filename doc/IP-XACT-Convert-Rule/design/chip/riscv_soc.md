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
| `core_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `aignacio:riscv_soc:riscv_soc:core_clk` | CPU·AHB·SRAM·bridge·mux·event·rst_ctrl·rstgen 클럭 logical |
| `periph_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `aignacio:riscv_soc:riscv_soc:peri_clk` | `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk` |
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
| `core_clk` | slave | `asicland:if_clock:clock:1.0` / `aignacio:riscv_soc:riscv_soc:core_clk` | `core_clk` | required logical 7개 |
| `periph_clk` | slave | `asicland:if_clock:clock:1.0` / `aignacio:riscv_soc:riscv_soc:peri_clk` | `periph_clk` | `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk` |
| `reset_n` | slave | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_n` | `reset_hw` |
| `serial_rx` | slave | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `rx_i` | `bit0` |
| `serial_tx` | master | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `tx_o` | `bit0` |
| `jtag_in` | slave | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `jtag_tck`, `jtag_tms`, `jtag_tdi`, `jtag_trstn` | `bit0`–`bit3` |
| `jtag_tdo` | master | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `jtag_tdo` | `bit0` |

`core_clk`는 absDef `aignacio:riscv_soc:riscv_soc:core_clk`이고, `periph_clk`는 absDef `aignacio:riscv_soc:riscv_soc:peri_clk`다. 각 absDef의 required logical은 해당 물리 핀에 portMap한다. 클럭 logical은 master 출력, slave 입력이다. IP-XACT design에서는 gpio·uart·timer 클록이 hier `periph_clk`에 연결된다. RTL 기본값 `USE_SAME_CLOCK_CORE_PERIPH=1`이면 APB 클록 mux는 여전히 `core_clk`를 고른다.

`reset_hw`는 master 출력, slave 입력이다. `reset_n`은 active-low이고 polarity는 description에 적는다. `wire:hw`에는 `reset_sw`가 없다.

`wire_mosi`의 비트는 master 출력, slave 입력이다. `serial_rx`와 `serial_tx`를 한 인터페이스에 넣지 않는다. `jtag_in`과 `jtag_tdo`도 나눈다. `wire_mosi_bit32`의 `bit4`부터 `bit31`은 핀이 없으므로 portMap에서 뺀다. `bit0` presence는 `wire_mosi_bit1`에서 optional이다.

`fetch_enable_i`, `gpio_out[11:0]`, `gpio_in[3:0]`는 ad-hoc이다. GPIO를 핀 버스로 올리지 않는다.

`riscv_cpu.apu`는 `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` master다. 이 버스는 `chip` 경계로 나가지 않는다. interconnection을 만들지 않는다. 입력 logical은 상수 0이고 출력 logical은 열린다. `artix_wrapper`에도 이 포트가 없다.

인스턴스별 연결은 아래다. 버스 묶음과 glue 목록은 [06-design-connections.md](../../overview/06-design-connections.md)다. `irq_id` 루프, `dm_gnt`/`dm_rvalid`, 리셋 AND, `gpio_in` 패딩은 component로 만들지 않는다.

## 인스턴스별 연결

hier는 `aignacio:chip:riscv_soc:1.0`의 경계다. interconnection `core_clk`는 hier `core_clk`와 CPU·AHB·SRAM·bridge·mux·event·rst_ctrl·rstgen 클록을 묶는다. interconnection `periph_clk`는 hier `periph_clk`와 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`를 묶는다. RTL 파라미터 `USE_SAME_CLOCK_CORE_PERIPH`가 0일 때 RTL은 APB 쪽 클록만 `periph_clk`로 바꾼다.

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
| 버스 | `hsel` | `ahb_interconnect.mst2`. interconnection `ahb_m2`. RTL의 `hsel_o`는 `ahb_interconnect.mst2`의 `HSEL`. absDef `asicland:if_ahb:ahb3lite:HSEL0` |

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
| 버스 | `mst2` | `debug_unit_ahb_master.ahb`, `debug_unit_ahb_master.hsel`. interconnection `ahb_m2` |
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
| 버스 | `if_apb_w` | `apb_bus.paddr`, `gpio.if_apb_w`, `apb_uart.if_apb_w`, `apb_timer.if_apb_w`, `apb_event_unit.if_apb_w`, `rst_ctrl.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. logical은 `apb3_00_PWRITE`, `apb3_00_PWDATA`, `apb3_00_PENABLE`, `apb3_00_PADDR` |
| 버스 | `if_apb_r` | `apb_bus.if_apb_r`. interconnection `apb_mst_if_apb_r`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_r`. logical은 `apb3_00_PSEL`, `apb3_00_PRDATA`, `apb3_00_PREADY`, `apb3_00_PSLVERR` |
| ad-hoc | `PPROT` | 슬레이브에 연결하지 않는다 |
| ad-hoc | `PSTRB` | 슬레이브에 연결하지 않는다 |

### `apb_bus`

`aignacio:ip:apb_mux:1.0`. `PENABLE`, `PWRITE`, `PWDATA` 포트는 없다. slave `if_apb_r`는 `MST_PSEL`/`MST_PRDATA`/`MST_PREADY`/`MST_PSLVERR`다. `paddr`는 `MST_PADDR`이고 absDef는 `asicland:if_apb:apb3:PADDR0`다. master는 `slv0_if_apb_r`부터 `slv4_if_apb_r`다. logical은 `apb3_00_*`다. `n=0`은 `gpio`, `n=1`은 `apb_uart`, `n=2`는 `apb_timer`, `n=3`은 `apb_event_unit`, `n=4`는 `rst_ctrl`다. `slv_addr`, `slv_mask`는 ad-hoc이다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `if_apb_r` | `ahb_to_apb.if_apb_r`. interconnection `apb_mst_if_apb_r`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_r` |
| 버스 | `paddr` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `asicland:if_apb:apb3:PADDR0`. logical은 `apb3_00_PADDR` |
| 버스 | `slv0_if_apb_r` … `slv4_if_apb_r` | `n=0` `gpio`, `n=1` `apb_uart`, `n=2` `apb_timer`, `n=3` `apb_event_unit`, `n=4` `rst_ctrl`의 `if_apb_r`. interconnection `apb_slv0_gpio_if_apb_r` 등. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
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
| 버스 | `clk` | hier `periph_clk`. interconnection `periph_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `if_apb_w` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. `PADDR` 물리 폭은 16 |
| 버스 | `if_apb_r` | `apb_bus.slv0_if_apb_r`. interconnection `apb_slv0_gpio_if_apb_r`. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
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
| 버스 | `clk` | hier `periph_clk`. interconnection `periph_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `rx` | hier `serial_rx`. interconnection `serial_rx` |
| 버스 | `tx` | hier `serial_tx`. interconnection `serial_tx` |
| 버스 | `if_apb_w` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. `PADDR` 물리 폭은 16 |
| 버스 | `if_apb_r` | `apb_bus.slv1_if_apb_r`. interconnection `apb_slv1_apb_uart_if_apb_r`. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
| 버스 | `irq` | `apb_event_unit.if_irq` (`uart_00` -> `irq_i[23]`). interconnection `apb_uart_irq_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:uart:a0` |

### `apb_timer`

`aignacio:ip:apb_timer:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `periph_clk`. interconnection `periph_clk` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| 버스 | `if_apb_w` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. `PADDR` 물리 폭은 16 |
| 버스 | `if_apb_r` | `apb_bus.slv2_if_apb_r`. interconnection `apb_slv2_apb_timer_if_apb_r`. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
| 버스 | `irq0` | `apb_event_unit.if_irq` (`timer_00_overflow`, `timer_00_output_compare` -> `irq_i[26:25]`). interconnection `apb_timer_irq0_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:timer:a0` |
| 버스 | `irq1` | `apb_event_unit.if_irq` (`timer_01_overflow`, `timer_01_output_compare` -> `irq_i[28:27]`). interconnection `apb_timer_irq1_to_apb_event_unit_if_irq`. `absDef asicland:if_irq:timer:a1` |

### `apb_event_unit`

`aignacio:ip:apb_event_unit:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `core_clk`. interconnection `core_clk`. 물리 포트 `HCLK` |
| 버스 | `rst` | hier `reset_n`. interconnection `reset_n` |
| ad-hoc | `clk_i` | hier `core_clk` |
| 버스 | `if_apb_w` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. `PADDR` 물리 폭은 16 |
| 버스 | `if_apb_r` | `apb_bus.slv3_if_apb_r`. interconnection `apb_slv3_apb_event_unit_if_apb_r`. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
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
| 버스 | `if_apb_w` | `ahb_to_apb.if_apb_w`. interconnection `apb_if_apb_w`. absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`. `PADDR` 물리 폭은 32 |
| 버스 | `if_apb_r` | `apb_bus.slv4_if_apb_r`. interconnection `apb_slv4_rst_ctrl_if_apb_r`. absDef `aignacio:riscv_soc:apb_bus:if_apb_r` |
| ad-hoc | `rst_addr_o` | `riscv_cpu.boot_addr_i`. ad-hoc `boot_addr` |
