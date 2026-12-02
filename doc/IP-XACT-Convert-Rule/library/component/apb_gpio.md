# `apb_gpio`

flat component. VLNV `aignacio:ip:apb_gpio:1.0`. `chip` `riscv_soc` 인스턴스 `gpio`.

파라미터 `APB_ADDR_WIDTH` 기본값 12. design 값은 `` `APB_ADDR_WIDTH ``, 16이다. 파라미터 `IP_ID`는 `parameterId` `IP_ID`, `resolve` `user`, `type` `longint`, 값 `0`이다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HCLK` | in | 1 |
| `HRESETn` | in | 1 |
| `dft_cg_enable_i` | in | 1 |
| `PADDR` | in | `APB_ADDR_WIDTH` |
| `PWDATA` | in | 32 |
| `PWRITE` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PRDATA` | out | 32 |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `gpio_in` | in | 32 |
| `gpio_in_sync` | out | 32 |
| `gpio_out` | out | 32 |
| `gpio_dir` | out | 32 |
| `gpio_padcfg` | out | 32 × 6 |
| `interrupt` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r` slave이고 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`다. `IP_ID`를 쓰지 않는다. 나머지 인덱스는 portMap에 넣지 않는다. `apb`는 `asicland:if_apb:apb4_rtl:core` slave이고 `PADDR`, `PWDATA`, `PWRITE`, `PENABLE`다. `irq`는 `asicland:if_intr:gpio:1.0`의 `gpio0` master다. `PPROT_n`과 `PSTRB_n`은 `illegal`이라 portMap에서 뺀다. `apb`의 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb4_rtl:core` | `PADDR_0`–`PADDR_9` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:core` | `PWDATA_0`–`PWDATA_9` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:core` | `PWRITE_0`–`PWRITE_9` |
| `PSEL` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSEL_0` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:core` | `PENABLE_0`–`PENABLE_9` |
| `PRDATA` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PRDATA_0` |
| `PREADY` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PREADY_0` |
| `PSLVERR` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSLVERR_0` |
| `interrupt` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:gpio:1.0` | `gpio0` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `irq` portMap은 `gpio0`만이다. `gpio1`, `gpio2`, `gpio3`는 `required`이지만 핀이 없으므로 portMap에 넣지 않는다. `dft_cg_enable_i`, `gpio_in`, `gpio_in_sync`, `gpio_out`, `gpio_dir`, `gpio_padcfg`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb_gpio/rtl/apb_gpio.sv` | 이 모듈 |
