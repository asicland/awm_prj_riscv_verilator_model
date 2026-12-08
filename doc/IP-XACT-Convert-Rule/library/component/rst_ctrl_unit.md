# `rst_ctrl_unit`

flat component. VLNV `aignacio:ip:rst_ctrl_unit:1.0`. `chip` `riscv_soc` 인스턴스 `rst_ctrl`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `PADDR_SIZE` | 32 | `` `APB_PADDR_SIZE `` |
| `PDATA_SIZE` | 32 | `` `APB_PDATA_SIZE `` |
| `DEFAULT_BOOT_ADDR` | `32'h1A00_0000` | `32'h1A00_0000` |
| `IP_ID` | 0 | 0. `parameterId` `IP_ID`, `resolve` `user`, `type` `longint` |

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `PCLK` | in | 1 |
| `RESETn` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PADDR` | in | `PADDR_SIZE` |
| `PWDATA` | in | `PDATA_SIZE` |
| `PWRITE` | in | 1 |
| `PRDATA` | out | `PDATA_SIZE` |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `rst_addr_o` | out | 32 |

## IP-XACT 버스

클록과 리셋은 slave다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r_4` slave이고 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`다. logical은 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4`다. 이 인터페이스는 `IP_ID`를 쓰지 않는다. 그 네 신호의 나머지 인덱스는 이 인터페이스에 핀이 없으므로 portMap에 넣지 않는다. `PADDR_n`은 이 absDef에 없다. `paddr`, `penable`, `pwrite`, `pwdata`는 포트별 `apb4_rtl` slave다. 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `PPROT`와 `PSTRB`는 이 인터페이스에 없다. design의 `PADDR_SIZE`와 `PDATA_SIZE`는 32라 logical 폭과 같다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `PCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `RESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PSEL` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_4` | `PSEL_4` |
| `PRDATA` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_4` | `PRDATA_4` |
| `PREADY` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_4` | `PREADY_4` |
| `PSLVERR` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_4` | `PSLVERR_4` |
| `PADDR` | `asicland:if_apb:apb4_rtl:paddr` | `PADDR_0`–`PADDR_9` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:penable` | `PENABLE_0`–`PENABLE_9` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:pwrite` | `PWRITE_0`–`PWRITE_9` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:pwdata` | `PWDATA_0`–`PWDATA_9` |

`RESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `rst_addr_o`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/rst_ctrl_unit.sv` | 이 모듈 |
