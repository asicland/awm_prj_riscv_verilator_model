# `apb_mux`

flat component. VLNV `aignacio:ip:apb_mux:1.0`. `chip` `riscv_soc` 인스턴스 `apb_bus`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `PADDR_SIZE` | 8 | `` `APB_PADDR_SIZE ``, 32 |
| `PDATA_SIZE` | 8 | `` `APB_PDATA_SIZE ``, 32 |
| `SLAVES` | 8 | `` `APB_SLAVES_NUM ``, 5 |

배열 포트의 칸 수는 `SLAVES`다.

## 역할

APB 주소 디코더다. `ahb_to_apb`와 APB 슬레이브 다섯 개 사이에 있다. 마스터의 `MST_PSEL`과 `MST_PADDR`를 받아, 칸마다 `slv_addr`와 `slv_mask`로 주소를 비교한다. 맞는 칸의 `SLV_PSEL`만 1이다.

```
SLV_PSEL[s] = MST_PSEL & ((MST_PADDR & slv_mask[s]) == (slv_addr[s] & slv_mask[s]))
```

슬레이브 `PRDATA`, `PREADY`, `PSLVERR`는 그 칸의 `SLV_PSEL`이 1일 때만 모은다. 비트 OR로 `MST_PRDATA`, `MST_PREADY`, `MST_PSLVERR`를 만든다. `PENABLE`, `PWRITE`, `PWDATA`, `PPROT`, `PSTRB`는 이 모듈을 거치지 않고 `ahb_to_apb`에서 슬레이브로 간다.

`riscv_soc`의 `SLAVES`는 5다. 베이스는 `32'h40000000`부터 `32'h10000` 간격이고, 마스크는 `32'hFFFF0000`이다.

| 칸 | 베이스 | 슬레이브 |
|---|---|---|
| 0 | `32'h40000000` | `gpio` |
| 1 | `32'h40010000` | `apb_uart` |
| 2 | `32'h40020000` | `apb_timer` |
| 3 | `32'h40030000` | `apb_event_unit` |
| 4 | `32'h40040000` | `rst_ctrl` |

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

클록과 리셋은 slave다. APB는 busDef `asicland:if_apb:apb:1.0`이다. slave `if_apb_r`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_r`이고 `MST_PSEL`/`MST_PRDATA`/`MST_PREADY`/`MST_PSLVERR`를 매핑한다. `paddr`는 `asicland:if_apb:apb3:PADDR0`이고 `MST_PADDR`를 `apb3_00_PADDR`에 매핑한다. master는 `slv0_if_apb_r`부터 `slv4_if_apb_r`이고 absDef는 `aignacio:riscv_soc:apb_bus:if_apb_r`다. `n=0` gpio, `n=1` uart, `n=2` timer, `n=3` event, `n=4` rst_ctrl. 배열 칸 portMap은 `partSelect`/`index`를 유지한다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `PCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:apb_ss_hclk0` | `cpu_00_apb_ss_hclk` |
| `PRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `MST_PSEL` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `apb3_00_PSEL` |
| `MST_PRDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `apb3_00_PRDATA` |
| `MST_PREADY` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `apb3_00_PREADY` |
| `MST_PSLVERR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `apb3_00_PSLVERR` |
| `MST_PADDR` | `asicland:if_apb:apb:1.0` / `asicland:if_apb:apb3:PADDR0` | `apb3_00_PADDR` |
| `SLV_PSEL[n]` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL` |
| `SLV_PRDATA[n]` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PRDATA` |
| `SLV_PREADY[n]` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PREADY` |
| `SLV_PSLVERR[n]` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSLVERR` |

`PRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `slv_addr`, `slv_mask`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb4_mux/rtl/verilog/apb_mux.sv` | 이 모듈 |
