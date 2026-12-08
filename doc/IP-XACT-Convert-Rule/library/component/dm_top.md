# `dm_top`

flat component. VLNV `aignacio:ip:dm_top:1.0`. `chip` `riscv_soc` 인스턴스 `i_dm_top`.

| 파라미터 | design 값 |
|---|---|
| `NrHarts` | `` `N_OF_HARTS `` |
| `BusWidth` | `` `AHB_HADDR_SIZE ``, 32 |
| `SelectableHarts` | `` `SELECTABLE_HARTS `` |

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk_i` | in | 1 |
| `rst_ni` | in | 1 |
| `testmode_i` | in | 1 |
| `ndmreset_o` | out | 1 |
| `dmactive_o` | out | 1 |
| `debug_req_o` | out | `NrHarts` |
| `unavailable_i` | in | `NrHarts` |
| `hartinfo_i` | in | `dm::hartinfo_t` × `NrHarts`. struct는 32비트 |
| `slave_req_i` | in | 1 |
| `slave_we_i` | in | 1 |
| `slave_addr_i` | in | `BusWidth` |
| `slave_be_i` | in | `BusWidth/8` |
| `slave_wdata_i` | in | `BusWidth` |
| `slave_rdata_o` | out | `BusWidth` |
| `master_req_o` | out | 1 |
| `master_add_o` | out | `BusWidth` |
| `master_we_o` | out | 1 |
| `master_wdata_o` | out | `BusWidth` |
| `master_be_o` | out | `BusWidth/8` |
| `master_gnt_i` | in | 1 |
| `master_r_valid_i` | in | 1 |
| `master_r_rdata_i` | in | `BusWidth` |
| `dmi_rst_ni` | in | 1 |
| `dmi_req_valid_i` | in | 1 |
| `dmi_req_ready_o` | out | 1 |
| `dmi_req_i` | in | `dm::dmi_req_t`, 41 |
| `dmi_resp_valid_o` | out | 1 |
| `dmi_resp_ready_i` | in | 1 |
| `dmi_resp_o` | out | `dm::dmi_resp_t`, 34 |

## IP-XACT 버스

클록과 리셋은 slave다. `dmi`는 `dmi_link` slave다. `sb`는 `ri5cy_mem_master` master다. `sba`는 `ri5cy_mem_slave` slave이고 `gnt`, `rvalid` logical은 이 쪽에 없다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk_i` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `rst_ni` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `dmi_req_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req` |
| `dmi_req_valid_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req_valid` |
| `dmi_req_ready_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req_ready` |
| `dmi_resp_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp` |
| `dmi_resp_valid_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp_valid` |
| `dmi_resp_ready_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp_ready` |
| `master_req_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `req` |
| `master_we_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `we` |
| `master_be_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `be` |
| `master_add_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `addr` |
| `master_wdata_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `wdata` |
| `master_gnt_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `gnt` |
| `master_r_valid_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rvalid` |
| `master_r_rdata_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rdata` |
| `slave_req_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `req` |
| `slave_we_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `we` |
| `slave_be_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `be` |
| `slave_addr_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `addr` |
| `slave_wdata_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `wdata` |
| `slave_rdata_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_slave:1.0` | `rdata` |

`rst_ni`는 active-low다. polarity는 리셋 인터페이스 description에 적는다. `rst`는 `asicland:if_reset:ahb_bus:hw`다. `ahb_bus_hresetn_sw`는 illegal이고 portMap에 없다. `testmode_i`, `ndmreset_o`, `dmactive_o`, `debug_req_o`, `unavailable_i`, `hartinfo_i`, `dmi_rst_ni`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `dmi_jtag.sv`, `dmi_jtag_tap.sv`, `dmi_cdc.sv`는 이 component에 넣지 않는다.

| 파일 | 역할 |
|---|---|
| `ips/riscv-dbg/src/dm_top.sv` | 이 모듈 |
| `ips/riscv-dbg/src/dm_csrs.sv` | `i_dm_csrs` |
| `ips/riscv-dbg/src/dm_sba.sv` | `i_dm_sba` |
| `ips/riscv-dbg/src/dm_mem.sv` | `i_dm_mem` |
| `ips/riscv-dbg/debug_rom/debug_rom.sv` | `dm_mem`의 `i_debug_rom` |
| `ips/riscv-dbg/src/dm_pkg.sv` | include |
