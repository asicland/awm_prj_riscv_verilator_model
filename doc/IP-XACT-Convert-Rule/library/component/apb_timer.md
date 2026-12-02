# `apb_timer`

flat component. VLNV `aignacio:ip:apb_timer:1.0`. `chip` `riscv_soc` 인스턴스 `apb_timer`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `APB_ADDR_WIDTH` | 12 | `` `APB_ADDR_WIDTH ``, 16 |
| `TIMER_CNT` | 2 | 2. `riscv_soc`가 넘기지 않는다 |
| `IP_ID` | 0 | 0. `parameterId` `IP_ID`, `resolve` `user`, `type` `longint` |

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

클록과 리셋은 slave다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r` slave이고 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`다. logical은 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2`다. `IP_ID`를 쓰지 않는다. 나머지 인덱스는 portMap에 넣지 않는다. `apb`는 `asicland:if_apb:apb4_rtl:core` slave이고 `PADDR`, `PWDATA`, `PWRITE`, `PENABLE`다. `irq`는 `asicland:if_intr:timer_4irq:1.0` master이고 `irq_o[3:0]`를 `timer0_0`–`timer0_3`에 둔다. `PPROT_n`과 `PSTRB_n`은 `illegal`이라 portMap에서 뺀다. `apb`의 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb4_rtl:core` | `PADDR_0`–`PADDR_9` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:core` | `PWDATA_0`–`PWDATA_9` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:core` | `PWRITE_0`–`PWRITE_9` |
| `PSEL` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSEL_2` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:core` | `PENABLE_0`–`PENABLE_9` |
| `PRDATA` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PRDATA_2` |
| `PREADY` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PREADY_2` |
| `PSLVERR` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r` | `PSLVERR_2` |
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
