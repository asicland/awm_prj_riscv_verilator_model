---
name: riscv-soc if_irq interconnection
overview: aignacio:chip:riscv_soc.design:1.0에서 apb_uart, gpio, apb_timer의 인터럽트를 busDef asicland:if_irq:irq:1.0 기반으로 apb_event_unit에 연결한다. apb_event_unit에는 absDef aignacio:riscv_soc:apb_event_unit:if_irq slave 인터페이스를 추가하고, 각 주변장치에는 기존 asicland:if_irq:* master 인터페이스를 적용한 뒤 design interconnection과 미사용 비트 tie-off를 구성한다.
todos:
  - id: apb-event-unit-if-irq
    content: component aignacio:ip:apb_event_unit:1.0에 absDef aignacio:riscv_soc:apb_event_unit:if_irq slave 인터페이스(if_irq) 추가 및 irq_i[28:23] portMap 작성
    status: completed
  - id: peri-if-irq-masters
    content: component aignacio:ip:apb_uart_sv:1.0, aignacio:ip:apb_gpio:1.0, aignacio:ip:apb_timer:1.0의 IRQ master 인터페이스를 busDef asicland:if_irq:irq:1.0 및 기존 asicland:if_irq:* absDef(uart:a0, gpio:a0, timer:a0, timer:a1)로 전환
    status: completed
  - id: riscv-soc-design-interconnect
    content: design aignacio:chip:riscv_soc.design:1.0에 4개 if_irq interconnection, kactus2:route, 및 apb_event_unit.irq_i 미사용 비트([22:0], [31:29]) ad-hoc 0 tie-off 추가
    status: completed
  - id: docs-and-verify
    content: doc/IP-XACT-Convert-Rule/ 관련 문서 갱신 및 AWorldMagic 검증/Verilog 생성 결과 확인 체크
    status: completed
isProject: false
---

# riscv_soc apb_event_unit과 주변장치 if_irq interconnection 계획

- **Created**: 2026-12-18 19:55
- **Last Modified**: 2026-12-18 19:55

## Summary

[rvm_design/tb/wrappers/riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv)의 `apb_event_unit.irq_i` 연결(`{3'b0, timer_irq, s_gpio_event, s_uart_event, 23'b0}`)을 `busDef asicland:if_irq:irq:1.0` 기반의 IP-XACT interconnection으로 반영한다.

- **슬레이브 (`apb_event_unit`)**: `component aignacio:ip:apb_event_unit:1.0`에 `absDef aignacio:riscv_soc:apb_event_unit:if_irq`를 참조하는 `slave` 버스 인터페이스 `if_irq`를 추가하고, 6개 required 논리 포트를 `irq_i[28:23]`에 portMap한다.
- **마스터 (주변장치 3종)**: `component aignacio:ip:apb_uart_sv:1.0`, `component aignacio:ip:apb_gpio:1.0`, `component aignacio:ip:apb_timer:1.0`의 인터럽트 인터페이스를 기존 `busDef asicland:if_intr:intr:1.0`에서 `busDef asicland:if_irq:irq:1.0` 및 기존 `asicland:if_irq:*` 블록 absDef로 전환한다.
- **디자인 (`aignacio:chip:riscv_soc.design:1.0`)**: 주변장치 master 인터페이스들과 `apb_event_unit.if_irq` 사이에 4개의 2-endpoint `interconnection`을 추가하고, `irq_i`의 미사용 비트(`[22:0]`, `[31:29]`)를 `adHocConnection`으로 `0` tie-off한다.

```mermaid
flowchart LR
  uart["apb_uart.irq (master)<br/>asicland:if_irq:uart:a0<br/>uart_00 <- event_o"]
  gpio["gpio.irq (master)<br/>asicland:if_irq:gpio:a0<br/>gpio_00 <- interrupt"]
  t0["apb_timer.irq0 (master)<br/>asicland:if_irq:timer:a0<br/>timer_00_overflow/output_compare <- irq_o[1:0]"]
  t1["apb_timer.irq1 (master)<br/>asicland:if_irq:timer:a1<br/>timer_01_overflow/output_compare <- irq_o[3:2]"]
  ev["apb_event_unit.if_irq (slave)<br/>aignacio:riscv_soc:apb_event_unit:if_irq<br/>irq_i[28:23]"]
  tie["adHoc tiedValue 0<br/>irq_i[22:0], irq_i[31:29]"]

  uart -->|"uart_00 -> irq_i[23]"| ev
  gpio -->|"gpio_00 -> irq_i[24]"| ev
  t0 -->|"timer_00_* -> irq_i[26:25]"| ev
  t1 -->|"timer_01_* -> irq_i[28:27]"| ev
  tie --> ev
```

