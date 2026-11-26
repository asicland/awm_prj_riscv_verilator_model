# `ri5cy_to_ahb`

flat component. VLNV `aignacio:ip:ri5cy_to_ahb:1.0`. component는 하나다.

| 인스턴스 | design |
|---|---|
| `debug_unit_ahb_master` | `chip` `riscv_soc` |
| `instr_ahb` | `platform` `ri5cy_ahb_wrapper` |
| `data_ahb` | `platform` `ri5cy_ahb_wrapper` |

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `AHB_ADDR_WIDTH` | 32 | `` `AHB_HADDR_SIZE `` |
| `AHB_DATA_WIDTH` | 32 | `` `AHB_HDATA_SIZE `` |

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk` | in | 1 |
| `rstn` | in | 1 |
| `req_i` | in | 1 |
| `we_i` | in | 1 |
| `be_i` | in | 4 |
| `addr_i` | in | 32 |
| `wdata_i` | in | 32 |
| `gnt_o` | out | 1 |
| `rvalid_o` | out | 1 |
| `rdata_o` | out | 32 |
| `hsel_o` | out | 1 |
| `haddr_o` | out | `AHB_ADDR_WIDTH` |
| `hwdata_o` | out | `AHB_DATA_WIDTH` |
| `hwrite_o` | out | 1 |
| `hsize_o` | out | 3 |
| `hburst_o` | out | 3 |
| `hprot_o` | out | 4 |
| `htrans_o` | out | 2 |
| `hmastlock_o` | out | 1 |
| `hready_o` | out | 1 |
| `hrdata_i` | in | `AHB_DATA_WIDTH` |
| `hreadyout_i` | in | 1 |
| `hresp_i` | in | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. `mem`은 `ri5cy_mem_master` slave다. `ahb`는 AHB master다. master의 `onMaster` 방향이 AHB 물리 방향과 같다. logical presence는 required다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `rstn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `req_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `req` |
| `we_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `we` |
| `be_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `be` |
| `addr_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `addr` |
| `wdata_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `wdata` |
| `gnt_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `gnt` |
| `rvalid_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rvalid` |
| `rdata_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rdata` |
| `hsel_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSEL` |
| `haddr_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HADDR` |
| `hwdata_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWDATA` |
| `hwrite_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWRITE` |
| `hsize_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSIZE` |
| `hburst_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HBURST` |
| `hprot_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HPROT` |
| `htrans_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HTRANS` |
| `hmastlock_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HMASTLOCK` |
| `hready_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADY` |
| `hrdata_i` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRDATA` |
| `hreadyout_i` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADYOUT` |
| `hresp_i` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRESP` |

`rstn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 이 모듈에 핀이 없으므로 portMap에 넣지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/ri5cy_to_ahb.sv` | 이 모듈 |
