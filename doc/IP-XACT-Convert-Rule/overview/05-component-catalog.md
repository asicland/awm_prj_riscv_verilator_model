# component 목록

leaf는 `aignacio:ip:<module>:1.0`이다. 계층은 `aignacio:platform:riscv_soc:1.0` 하나다.

버스 인터페이스 이름의 접두 `clk_`, `rst_`는 버스 종류를 구분하기 위한 이름이다. 물리 포트 이름은 RTL 이름을 유지한다.

## 공통 규칙

- 클록 인터페이스의 busType은 `asicland:if_clock:clock:1.0`, abstraction은 `asicland:if_clock:wire_1ch:1.0`이다. logical `clk`를 RTL 클록 포트에 연결한다. 방향은 slave다. RTL에 enable 핀이 없으면 `clk_en` 포트를 만들지 않고, 연결하지 않은 사실을 description에 적는다.
- 리셋 인터페이스의 busType은 `asicland:if_reset:reset:1.0`, abstraction은 `asicland:if_reset:wire:hw`이다. logical은 `reset_hw`다. 방향은 slave다. 이 SoC의 리셋 포트는 active-low다. polarity는 description에 적고 logical 이름을 바꾸지 않는다.
- UART, JTAG, IRQ의 단방향 와이어는 [08-asicland-if-bus.md](08-asicland-if-bus.md)의 `asicland:if_wire:wire_mosi:1.0`이다.
- AHB initiator는 master, AHB target은 slave다.
- 주소 target은 memoryMap 이름 `mem`을 두고, range는 [03-soc-inventory.md](03-soc-inventory.md)의 창 크기다. baseOffset은 0이다.

## `ri5cy_ahb_wrapper`

VLNV `aignacio:platform:ri5cy_ahb_wrapper:1.0`. 인스턴스 `riscv_cpu`.

| 버스 이름 | 방향 | abstraction | 물리 포트 |
|---|---|---|---|
| `clk` | slave | `wire_1ch` | `core_clk` |
| `rst` | slave | `wire:hw` | `core_rstn` |
| `ahb_instr` | master | `ahb3lite_rtl:all` | `instr_h*` |
| `ahb_data` | master | `ahb3lite_rtl:all` | `data_h*` |
| `apu` | master | `apu_master_rtl:all` | `apu_master_*` |

AHB 물리 이름은 `instr_hsel_o`, `instr_haddr_o`, `instr_hwdata_o`, `instr_hwrite_o`, `instr_hsize_o`, `instr_hburst_o`, `instr_hprot_o`, `instr_htrans_o`, `instr_hmastlock_o`, `instr_hready_o`, `instr_hrdata_i`, `instr_hreadyout_i`, `instr_hresp_i`다. data 쪽은 `data_` 접두다.

버스로 묶지 않는 포트: `clk_en_i`, `boot_addr_i[31:0]`, `core_id_i[3:0]`, `cluster_id_i[5:0]`, `fetch_enable_i`, `core_busy_o`, `ext_perf_counters_i`, `debug_req_i`, `sec_lvl_o`, `irq_i`, `irq_id_i[4:0]`, `irq_ack_o`, `irq_id_o[4:0]`, `irq_sec_i`.

이 component의 view는 `hierarchy`이고 design은 `aignacio:platform:ri5cy_ahb_wrapper.design:1.0`이다. leaf용 fileSet은 없다. 인스턴스는 `riscv_core_i`, `instr_ahb`, `data_ahb`, `ahb_instr_filter`, `ahb_data_filter`다. 연결과 파라미터는 [design/platform/ri5cy_ahb_wrapper.md](../design/platform/ri5cy_ahb_wrapper.md)다.

## `riscv_core`

VLNV `aignacio:ip:riscv_core:1.0`. 인스턴스 `riscv_core_i`.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave, `wire_1ch` | `clk_i` |
| `rst` | slave, `wire:hw` | `rst_ni` |
| `instr` | master, `ri5cy_mem_master` | `instr_req_o`, `instr_addr_o`, `instr_gnt_i`, `instr_rvalid_i`, `instr_rdata_i` |
| `data` | master, `ri5cy_mem_master` | `data_req_o`, `data_we_o`, `data_be_o`, `data_addr_o`, `data_wdata_o`, `data_gnt_i`, `data_rvalid_i`, `data_rdata_i` |
| `apu` | master, `apu_master_rtl:all` | `apu_master_*` |

명령 포트에는 `we`, `be`, `wdata`가 없다. 파이프라인 스테이지는 이 fileSet에 남긴다.

