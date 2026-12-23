---
name: APB if_apb_w/r
overview: 프로젝트 absDef if_apb_w / if_apb_r를 만들고, riscv_soc의 APB broadcast·decode 연결을 그 버스로 바꾼다. apb_event_unit을 포함하고, 슬레이브 쪽 if_apb_r에는 PSEL/PRDATA/PREADY/PSLVERR를 넣는다.
todos:
  - id: create-project-absdefs
    content: 프로젝트 absDef aignacio:riscv_soc:ahb_to_apb:if_apb_w, if_apb_r와 aignacio:riscv_soc:apb_bus:if_apb_r 생성
    status: completed
  - id: update-bridge-mux
    content: ahb3lite_apb_bridge와 apb_mux에 if_apb_w/if_apb_r/PADDR0 인터페이스를 넣고 기존 decode 단일 신호 인터페이스를 제거
    status: completed
  - id: update-apb-slaves
    content: gpio/uart/timer/event/rst_ctrl에 if_apb_w와 if_apb_r를 넣고 기존 8개 APB 단일 신호 인터페이스를 제거
    status: completed
  - id: update-riscv-soc-design
    content: riscv_soc design의 broadcast ad-hoc과 기존 decode interconnection을 새 if_apb_w/if_apb_r interconnection으로 교체
    status: completed
  - id: update-convert-rule-docs
    content: Convert-Rule 문서를 새 absDef와 interconnection에 맞게 갱신하고 잔여 참조를 확인
    status: completed
isProject: false
---

# riscv_soc APB if_apb_w / if_apb_r 연결

- **Created**: 2026-12-21 10:05
- **Last Modified**: 2026-12-21 10:05

## Summary

[`aignacio:chip:riscv_soc.design:1.0`](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)의 APB를 프로젝트 absDef 두 종류로 묶는다. broadcast(`PWRITE`/`PWDATA`/`PENABLE`/`PADDR`)는 `if_apb_w`, decode/응답(`PSEL`/`PRDATA`/`PREADY`/`PSLVERR`)은 `if_apb_r`다.

확정 사항:

- Req2 VLNV는 요청문의 `if_ab_r`가 아니라 Req5와 같은 `if_apb_r`로 만든다.
- `apb_event_unit`도 Req4/Req7에 포함한다.
- Req3 absDef는 요청문의 `PRDATA`/`PSLVERR`만이 아니라 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR` 네 신호를 연다. 브리지 쪽 Req2와 포트 집합은 같고, VLNV만 `ahb_to_apb` / `apb_bus`로 나눈다.
- refBusDef는 `busDef asicland:if_apb:apb:1.0`이다. 부모는 `absDef asicland:if_apb:absdef_last:1.0`이다.
- RTL과 User Manual HTML은 수정하지 않는다.

## 현재와 목표

현재 broadcast `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`는 ad-hoc이다. decode는 신호별 interconnection이다. `apb_bus.MST_PADDR`도 ad-hoc `apb_decode_mst_paddr`다.

목표 연결:

```mermaid
flowchart LR
  bridgeW["ahb_to_apb if_apb_w master"]
  muxAddr["apb_bus paddr slave PADDR0"]
  slvW["gpio uart timer event rst_ctrl if_apb_w slave"]
  bridgeR["ahb_to_apb if_apb_r master"]
  muxR["apb_bus if_apb_r slave"]
  muxSlvR["apb_bus slvN_if_apb_r master"]
  slvR["gpio uart timer event rst_ctrl if_apb_r slave"]

  bridgeW --> muxAddr
  bridgeW --> slvW
  bridgeR --> muxR
  muxSlvR --> slvR
