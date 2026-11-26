# `apb_mux`

flat component. VLNV `aignacio:ip:apb_mux:1.0`. `chip` `riscv_soc` 인스턴스 `apb_bus`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `PADDR_SIZE` | 8 | `` `APB_PADDR_SIZE ``, 32 |
| `PDATA_SIZE` | 8 | `` `APB_PDATA_SIZE ``, 32 |
| `SLAVES` | 8 | `` `APB_SLAVES_NUM ``, 5 |

배열 포트의 칸 수는 `SLAVES`다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `PRESETn` | in | 1 |
| `PCLK` | in | 1 |
| `MST_PSEL` | in | 1 |
| `MST_PADDR` | in | `PADDR_SIZE` |
| `MST_PRDATA` | out | `PDATA_SIZE` |
| `MST_PREADY` | out | 1 |
| `MST_PSLVERR` | out | 1 |
| `slv_addr` | in | `PADDR_SIZE` × `SLAVES` |
| `slv_mask` | in | `PADDR_SIZE` × `SLAVES` |
| `SLV_PSEL` | out | 1 × `SLAVES` |
| `SLV_PRDATA` | in | `PDATA_SIZE` × `SLAVES` |
| `SLV_PREADY` | in | 1 × `SLAVES` |
| `SLV_PSLVERR` | in | 1 × `SLAVES` |

`PENABLE`, `PWRITE`, `PWDATA`, `PPROT`, `PSTRB` 포트는 없다.

## IP-XACT 버스

클록과 리셋은 slave다. `mst`는 `apb4_decode_rtl` slave 하나다. `slv0`부터 `slv4`는 `apb4_decode_rtl` master다. `n`은 0부터 4다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `PCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `PRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `MST_PSEL` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PSEL` |
| `MST_PADDR` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PADDR` |
| `MST_PRDATA` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PRDATA` |
| `MST_PREADY` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PREADY` |
| `MST_PSLVERR` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PSLVERR` |
| `SLV_PSEL[n]` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PSEL` |
| `SLV_PRDATA[n]` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PRDATA` |
| `SLV_PREADY[n]` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PREADY` |
| `SLV_PSLVERR[n]` | `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0` | `PSLVERR` |

`PRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `slv_addr`와 `slv_mask`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb4_mux/rtl/verilog/apb_mux.sv` | 이 모듈 |