fileSet은 `Makefile`의 `SRC_RI5CY`, `COMMON_CELLS`, `SRC_FPNEW`에서 `ips/riscv/tb/**`와 `ips/riscv/rtl/register_file_test_wrap.sv`를 뺀 것이다.

## `filter_oor`

VLNV `aignacio:ip:filter_oor:1.0`. 인스턴스 `ahb_instr_filter`, `ahb_data_filter`. component는 하나다. `riscv_soc`의 직접 인스턴스가 아니다.

`haddr`는 slave `asicland:if_ahb:ahb3lite_rtl:haddr`다. `hsel_i`는 slave, `hsel_o`는 master이고 absDef는 `asicland:if_ahb:ahb3lite_rtl:hsel`이다. `error_o`는 ad-hoc다.

fileSet: `ips/utils/filter_oor.sv`. `tb/inc/config_soc.v`는 include다.

## `dmi_jtag`

VLNV `aignacio:ip:dmi_jtag:1.0`. 인스턴스 `i_dmi_jtag`.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave | `clk_i` |
| `rst` | slave | `rst_ni` |
| `jtag_in` | slave, `wire_mosi_bit32`의 `bit0`–`bit3` | `tck_i`, `tms_i`, `td_i`, `trst_ni` |
| `tdo` | master, `wire_mosi_bit1` | `td_o` |
| `dmi` | master | `dmi_req_o`, `dmi_req_valid_o`, `dmi_req_ready_i`, `dmi_resp_i`, `dmi_resp_valid_i`, `dmi_resp_ready_o` |

ad-hoc: `testmode_i`, `dmi_rst_no`, `tdo_oe_o`.

fileSet: `ips/riscv-dbg/src/dmi_jtag.sv`, `dmi_jtag_tap.sv`, `dmi_cdc.sv`, `dm_pkg.sv`. `dm_pkg.sv`는 include 파일로 표시한다.

## `dm_top`

VLNV `aignacio:ip:dm_top:1.0`. 인스턴스 `i_dm_top`.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave | `clk_i` |
| `rst` | slave | `rst_ni` |
| `dmi` | slave | `dmi_req_i`, `dmi_req_valid_i`, `dmi_req_ready_o`, `dmi_resp_o`, `dmi_resp_valid_o`, `dmi_resp_ready_i` |
| `sb` | master | `ri5cy_mem_master`. `master_req_o`, `master_we_o`, `master_be_o`, `master_add_o`, `master_wdata_o`, `master_gnt_i`, `master_r_valid_i`, `master_r_rdata_i` |
| `sba` | slave | `ri5cy_mem_slave`. `slave_req_i`, `slave_we_i`, `slave_be_i`, `slave_addr_i`, `slave_wdata_i`, `slave_rdata_o` |

ad-hoc: `testmode_i`, `ndmreset_o`, `dmactive_o`, `debug_req_o`, `unavailable_i`, `hartinfo_i`, `dmi_rst_ni`.

`debug_req_o` 폭은 `NrHarts`다. `config`에서 hart 수를 확인한다. `riscv_soc`는 `dm_debug_req[CORE_MHARTID]`만 CPU에 연결한다.

fileSet: `Makefile` `SRC_RI5CY_DBG`에서 `dmi_jtag.sv`, `dmi_jtag_tap.sv`, `dmi_cdc.sv`를 뺀 나머지. `dm_pkg.sv`는 include다.

## `rstgen`

VLNV `aignacio:ip:rstgen:1.0`. 인스턴스 `i_rstgen_main`.

버스: `clk`=`clk_i`, `rst`=`rst_ni` slave. 출력 `rst_no`와 입력 `test_mode_i`, 열린 `init_no`는 ad-hoc이다. 이 블록의 `rst_ni`는 최상위 `reset_n`과 다르다. design이 glue 식을 적는다.

fileSet: `ips/common_cells/src/rstgen.sv`만. `ips/fpnew` 아래 사본은 넣지 않는다.

## `ri5cy_to_ahb`

VLNV `aignacio:ip:ri5cy_to_ahb:1.0`. 인스턴스 `debug_unit_ahb_master`, `instr_ahb`, `data_ahb`. component는 하나다.

| 버스 | 방향 |
|---|---|
| `clk` | slave, 물리 `clk` |
| `rst` | slave, 물리 `rstn` |
| `mem` | slave, `ri5cy_mem_master` |
| `ahb` | master, `ahb3lite_rtl:all` |

fileSet: `ips/utils/ri5cy_to_ahb.sv`.

## `ahb_to_ri5cy`

VLNV `aignacio:ip:ahb_to_ri5cy:1.0`. 인스턴스 `ahb_slave_debug_unit`.

