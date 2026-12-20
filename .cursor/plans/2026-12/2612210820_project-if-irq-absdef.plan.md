---
name: project-if-irq-absdef
overview: RVM 프로젝트 전용 absDef aignacio:riscv_soc:apb_event_unit:if_irq를 생성하여 apb_event_unit에서 사용하는 6개 IRQ 논리 포트를 required로 정의한다.
todos:
  - id: create-absdef-xml
    content: rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml 생성 (refBusDef asicland:if_irq:irq:1.0, extends asicland:if_irq:absdef_last:1.0, 6개 IRQ 포트 required 정의)
    status: completed
  - id: verify-absdef-xml
    content: 생성된 XML의 문법, VLNV 경로/파일명 규칙, 부모 absdef_ip:0/1 대비 논리포트 이름·폭·방향·기본값 일치 검증
    status: completed
isProject: false
---

# Project 전용 if_irq absDef 생성 계획

- **Created**: 2026-12-21 08:20
- **Last Modified**: 2026-12-21 08:20

## 목표

`component aignacio:ip:apb_event_unit:1.0`이 `aignacio:chip:riscv_soc.design:1.0`에서 수신하는 모든 인터럽트를 하나의 인터페이스로 다룰 수 있도록 프로젝트 전용 `absDef aignacio:riscv_soc:apb_event_unit:if_irq`를 생성한다.

## VLNV 및 생성 파일

- **대상 absDef VLNV**: `absDef aignacio:riscv_soc:apb_event_unit:if_irq`
- **생성 경로**: [rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml](rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml)
- **참조 busDef (`ipxact:busType`)**: `busDef asicland:if_irq:irq:1.0` ([rvm_awm/library/asicland/if_irq/irq/1.0/irq.1.0.xml](rvm_awm/library/asicland/if_irq/irq/1.0/irq.1.0.xml))
- **상속 부모 (`ipxact:extends`)**: `absDef asicland:if_irq:absdef_last:1.0` ([rvm_awm/library/asicland/if_irq/absdef_last/1.0/absdef_last.absDef.1.0.xml](rvm_awm/library/asicland/if_irq/absdef_last/1.0/absdef_last.absDef.1.0.xml))

```mermaid
flowchart TB
  busDef["busDef asicland:if_irq:irq:1.0"]
  ip0["absDef asicland:if_irq:absdef_ip:0"]
  ip1["absDef asicland:if_irq:absdef_ip:1"]
  ip2["absDef asicland:if_irq:absdef_ip:2"]
  last["absDef asicland:if_irq:absdef_last:1.0"]
  proj["absDef aignacio:riscv_soc:apb_event_unit:if_irq"]

  ip0 --> ip1 --> ip2 --> last --> proj
  busDef -. "busType" .-> proj
```

## 논리 포트 정의 (6개, `required`)

[rvm_design/tb/wrappers/riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv) (680행 `.irq_i({3'b0, timer_irq, s_gpio_event, s_uart_event, 23'b0})`)와 [rvm_design/ips/utils/apb_timer/apb_timer.sv](rvm_design/ips/utils/apb_timer/apb_timer.sv), [rvm_design/ips/utils/apb_timer/timer.sv](rvm_design/ips/utils/apb_timer/timer.sv)를 근거로 아래 6개 논리 포트를 `required`로 오버라이드한다. 그 외 `absDef asicland:if_irq:absdef_last:1.0`에서 상속된 포트는 `illegal` 상태를 유지한다.

- `uart_00` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`apb_uart.event_o` → `irq_i[23]`)
- `gpio_00` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`gpio.interrupt` → `irq_i[24]`)
- `timer_00_overflow` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`apb_timer.irq_o[0]` → `irq_i[25]`)
- `timer_00_output_compare` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`apb_timer.irq_o[1]` → `irq_i[26]`)
- `timer_01_overflow` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`apb_timer.irq_o[2]` → `irq_i[27]`)
- `timer_01_output_compare` — width `1`, master `out` / slave `in`, presence `required`, defaultValue `1'b0` (`apb_timer.irq_o[3]` → `irq_i[28]`)

## XML 작성 기준

- 기존 [rvm_awm/library/asicland/if_irq/uart/all/uart.absDef.all.xml](rvm_awm/library/asicland/if_irq/uart/all/uart.absDef.all.xml) 및 [rvm_awm/library/asicland/if_irq/timer/all/timer.absDef.all.xml](rvm_awm/library/asicland/if_irq/timer/all/timer.absDef.all.xml)의 IP-XACT 1685-2014 스키마 헤더, 탭 들여쓰기, `<kactus2:version>3,12,11,0</kactus2:version>`, LF 줄바꿈을 그대로 따른다.
- `<ipxact:description>`에 `absDef asicland:if_irq:absdef_last:1.0` 상속, 6개 `required` 논리 포트 목록, 나머지 상속 포트 `illegal` 유지 사실을 명시한다.

## 범위 외 (이번 작업에서 변경하지 않음)

- `component aignacio:ip:apb_event_unit:1.0`, `component aignacio:ip:apb_gpio:1.0`, `component aignacio:ip:apb_uart_sv:1.0`, `component aignacio:ip:apb_timer:1.0` XML 수정
- [rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml) interconnection 추가
- `rvm_design/` RTL 및 외부 User Manual HTML 파일

## 검증

- XML well-formed 여부 및 IP-XACT 1685-2014 필수 요소(`vendor`/`library`/`name`/`version`, `busType`, `extends`, 6개 `port`) 일치 확인
- 6개 `logicalName`, `width`, `direction`, `presence`, `defaultValue`가 `absDef asicland:if_irq:absdef_ip:0` 및 `absDef asicland:if_irq:absdef_ip:1`과 정확히 일치하는지 대조
- 파일 경로와 파일명이 `.cursor/rules/bus-abs-def.mdc` 규칙(`{name}.absDef.{version}.xml`)과 일치하는지 확인
