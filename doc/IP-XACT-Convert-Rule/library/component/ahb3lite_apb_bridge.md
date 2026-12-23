# `ahb3lite_apb_bridge`

flat component. VLNV `aignacio:ip:ahb3lite_apb_bridge:1.0`. `chip` `riscv_soc` 인스턴스 `ahb_to_apb`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `HADDR_SIZE` | 32 | `` `AHB_HADDR_SIZE `` |
| `HDATA_SIZE` | 32 | `` `AHB_HDATA_SIZE `` |
| `PADDR_SIZE` | 10 | `` `APB_PADDR_SIZE ``, 32 |
| `PDATA_SIZE` | 8 | `` `APB_PDATA_SIZE ``, 32 |
| `SYNC_DEPTH` | 3 | 3 |
| `IP_ID` | 0 | 0. `parameterId` `IP_ID`, `resolve` `user`, `type` `longint` |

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
| `HMASTLOCK` | in | 1 |
| `HREADYOUT` | out | 1 |
| `HREADY` | in | 1 |
| `HRESP` | out | 1 |
| `PRESETn` | in | 1 |
| `PCLK` | in | 1 |
| `PSEL` | out | 1 |
| `PENABLE` | out | 1 |
| `PPROT` | out | 3 |
| `PWRITE` | out | 1 |
| `PSTRB` | out | `PDATA_SIZE/8` |
| `PADDR` | out | `PADDR_SIZE` |
| `PWDATA` | out | `PDATA_SIZE` |
| `PRDATA` | in | `PDATA_SIZE` |
| `PREADY` | in | 1 |
| `PSLVERR` | in | 1 |

## IP-XACT 버스

`clk`와 `rst`는 `HCLK`, `HRESETn`의 slave다. `clk_apb`와 `rst_apb`는 `PCLK`, `PRESETn`의 slave다. 둘 다 `ahb_bus` absDef를 쓴다. `ahb`는 AHB slave이고 abstraction은 `asicland:if_ahb:ahb3lite:a0`이다. logical은 `ahb3lite_00_*`다. `HMASTLOCK`을 포함한다. `apb`는 `asicland:if_apb:apb3:a0` master다. `PPROT`와 `PSTRB`는 portMap에 넣지 않는다. `if_apb_w`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_w` master이고 `PWRITE`/`PWDATA`/`PENABLE`/`PADDR`를 매핑한다. `if_apb_r`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_r` master이고 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`를 매핑한다. memory map `mem`의 address block `window` range는 `'h100000`이다. `addressUnitBits`는 8이다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:ahb_bus_hclk0` | `cpu_00_ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:apb_ss_hclk0` | `cpu_00_apb_ss_hclk` |
| `PRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `HSEL` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSEL` |
| `HADDR` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HADDR` |
| `HWDATA` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWDATA` |
| `HRDATA` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRDATA` |
| `HWRITE` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWRITE` |
| `HSIZE` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSIZE` |
| `HBURST` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HBURST` |
| `HPROT` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HPROT` |
| `HTRANS` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HTRANS` |
| `HMASTLOCK` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HMASTLOCK` |
| `HREADYOUT` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADYOUT` |
| `HREADY` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADY` |
| `HRESP` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRESP` |
| `PSEL` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_r` (`if_apb_r`) | `apb3_00_PSEL` |
| `PENABLE` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_w` (`if_apb_w`) | `apb3_00_PENABLE` |
| `PWRITE` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_w` (`if_apb_w`) | `apb3_00_PWRITE` |
| `PADDR` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_w` (`if_apb_w`) | `apb3_00_PADDR` |
| `PWDATA` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_w` (`if_apb_w`) | `apb3_00_PWDATA` |
| `PRDATA` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_r` (`if_apb_r`) | `apb3_00_PRDATA` |
| `PREADY` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_r` (`if_apb_r`) | `apb3_00_PREADY` |
| `PSLVERR` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:a0` (`apb`) 및 `aignacio:riscv_soc:ahb_to_apb:if_apb_r` (`if_apb_r`) | `apb3_00_PSLVERR` |
| `PPROT` | 없음. portMap에 넣지 않는다 | |
| `PSTRB` | 없음. portMap에 넣지 않는다 | |

`HRESETn`과 `PRESETn`은 active-low다. polarity는 각 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 두 리셋 portMap 모두에서 뺀다. design의 `PADDR_SIZE`와 `PDATA_SIZE`는 32라 logical 폭과 같다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `docs/`는 넣지 않는다. 하위 모듈 인스턴스는 없다. `ahb3lite_pkg`를 import한다.

| 파일 | 역할 |
|---|---|
| `ips/ahb3lite_apb_bridge/rtl/verilog/ahb3lite_apb_bridge.sv` | 이 모듈 |
| `ips/ahb3lite_pkg/rtl/verilog/ahb3lite_pkg.sv` | import `ahb3lite_pkg` |