## 근거 확인 (매뉴얼 및 RTL/SW 교차 검증)

- Asicland Bus Model (`C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\overview.html` 및 `if_irq/overview.html`, `uart.html`, `gpio.html`, `timer.html`):
  - 공통 `busDef asicland:if_irq:irq:1.0` (`directConnection=true`, `isAddressable=false`), 주변장치 `master(out)` → 집선 블록 `slave(in)`.
  - `absDef aignacio:riscv_soc:apb_event_unit:if_irq` ([rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml](rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml))는 `absDef asicland:if_irq:absdef_last:1.0`을 상속하며 6개 논리 포트(`uart_00`, `gpio_00`, `timer_00_overflow`, `timer_00_output_compare`, `timer_01_overflow`, `timer_01_output_compare`)를 `required`로 선언한다.
- 비트 위치 일치 확인 ([rvm_design/tb/wrappers/riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv), [rvm_design/ips/utils/apb_timer/apb_timer.sv](rvm_design/ips/utils/apb_timer/apb_timer.sv), [rvm_design/ips/utils/apb_timer/timer.sv](rvm_design/ips/utils/apb_timer/timer.sv), [rvm_design/sw/common/base/riscv_soc_utils.h](rvm_design/sw/common/base/riscv_soc_utils.h)):
  - `irq_i[23]`: `UART_EVENT` (`apb_uart.event_o`)
  - `irq_i[24]`: `GPIO_EVENT` (`gpio.interrupt`)
  - `irq_i[25]`: `TIMER_A_OVERFLOW` (`apb_timer.irq_o[0]`)
  - `irq_i[26]`: `TIMER_A_OUTPUT_CMP` (`apb_timer.irq_o[1]`)
  - `irq_i[27]`: `TIMER_B_OVERFLOW` (`apb_timer.irq_o[2]`)
  - `irq_i[28]`: `TIMER_B_OUTPUT_CMP` (`apb_timer.irq_o[3]`)

## 1. `component aignacio:ip:apb_event_unit:1.0` 수정

대상 파일: [rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml](rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml)

- `slave` `busInterface` `if_irq`를 추가한다 (기존 `irq_in` / `irq_out`은 `absDef asicland:if_event:absdef_ip0:1.0` 상태로 유지하며 디자인에서는 연결하지 않음).
- `busType`: `busDef asicland:if_irq:irq:1.0`
- `abstractionRef`: `absDef aignacio:riscv_soc:apb_event_unit:if_irq`
- `portMaps` (각 물리 포트는 `irq_i`의 1비트 `partSelect`로 매핑):
  - `uart_00` <-> `irq_i[23:23]`
  - `gpio_00` <-> `irq_i[24:24]`
  - `timer_00_overflow` <-> `irq_i[25:25]`
  - `timer_00_output_compare` <-> `irq_i[26:26]`
  - `timer_01_overflow` <-> `irq_i[27:27]`
  - `timer_01_output_compare` <-> `irq_i[28:28]`
- 컴포넌트 `<ipxact:description>`에 `if_irq` 인터페이스 설명을 보강한다.

## 2. 주변장치 3종 `if_irq` master 인터페이스 전환

세 컴포넌트의 기존 `irq` 인터페이스는 모두 `busDef asicland:if_intr:intr:1.0`이며 현재 디자인에서 미연결 상태다. 이를 기존 `asicland:if_irq:*` 블록 absDef로 변경한다 (새 absDef 생성 불필요).

- `component aignacio:ip:apb_uart_sv:1.0` ([rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml](rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml)):
  - 기존 `irq` (`absDef asicland:if_intr:uart:uart0`)를 `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:uart:a0` (`master`)로 변경한다.
  - `portMap`: `uart_00` <-> `event_o`
- `component aignacio:ip:apb_gpio:1.0` ([rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml](rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml)):
  - 기존 `irq` (`absDef asicland:if_intr:gpio:gpio0`)를 `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:gpio:a0` (`master`)로 변경한다.
  - `portMap`: `gpio_00` <-> `interrupt`
