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

클록과 리셋은 slave다. APB는 busDef `asicland:if_apb:apb:1.0`이다. `if_apb_w`는 `absDef aignacio:riscv_soc:ahb_to_apb:if_apb_w` slave이고 `PWRITE`/`PWDATA`/`PENABLE`/`PADDR`를 `apb3_00_PWRITE`/`apb3_00_PWDATA`/`apb3_00_PENABLE`/`apb3_00_PADDR`에 매핑한다. `if_apb_r`는 `absDef aignacio:riscv_soc:apb_bus:if_apb_r` slave이고 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`를 `apb3_00_PSEL`/`apb3_00_PRDATA`/`apb3_00_PREADY`/`apb3_00_PSLVERR`에 매핑한다. `IP_ID == n` 다중 매핑은 쓰지 않는다. `PPROT`와 `PSTRB`는 이 인터페이스에 없다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다. `memoryMapRef` `mem`은 `if_apb_w`에 둔다. 인터럽트는 `busDef asicland:if_irq:irq:1.0` 기반 `master` 인터페이스 두 개(`irq0`, `irq1`)로 둔다. `irq0`은 `absDef asicland:if_irq:timer:a0`으로 `irq_o[1:0]`을 `timer_00_overflow`, `timer_00_output_compare`에 매핑하고, `irq1`은 `absDef asicland:if_irq:timer:a1`로 `irq_o[3:2]`를 `timer_01_overflow`, `timer_01_output_compare`에 매핑한다. 나머지 상속 포트는 `illegal`이라 portMap에 넣지 않는다. `addressUnitBits`는 8이다. `regs` range는 `'h10000`이다. `TIMER` offset은 0, `TIMER_CTRL`은 4, `CMP`는 8이다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:timer:pclk0` | `timer_00_pclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PADDR` |
| `PWDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWDATA` |
| `PWRITE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWRITE` |
| `PSEL` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL` |
| `PENABLE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PENABLE` |
| `PRDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PRDATA` |
| `PREADY` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PREADY` |
| `PSLVERR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSLVERR` |
| `irq_o[0]` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:timer:a0` (`irq0`) | `timer_00_overflow` |
| `irq_o[1]` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:timer:a0` (`irq0`) | `timer_00_output_compare` |
| `irq_o[2]` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:timer:a1` (`irq1`) | `timer_01_overflow` |
| `irq_o[3]` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:timer:a1` (`irq1`) | `timer_01_output_compare` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `irq0` portMap은 `timer_00_overflow`와 `timer_00_output_compare`, `irq1` portMap은 `timer_01_overflow`와 `timer_01_output_compare`다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. 테스트 파일은 없다.

| 파일 | 역할 |
|---|---|
| `ips/utils/apb_timer/apb_timer.sv` | 이 모듈 |
| `ips/utils/apb_timer/timer.sv` | `TIMER_GEN[k].timer_i` |
