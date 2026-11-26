# `apb_timer`

flat component. VLNV `aignacio:ip:apb_timer:1.0`. `chip` `riscv_soc` 인스턴스 `apb_timer`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `APB_ADDR_WIDTH` | 12 | `` `APB_ADDR_WIDTH ``, 16 |
| `TIMER_CNT` | 2 | 2. `riscv_soc`가 넘기지 않는다 |

`irq_o` 폭은 `TIMER_CNT * 2`다. 기본 2이면 4비트다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HCLK` | in | 1 |
| `HRESETn` | in | 1 |
| `PADDR` | in | `APB_ADDR_WIDTH` |
| `PWDATA` | in | 32 |
| `PWRITE` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PRDATA` | out | 32 |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `irq_o` | out | `TIMER_CNT * 2` |

## IP-XACT 버스

클록과 리셋은 slave다. `apb`는 `apb4_rtl` slave다. `irq`는 `asicland:if_intr:timer_4irq:1.0` master이고 `irq_o[3:0]`를 `timer0_0`–`timer0_3`에 둔다. `PPROT`와 `PSTRB`는 핀이 없으므로 portMap에서 뺀다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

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
| `irq_o[0]` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:timer_4irq:1.0` | `timer0_0` |
| `irq_o[1]` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:timer_4irq:1.0` | `timer0_1` |
| `irq_o[2]` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:timer_4irq:1.0` | `timer0_2` |
| `irq_o[3]` | `asicland:if_intr:intr:1.0` / `asicland:if_intr:timer_4irq:1.0` | `timer0_3` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `irq` portMap은 `timer0_0`부터 `timer0_3`만이다. `n`이 1 이상인 `timer{n}_0`–`timer{n}_3`는 `required`이지만 핀이 없으므로 portMap에 넣지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. 테스트 파일은 없다.

| 파일 | 역할 |
|---|---|
| `ips/utils/apb_timer/apb_timer.sv` | 이 모듈 |
| `ips/utils/apb_timer/timer.sv` | `TIMER_GEN[k].timer_i` |
