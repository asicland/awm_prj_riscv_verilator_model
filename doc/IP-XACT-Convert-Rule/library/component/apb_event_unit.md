# `apb_event_unit`

flat component. VLNV `aignacio:ip:apb_event_unit:1.0`. `chip` `riscv_soc` 인스턴스 `apb_event_unit`.

파라미터 `APB_ADDR_WIDTH` 기본값 12. design 값은 `` `APB_ADDR_WIDTH ``, 16이다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk_i` | in | 1 |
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
| `irq_i` | in | 32 |
| `event_i` | in | 32 |
| `irq_o` | out | 32 |
| `fetch_enable_i` | in | 1 |
| `fetch_enable_o` | out | 1 |
| `clk_gate_core_o` | out | 1 |
| `core_busy_i` | in | 1 |

## IP-XACT 버스

클록과 리셋은 slave이고 물리 포트는 `HCLK`, `HRESETn`이다. `apb`는 `apb4_rtl` slave다. `irq_in`은 `asicland:if_event:absdef_ip0:1.0` slave, `irq_out`은 같은 absDef의 master다. `irq_i[k]`는 `event0_irq_ik`, `irq_o[k]`는 `event0_irq_ok`다. `k`는 0부터 31이다. `PPROT`와 `PSTRB`는 핀이 없으므로 portMap에서 뺀다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다.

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
| `irq_i[k]` | `asicland:if_event:event:1.0` / `asicland:if_event:absdef_ip0:1.0` | `event0_irq_ik` |
| `irq_o[k]` | `asicland:if_event:event:1.0` / `asicland:if_event:absdef_ip0:1.0` | `event0_irq_ok` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `clk_i`, `event_i`, `fetch_enable_i`, `fetch_enable_o`, `clk_gate_core_o`, `core_busy_i`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb_event_unit/apb_event_unit.sv` | 이 모듈 |
| `ips/apb_event_unit/generic_service_unit.sv` | IRQ·event용 `generic_service_unit` 두 개 |
| `ips/apb_event_unit/sleep_unit.sv` | `i_sleep_unit` |
| `ips/apb_event_unit/include/defines_event_unit.sv` | include |
