# `ahb3lite_sram1rw`

flat component. VLNV `aignacio:ip:ahb3lite_sram1rw:1.0`. component는 하나이고 인스턴스는 `instr_ram`, `data_ram` 둘이다.

| 파라미터 | `instr_ram` | `data_ram` |
|---|---|---|
| `MEM_SIZE` | 0 | 0 |
| `MEM_DEPTH` | `` `IRAM_SIZE `` = 8192 | `` `DRAM_SIZE `` = 8192 |
| `HADDR_SIZE` | `` `AHB_IRAM_ADDR_WIDTH `` | `` `AHB_DRAM_ADDR_WIDTH `` |
| `HDATA_SIZE` | 32 | 32 |
| `TECHNOLOGY` | `GENERIC` | `GENERIC` |
| `REGISTERED_OUTPUT` | `NO` | `NO` |

`HMASTLOCK` 포트는 없다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HRESETn` | in | 1 |
| `HCLK` | in | 1 |
| `HSEL` | in | 1 |
| `HADDR` | in | `HADDR_SIZE` |
| `HWDATA` | in | `HDATA_SIZE` |
| `HRDATA` | out | `HDATA_SIZE` |
| `HWRITE` | in | 1 |
| `HSIZE` | in | 3 |
| `HBURST` | in | 3 |
| `HPROT` | in | 4 |
| `HTRANS` | in | 2 |
| `HREADYOUT` | out | 1 |
| `HREADY` | in | 1 |
| `HRESP` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. AHB 인터페이스 이름은 `ahb`이고 role은 slave다. abstraction은 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`이다. `instr_ram`과 `data_ram`이 이 표 하나를 쓴다. 그 logical presence는 required다. `HADDR`의 물리 폭은 `HADDR_SIZE`, `HWDATA`와 `HRDATA`의 물리 폭은 `HDATA_SIZE`다. logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `HSEL` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HSEL` |
| `HADDR` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HADDR` |
| `HWDATA` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HWDATA` |
| `HRDATA` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HRDATA` |
| `HWRITE` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HWRITE` |
| `HSIZE` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HSIZE` |
| `HBURST` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HBURST` |
| `HPROT` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HPROT` |
| `HTRANS` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HTRANS` |
| `HREADYOUT` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HREADYOUT` |
| `HREADY` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HREADY` |
| `HRESP` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `HRESP` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `rst`는 `asicland:if_reset:ahb_bus:hw`다. `ahb_bus_hresetn_sw`는 illegal이고 portMap에 없다. `HMASTLOCK`은 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`에서 illegal이다. memory map `mem`의 address block `window` range는 `'h100000`이다. `addressUnitBits`는 8이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `TECHNOLOGY`가 `GENERIC`이므로 N3X, N3XS 모델은 넣지 않는다.

| 파일 | 역할 |
|---|---|
| `ips/ahb3lite_memory/rtl/verilog/ahb3lite_sram1rw.sv` | 이 모듈. `rl_ram_1r1w`를 인스턴스 |
| `ips/memory/rtl/verilog/rl_ram_1r1w.sv` | technology 분기 |
| `ips/memory/rtl/verilog/rl_ram_1r1w_generic.sv` | `GENERIC` 분기 |