```

`if_apb_w`와 `asicland:if_apb:apb3:PADDR0`는 busDef가 같고 논리 이름 `apb3_00_PADDR`가 같아서, mux에는 `PADDR`만 이어진다.

## Req1–Req3. 프로젝트 absDef

기존 [`aignacio:riscv_soc:apb_event_unit:if_irq`](rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml)와 같은 형식으로 만든다. IP-XACT 1685-2014, 탭, `kactus2:version` `3,12,11,0`, LF. 폭·방향은 [`asicland:if_apb:apb3:a0`](rvm_awm/library/asicland/if_apb/apb3/a0/apb3.absDef.a0.xml)와 [`if-apb/apb3.html`](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-apb\apb3.html)를 따른다. `a0`에 `defaultValue`가 없으므로 넣지 않는다.

- `absDef aignacio:riscv_soc:ahb_to_apb:if_apb_w` → [`rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_w/ahb_to_apb.absDef.if_apb_w.xml`](rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_w/ahb_to_apb.absDef.if_apb_w.xml)
  - required: `apb3_00_PWRITE`, `apb3_00_PWDATA`, `apb3_00_PENABLE`, `apb3_00_PADDR`
- `absDef aignacio:riscv_soc:ahb_to_apb:if_apb_r` → [`rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_r/ahb_to_apb.absDef.if_apb_r.xml`](rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_r/ahb_to_apb.absDef.if_apb_r.xml)
  - required: `apb3_00_PRDATA`, `apb3_00_PSLVERR`, `apb3_00_PSEL`, `apb3_00_PREADY`
- `absDef aignacio:riscv_soc:apb_bus:if_apb_r` → [`rvm_awm/library/aignacio/riscv_soc/apb_bus/if_apb_r/apb_bus.absDef.if_apb_r.xml`](rvm_awm/library/aignacio/riscv_soc/apb_bus/if_apb_r/apb_bus.absDef.if_apb_r.xml)
  - required: `apb3_00_PSEL`, `apb3_00_PRDATA`, `apb3_00_PREADY`, `apb3_00_PSLVERR`

나머지 상속 포트는 `illegal`로 둔다.

## Req4–Req7. 컴포넌트

대상:

- [`ahb3lite_apb_bridge.1.0.xml`](rvm_awm/library/aignacio/ip/ahb3lite_apb_bridge/1.0/ahb3lite_apb_bridge.1.0.xml)
- [`apb_mux.1.0.xml`](rvm_awm/library/aignacio/ip/apb_mux/1.0/apb_mux.1.0.xml)
- [`apb_gpio.1.0.xml`](rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml), [`apb_uart_sv.1.0.xml`](rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml), [`apb_timer.1.0.xml`](rvm_awm/library/aignacio/ip/apb_timer/1.0/apb_timer.1.0.xml), [`apb_event_unit.1.0.xml`](rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml), [`rst_ctrl_unit.1.0.xml`](rvm_awm/library/aignacio/ip/rst_ctrl_unit/1.0/rst_ctrl_unit.1.0.xml)

변경:

- 브리지 master `if_apb_w`: `PWRITE`/`PWDATA`/`PENABLE`/`PADDR`. 기존 미사용 `apb`(`asicland:if_apb:apb3:a0`)는 유지한다. `PPROT`/`PSTRB`는 계속 매핑하지 않는다.
- 브리지 master `if_apb_r`: `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`. 기존 `psel`/`prdata`/`pready`/`pslverr`는 제거한다.
- mux slave `if_apb_r`: `MST_PSEL`/`MST_PRDATA`/`MST_PREADY`/`MST_PSLVERR`. 기존 slave `psel`/`prdata`/`pready`/`pslverr`는 제거한다.
- mux slave `paddr`: `absDef asicland:if_apb:apb3:PADDR0`, `apb3_00_PADDR` ← `MST_PADDR`.
- mux master `slv0_if_apb_r` … `slv4_if_apb_r`: 각 칸의 `SLV_PSEL`/`SLV_PRDATA`/`SLV_PREADY`/`SLV_PSLVERR`. 기존 `slvN_psel` 등 20개 인터페이스는 제거한다. 배열 칸 portMap(`partSelect`/`index`)은 현재 mux 방식을 유지한다.
- 슬레이브 다섯 개: slave `if_apb_w`와 `if_apb_r`를 추가하고, 기존 `paddr`/`penable`/`pwrite`/`pwdata`/`psel`/`prdata`/`pready`/`pslverr`는 제거한다. `memoryMapRef mem`은 `if_apb_w`로 옮긴다.

물리 `PADDR` 폭은 기존과 같다. gpio/uart/timer/event는 16, 브리지·mux·rst_ctrl은 32다. 논리 폭은 32다.

## Design

[`riscv_soc.design.1.0.xml`](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml):

- 제거: `apb_paddr_*`, `apb_penable_*`, `apb_pwrite_*`, `apb_pwdata_*`, `apb_decode_mst_paddr`, `apb_mst_psel` 등 기존 decode interconnection 24개, 해당 kactus2 route/portPosition.
- 추가 interconnection `apb_if_apb_w`: `ahb_to_apb.if_apb_w` master, `apb_bus.paddr` slave, 슬레이브 다섯 개의 `if_apb_w`. 한 master가 여러 slave에 붙는 현재 clock interconnection과 같은 형식이다.
- 추가 interconnection `apb_mst_if_apb_r`: `ahb_to_apb.if_apb_r` ↔ `apb_bus.if_apb_r`.
- 추가 interconnection `apb_slv0_gpio_if_apb_r` … `apb_slv4_rst_ctrl_if_apb_r`.
- `slv_addr`/`slv_mask` ad-hoc, `PPROT`/`PSTRB` 미연결은 유지한다.

## 문서

옛 단일 신호·ad-hoc 서술을 새 VLNV와 interconnection에 맞게 고친다.

- [`doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md`](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)
- [`doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md`](doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md), [`05-component-catalog.md`](doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md), [`06-design-connections.md`](doc/IP-XACT-Convert-Rule/overview/06-design-connections.md)
- [`doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb3.md`](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb3.md)
- 관련 component md (`ahb3lite_apb_bridge`, `apb_mux`, `apb_gpio`, `apb_uart_sv`, `apb_timer`, `apb_event_unit`, `rst_ctrl_unit`)

## 범위 밖

- [`rvm_design`](rvm_design) RTL
- User Manual HTML
- `if_clock` / `if_reset` / `if_irq` / AHB
- 브리지 `apb`(`a0`) 삭제

## 검증

- 새 absDef XML well-formed, VLNV·경로·파일명이 [`bus-abs-def.mdc`](.cursor/rules/bus-abs-def.mdc)와 일치
- required 논리 이름·폭·방향이 `asicland:if_apb:apb3:a0`와 일치
- design에 broadcast ad-hoc와 옛 `psel`/`prdata`/`pready`/`pslverr` interconnection이 없음
- `PADDR` 물리 16비트 슬레이브는 현재 ad-hoc의 `[15:0]` partSelect를 버스 interconnection이 표현하지 못한다. AWorldMagic generate에서 폭이 어떻게 나오는지는 구현 후 확인한다.