| 버스 | 방향 |
|---|---|
| `clk` | slave |
| `rst` | slave |
| `ahb` | slave |
| `mem` | master, `ri5cy_mem_slave` |

fileSet: `ips/utils/ahb_to_ri5cy.sv`. memoryMap range는 64KB다.

## `ahb3lite_interconnect`

VLNV `aignacio:ip:ahb3lite_interconnect:1.0`. 인스턴스 `ahb_interconnect`.

RTL 주석대로, `mst_*` 포트는 AHB **slave** 인터페이스이고 `slv_*` 포트는 AHB **master** 인터페이스다.

| 버스 | IP-XACT 방향 | RTL 포트 |
|---|---|---|
| `mst0`, `mst1`, `mst2` | slave | `mst_*[n]` |
| `slv0` … `slv5` | master | `slv_*[n]` |
| `clk` | slave | `HCLK` |
| `rst` | slave | `HRESETn` |

`mst_priority`, `slv_addr_base`, `slv_addr_mask`는 버스가 아니다. 파라미터 또는 ad-hoc 포트로 둔다. 값은 [03-soc-inventory.md](03-soc-inventory.md)의 표다. `MASTERS=3`, `SLAVES=6`, 주소/데이터 폭 32.

fileSet: `ips/ahb3lite_interconnect/rtl/`의 합성 가능한 파일과 `ips/ahb3lite_pkg`의 패키지. `bench/`는 제외한다. `ahb3lite_pkg`는 include다.

## `ahb_ri5cy_rom`

VLNV `aignacio:ip:ahb_ri5cy_rom:1.0`. 인스턴스 `ahb_riscv_rom`.

`clk`=`clk`, `rst`=`rstn`, `ahb` slave. `HMASTLOCK` 물리 포트가 있다. memoryMap range 64KB. 파라미터 `JTAG_BOOT` 기본 0.

fileSet: `ips/utils/ahb_ri5cy_rom.sv`.

## `ahb_dummy`

VLNV `aignacio:ip:ahb_dummy:1.0`. 인스턴스 `printf_verilator`.

`clk`=`HCLK`, `rst`=`HRESETn`, `ahb` slave. `HMASTLOCK` 없음. memoryMap range 64KB. 데이터는 0을 돌려주고 `HREADYOUT`은 1이다. 레지스터는 없다.

fileSet: `ips/utils/ahb_dummy.sv`.

## `ahb3lite_sram1rw`

VLNV `aignacio:ip:ahb3lite_sram1rw:1.0`. 인스턴스 `instr_ram`, `data_ram`. component는 하나다.

`clk`=`HCLK`, `rst`=`HRESETn`, `ahb` slave. `HMASTLOCK` 없음.

design에서 넘기는 파라미터:

| 인스턴스 | `MEM_SIZE` | `MEM_DEPTH` | `HADDR_SIZE` | `HDATA_SIZE` | `TECHNOLOGY` | `REGISTERED_OUTPUT` |
|---|---|---|---|---|---|---|
| `instr_ram` | 0 | `` `IRAM_SIZE `` = 8192 | `` `AHB_IRAM_ADDR_WIDTH `` | 32 | `GENERIC` | `NO` |
| `data_ram` | 0 | `` `DRAM_SIZE `` = 8192 | `` `AHB_DRAM_ADDR_WIDTH `` | 32 | `GENERIC` | `NO` |

memoryMap range는 디코드 창인 1MB다. `MEM_DEPTH`와 range를 같은 수로 적지 않는다.

fileSet: `ips/ahb3lite_memory/rtl/verilog/ahb3lite_sram1rw.sv`와 그것이 인스턴스하는 `ips/memory/rtl/verilog/`의 generic RAM. 다른 TECHNOLOGY 모델은 `TECHNOLOGY` 기본이 `GENERIC`이므로 넣지 않는다. 생성 시 `ahb3lite_sram1rw.sv`의 generate를 확인해 generic 분기 파일만 넣는다.

## `ahb3lite_apb_bridge`

VLNV `aignacio:ip:ahb3lite_apb_bridge:1.0`. 인스턴스 `ahb_to_apb`.

| 버스 | 방향 | 클록/리셋 물리 |
|---|---|---|
| `ahb` | slave | `HCLK`, `HRESETn` |
| `apb` | master, `apb4_rtl` | `PCLK`, `PRESETn` |
| `decode` | master, `asicland:if_apb:apb4_rtl:dec_r_0` | `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`. `PADDR`는 이 absDef에 없다 |

AHB memoryMap range는 1MB다. 파라미터 `HADDR_SIZE=32`, `HDATA_SIZE=32`, `PADDR_SIZE=32`, `PDATA_SIZE=32`, `SYNC_DEPTH=3`.