- `component aignacio:ip:apb_timer:1.0` ([rvm_awm/library/aignacio/ip/apb_timer/1.0/apb_timer.1.0.xml](rvm_awm/library/aignacio/ip/apb_timer/1.0/apb_timer.1.0.xml)):
  - `TIMER_CNT=2` (`irq_o[3:0]`)에 맞춰 기존 `irq` (`absDef asicland:if_intr:timer_4irq:timer0`)를 두 개의 `master` 인터페이스로 교체한다 (`absDef asicland:if_irq:timer:all`은 `timer_02_*`가 required라서 미매핑 검증 오류가 발생하므로 사용하지 않는다).
  - `irq0`: `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:timer:a0` (`master`)
    - `timer_00_overflow` <-> `irq_o[0:0]`
    - `timer_00_output_compare` <-> `irq_o[1:1]`
  - `irq1`: `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:timer:a1` (`master`)
    - `timer_01_overflow` <-> `irq_o[2:2]`
    - `timer_01_output_compare` <-> `irq_o[3:3]`

## 3. `design aignacio:chip:riscv_soc.design:1.0` 연결 추가

대상 파일: [rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)

- `<ipxact:interconnections>`에 4개의 2-endpoint interconnection을 추가한다 (AWorldMagic HW Design GUI에서 각 배선이 개별 표시되고, Verilog 생성기 `MetaDesign`에서는 `apb_event_unit.if_irq`를 중심으로 하나의 논리 와이어 묶음으로 병합된다):
  - `apb_uart_irq_to_apb_event_unit_if_irq`: `apb_uart.irq` <-> `apb_event_unit.if_irq` (`uart_00`)
  - `gpio_irq_to_apb_event_unit_if_irq`: `gpio.irq` <-> `apb_event_unit.if_irq` (`gpio_00`)
  - `apb_timer_irq0_to_apb_event_unit_if_irq`: `apb_timer.irq0` <-> `apb_event_unit.if_irq` (`timer_00_overflow`, `timer_00_output_compare`)
  - `apb_timer_irq1_to_apb_event_unit_if_irq`: `apb_timer.irq1` <-> `apb_event_unit.if_irq` (`timer_01_overflow`, `timer_01_output_compare`)
- `<ipxact:adHocConnections>`에 `apb_event_unit.irq_i`의 미사용 비트 `0` tie-off를 추가한다 (기존 `gpio_in_low`와 동일 패턴):
  - `apb_event_unit_irq_i_low`: `tiedValue` `0` -> `apb_event_unit.irq_i[22:0]`
  - `apb_event_unit_irq_i_high`: `tiedValue` `0` -> `apb_event_unit.irq_i[31:29]`
- `<kactus2:routes>`에 위 4개 interconnection용 offPage route 항목을 추가한다.
- `<ipxact:description>`의 IRQ 연결 설명을 `if_irq` interconnection 반영 내용으로 갱신한다.

## 4. 검증 및 문서 동기화

- AWorldMagic ProjectLib / Design 검증에서 `component aignacio:ip:apb_event_unit:1.0`, `component aignacio:ip:apb_uart_sv:1.0`, `component aignacio:ip:apb_gpio:1.0`, `component aignacio:ip:apb_timer:1.0`, `design aignacio:chip:riscv_soc.design:1.0`의 required 포트·portMap·interconnection 오류가 없는지 확인한다.
- Verilog 생성 시 `apb_event_unit.irq_i[28:23]`가 `apb_uart.event_o`, `gpio.interrupt`, `apb_timer.irq_o[3:0]`에 정확히 연결되고, `[22:0]`과 `[31:29]`가 `0`으로 묶이는지 확인한다.
- 필요 시 [doc/IP-XACT-Convert-Rule/library/component/apb_event_unit.md](doc/IP-XACT-Convert-Rule/library/component/apb_event_unit.md), [doc/IP-XACT-Convert-Rule/library/component/apb_uart_sv.md](doc/IP-XACT-Convert-Rule/library/component/apb_uart_sv.md), [doc/IP-XACT-Convert-Rule/library/component/apb_gpio.md](doc/IP-XACT-Convert-Rule/library/component/apb_gpio.md), [doc/IP-XACT-Convert-Rule/library/component/apb_timer.md](doc/IP-XACT-Convert-Rule/library/component/apb_timer.md), [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)의 IRQ 버스 문서를 갱신한다.

## 범위 밖

- `rvm_design/` RTL 수정 없음.
- `apb_event_unit.event_i[31:0]` 연결, `apb_event_unit.irq_out` (`irq_o[31:0]` -> CPU `irq_i`/`irq_id_i` glue) 변경은 이번 범위에서 제외한다.
- 기존 `rvm_awm/library/asicland/if_intr/` 및 `rvm_awm/library/asicland/if_event/` 파일 삭제는 하지 않는다.
- 외부 매뉴얼 디렉터리(`C:\Asicland\github\AWorldMagicDev\`)는 읽기 전용으로 수정하지 않는다.
