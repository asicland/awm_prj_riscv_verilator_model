# `apb_gpio`

flat component. VLNV `aignacio:ip:apb_gpio:1.0`. `chip` `riscv_soc` 인스턴스 `gpio`.

파라미터 `APB_ADDR_WIDTH` 기본값 12. design 값은 `` `APB_ADDR_WIDTH ``, 16이다.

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

클록과 리셋은 slave다. `apb`는 `apb4_rtl` slave다. `irq`는 `asicland:if_intr:gpio:1.0`의 `gpio0` master다. `PPROT`와 `PSTRB`는 핀이 없으므로 portMap에서 뺀다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb4_rtl:1.0` | `PADDR` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:1.0` | `PWDATA` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:1.0` | `PWRITE` |
| `PSEL` | `asicland:if_apb:apb4_rtl:1.0` | `PSEL` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:1.0` | `PENABLE` |
| `PRDATA` | `asicland:if_apb:apb4_rtl:1.0` | `PRDATA` |
| `PREADY` | `asicland:if_apb:apb4_rtl:1.0` | `PREADY` |
| `PSLVERR` | `asicland:if_apb:apb4_rtl:1.0` | `PSLVERR` |
| `interrupt` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:gpio:1.0` | `gpio0` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `irq` portMap은 `gpio0`만이다. `gpio1`, `gpio2`, `gpio3`는 `required`이지만 핀이 없으므로 portMap에 넣지 않는다. `dft_cg_enable_i`, `gpio_in`, `gpio_in_sync`, `gpio_out`, `gpio_dir`, `gpio_padcfg`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb_gpio/rtl/apb_gpio.sv` | 이 모듈 |