fileSet: `ips/ahb3lite_apb_bridge/rtl/verilog/`의 브리지 RTL과 필요한 패키지. `docs/`는 제외한다.

## `apb_mux`

VLNV `aignacio:ip:apb_mux:1.0`. 인스턴스 `apb_bus`.

| 버스 | 방향 |
|---|---|
| `clk` | slave, `PCLK` |
| `rst` | slave, `PRESETn` |
| `mst` | slave, `asicland:if_apb:apb4_rtl:dec_r_0`. 물리 `MST_PSEL`, `MST_PRDATA`, `MST_PREADY`, `MST_PSLVERR`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| `slv` | master 하나, `asicland:if_apb:apb4_rtl:dec_r`. 물리 `SLV_PSEL[n]`, `SLV_PRDATA[n]`, `SLV_PREADY[n]`, `SLV_PSLVERR[n]`. logical은 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`. 이 SoC의 `n`은 0부터 4 |

`MST_PADDR`, `slv_addr`, `slv_mask`는 ad-hoc이다. `PADDR`는 이 두 absDef에 없다. 값은 APB 표와 같다. `SLAVES=5`.

fileSet: `ips/apb4_mux/rtl/verilog/apb_mux.sv`.

## `apb_gpio`

VLNV `aignacio:ip:apb_gpio:1.0`. 인스턴스 `gpio`.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave | `HCLK` |
| `rst` | slave, `asicland:if_reset:ahb_bus:hw` | `HRESETn` |
| `decode` | slave, `asicland:if_apb:apb4_rtl:dec_r_0` | `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| `paddr` | slave, `asicland:if_apb:apb4_rtl:paddr` | `PADDR`. logical은 `PADDR_0`–`PADDR_9`. `isPresent`는 `IP_ID == n` |
| `penable` | slave, `asicland:if_apb:apb4_rtl:penable` | `PENABLE`. logical은 `PENABLE_0`–`PENABLE_9`. `isPresent`는 `IP_ID == n` |
| `pwrite` | slave, `asicland:if_apb:apb4_rtl:pwrite` | `PWRITE`. logical은 `PWRITE_0`–`PWRITE_9`. `isPresent`는 `IP_ID == n` |
| `pwdata` | slave, `asicland:if_apb:apb4_rtl:pwdata` | `PWDATA`. logical은 `PWDATA_0`–`PWDATA_9`. `isPresent`는 `IP_ID == n` |
| `irq` | master, `asicland:if_intr:gpio:gpio0`의 `gpio0` | `interrupt` |

`PADDR` 폭은 파라미터 `APB_ADDR_WIDTH`이고 design 값은 16이다. GPIO 데이터 포트 `gpio_in`, `gpio_out`, `gpio_in_sync`, `gpio_dir`, `gpio_padcfg`와 `dft_cg_enable_i`는 ad-hoc이다. `gpio_in`/`gpio_out`은 32비트다.

memory map `mem`의 address block `regs` range는 `'h10000`이고 `addressUnitBits`는 8이다. 레지스터 `size`는 32이고 오프셋은 `'h00`부터 `'h44`다. 레지스터 이름은 [03-soc-inventory.md](03-soc-inventory.md)의 GPIO 표와 같다.

fileSet: `ips/apb_gpio/rtl/apb_gpio.sv`.

## `apb_uart_sv`

VLNV `aignacio:ip:apb_uart_sv:1.0`. 인스턴스 이름은 RTL과 같이 `apb_uart`이다. VHDL 인스턴스 `apb_uart_vhd`는 만들지 않는다.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave | `CLK` |
| `rst` | slave, `asicland:if_reset:ahb_bus:hw` | `RSTN` |
| `decode` | slave, `asicland:if_apb:apb4_rtl:dec_r_1` | `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`. logical은 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1` |
| `paddr` | slave, `asicland:if_apb:apb4_rtl:paddr` | `PADDR`. logical은 `PADDR_0`–`PADDR_9`. `isPresent`는 `IP_ID == n` |
| `penable` | slave, `asicland:if_apb:apb4_rtl:penable` | `PENABLE`. logical은 `PENABLE_0`–`PENABLE_9`. `isPresent`는 `IP_ID == n` |
| `pwrite` | slave, `asicland:if_apb:apb4_rtl:pwrite` | `PWRITE`. logical은 `PWRITE_0`–`PWRITE_9`. `isPresent`는 `IP_ID == n` |
| `pwdata` | slave, `asicland:if_apb:apb4_rtl:pwdata` | `PWDATA`. logical은 `PWDATA_0`–`PWDATA_9`. `isPresent`는 `IP_ID == n` |
| `rx` | slave, `wire_mosi_bit1`의 `bit0` | `rx_i` |
| `tx` | master, `wire_mosi_bit1`의 `bit0` | `tx_o` |
| `irq` | master, `asicland:if_intr:uart:uart0`의 `uart0` | `event_o` |

fileSet:

- `ips/apb_uart_sv/apb_uart.sv`
- `ips/apb_uart_sv/uart_interrupt.sv`
- `ips/apb_uart_sv/uart_rx.sv`
- `ips/apb_uart_sv/uart_tx.sv`

`apb_uart_sv.sv`와 `ips/apb_uart/`는 넣지 않는다.

## `apb_timer`

VLNV `aignacio:ip:apb_timer:1.0`. 인스턴스 `apb_timer`.

클록 `HCLK`, 리셋 `HRESETn`. `decode`는 `asicland:if_apb:apb4_rtl:dec_r` slave이고 logical은 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2`다. `apb`는 `asicland:if_apb:apb4_rtl:core` slave이고 `PADDR`, `PWDATA`, `PWRITE`, `PENABLE`다. IRQ master는 `asicland:if_intr:timer_4irq:1.0`의 `timer0_0`–`timer0_3` 물리 `irq_o[3:0]`다. `TIMER_CNT` 기본 2. `APB_ADDR_WIDTH` design 값 16.

fileSet: `ips/utils/apb_timer/`에서 이 모듈이 인스턴스하는 RTL만. 테스트 파일은 제외한다.

## `apb_event_unit`

VLNV `aignacio:ip:apb_event_unit:1.0`. 인스턴스 `apb_event_unit`.

| 버스 | 방향 | 물리 |
|---|---|---|
| `clk` | slave | `HCLK` |
| `rst` | slave | `HRESETn` |
| `decode` | slave, `asicland:if_apb:apb4_rtl:dec_r` | `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`. logical은 `PSEL_3`, `PRDATA_3`, `PREADY_3`, `PSLVERR_3` |
| `apb` | slave, `asicland:if_apb:apb4_rtl:core` | `PADDR`, `PWDATA`, `PWRITE`, `PENABLE` |
| `irq_in` | slave, `asicland:if_event:absdef_ip0:1.0`의 `event0_irq_ik` | `irq_i` |
| `irq_out` | master, `asicland:if_event:absdef_ip0:1.0`의 `event0_irq_ok` | `irq_o` |

`clk_i`, `event_i[31:0]`, `fetch_enable_i`, `fetch_enable_o`, `clk_gate_core_o`, `core_busy_i`는 ad-hoc이다. `event_i`는 RTL에서 `irq_i`와 같은 값이다.

fileSet: `ips/apb_event_unit/apb_event_unit.sv`와 `ips/apb_event_unit/include/defines_event_unit.sv`. define 파일은 include다.

## `rst_ctrl_unit`

VLNV `aignacio:ip:rst_ctrl_unit:1.0`. 인스턴스 `rst_ctrl`.

클록 `PCLK`, 리셋 `RESETn`, APB slave. `rst_addr_o[31:0]`는 ad-hoc이다. `DEFAULT_BOOT_ADDR`는 `32'h1A00_0000`이다.

fileSet: `ips/utils/rst_ctrl_unit.sv`.

## `riscv_soc`

VLNV `aignacio:platform:riscv_soc:1.0`.

최상위 버스:

| 이름 | 방향 | abstraction | 물리 |
|---|---|---|---|
| `core_clk` | slave | `wire_1ch` | `core_clk` |
| `periph_clk` | slave | `wire_1ch` | `periph_clk` |
| `reset_n` | slave | `wire:hw` | `reset_n` |
| `serial_rx` | slave | `wire_mosi_bit1` | `rx_i` |
| `serial_tx` | master | `wire_mosi_bit1` | `tx_o` |
| `jtag_in` | slave | `wire_mosi_bit32`의 `bit0`–`bit3` | `jtag_tck`, `jtag_tms`, `jtag_tdi`, `jtag_trstn` |
| `jtag_tdo` | master | `wire_mosi_bit1` | `jtag_tdo` |

`fetch_enable_i`, `gpio_out[11:0]`, `gpio_in[3:0]`는 ad-hoc이다. GPIO를 핀 버스로 승격하지 않는다. 폭과 연결식이 RTL과 다르기 때문이다.

이 component의 view는 `hierarchy`이고 design은 `aignacio:platform:riscv_soc.design:1.0`이다. leaf용 fileSet은 없다.
