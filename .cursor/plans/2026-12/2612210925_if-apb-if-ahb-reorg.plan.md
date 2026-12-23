---
name: if_apb if_ahb 개편
overview: AWorldMagic User Manual의 if_apb / if_ahb 규칙에 맞춰 RVM 라이브러리를 전면 교체하고, 기존에 그 VLNV를 쓰는 컴포넌트·디자인·프로젝트 absDef를 같은 규칙으로 이전한다.
todos:
  - id: rebuild-if-apb-lib
    content: 매뉴얼 기준으로 rvm_awm/library/asicland/if_apb 전체 VLNV(busDef apb:1.0, absdef_ip 0..2, absdef_last, apb3/apb4/apb5 블록 absDef) 생성
    status: completed
  - id: rebuild-if-ahb-lib
    content: 매뉴얼 기준으로 rvm_awm/library/asicland/if_ahb 전체 VLNV(busDef ahb:1.0, absdef_ip 0..2, absdef_last, ahb3lite/ahb5 블록 absDef) 생성
    status: completed
  - id: migrate-apb-users
    content: APB 컴포넌트와 riscv_soc design을 apb3 분할 인터페이스로 이전하고 bridge PPROT/PSTRB는 미연결 유지
    status: completed
  - id: migrate-ahb-users
    content: AHB 컴포넌트·ri5cy_ahb_wrapper·프로젝트 absDef intr_ahb를 ahb3lite 새 VLNV로 이전
    status: completed
  - id: remove-old-libs-docs
    content: 옛 if_apb/if_ahb XML 삭제, Convert-Rule 문서 갱신, 잔여 참조와 검증 확인
    status: completed
isProject: false
---

# if_apb / if_ahb 매뉴얼 기준 개편

- **Created**: 2026-12-21 09:25
- **Last Modified**: 2026-12-21 09:25

## Summary

[`if-apb/overview.html`](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-apb\overview.html)와 [`if-ahb/overview.html`](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-ahb\overview.html)를 근거로 [`rvm_awm/library/asicland/if_apb`](rvm_awm/library/asicland/if_apb)와 [`rvm_awm/library/asicland/if_ahb`](rvm_awm/library/asicland/if_ahb)를 `if_irq`와 같은 상속 모델로 교체한다. 이어서 [`rvm_awm/library`](rvm_awm/library)와 [`rvm_awm/designs`](rvm_awm/designs)에서 옛 VLNV를 쓰는 사용처를 새 VLNV로 옮긴다.

확정된 Req3 방침:

- 연결되는 APB fabric은 전부 **apb3**. bridge의 `PPROT`/`PSTRB`는 지금처럼 슬레이브에 연결하지 않는다.
- APB는 **현재 분할을 유지**한다. decode는 `PSEL0`/`PRDATA0`/`PREADY0`/`PSLVERR0`, broadcast는 `PADDR0`/`PENABLE0`/`PWRITE0`/`PWDATA0`.
- AHB는 RTL이 AHB3-Lite이므로 **ahb3lite**만 사용한다. `HMASTLOCK`이 없는 블록은 매뉴얼대로 `ahb3lite:a0`에서 portMap만 생략한다.

## 현재와 목표

현재 `if_apb`는 `busDef asicland:if_apb:apb4:1.0`, 논리 이름 `PSEL_0`…`PSEL_9`, 부모 `apb4_absdef:*`이다. 현재 `if_ahb`는 `busDef asicland:if_ahb:ahb3lite:1.0`, 논리 이름 `HSEL`/`HADDR`, 부모 `ahb3lite_absdef:1.0`이다.

목표 상속:

```mermaid
flowchart TB
  apbBus["busDef asicland:if_apb:apb:1.0"]
  apbIp0["absDef asicland:if_apb:absdef_ip:0"]
  apbIp1["absDef asicland:if_apb:absdef_ip:1"]
  apbIp2["absDef asicland:if_apb:absdef_ip:2"]
  apbLast["absDef asicland:if_apb:absdef_last:1.0"]
  apbBlk["apb3 / apb4 / apb5 블록 absDef"]
  ahbBus["busDef asicland:if_ahb:ahb:1.0"]
  ahbIp0["absDef asicland:if_ahb:absdef_ip:0"]
  ahbIp1["absDef asicland:if_ahb:absdef_ip:1"]
  ahbIp2["absDef asicland:if_ahb:absdef_ip:2"]
  ahbLast["absDef asicland:if_ahb:absdef_last:1.0"]
  ahbBlk["ahb3lite / ahb5 블록 absDef"]

  apbIp0 --> apbIp1 --> apbIp2 --> apbLast --> apbBlk
  ahbIp0 --> ahbIp1 --> ahbIp2 --> ahbLast --> ahbBlk
  apbBus -.-> apbBlk
  ahbBus -.-> ahbBlk
```

## Req1. `if_apb` 라이브러리 교체

근거 페이지: `absdef-ip.html`, `absdef-last.html`, `apb3.html`, `apb4.html`, `apb5.html`.

생성:

- `busDef asicland:if_apb:apb:1.0` → [`rvm_awm/library/asicland/if_apb/apb/1.0/apb.1.0.xml`](rvm_awm/library/asicland/if_apb/apb/1.0/apb.1.0.xml). `directConnection=true`, `isAddressable=true`.
- `absDef asicland:if_apb:absdef_ip:0|1|2`: 인스턴스 `00|01|02`의 apb3 8신호 + apb4 10신호 + apb5 12신호를 모두 `illegal`.
- `absDef asicland:if_apb:absdef_last:1.0`: `absdef_ip:2`를 extends. 매뉴얼은 추가 포트 없음. 기존 `if_irq`/`if_apb`처럼 validator용으로 마지막 포트 하나를 `illegal`로 재기술한다.
- 블록 absDef는 매뉴얼 VLNV 표 전부 생성한다. apb3 36개, apb4 44개, apb5 52개. 각 파일은 `absdef_last:1.0`을 extends하고 해당 논리 포트만 `required`.

경로 예:

- `asicland:if_apb:apb3:a0` → `rvm_awm/library/asicland/if_apb/apb3/a0/apb3.absDef.a0.xml`
- `asicland:if_apb:apb3:PSEL0` → `rvm_awm/library/asicland/if_apb/apb3/PSEL0/apb3.absDef.PSEL0.xml`

논리 포트 폭·방향은 매뉴얼 표를 그대로 쓴다. Default 칸이 비어 있으므로 `defaultValue`는 넣지 않는다. XML 형식은 [`rvm_awm/library/asicland/if_irq`](rvm_awm/library/asicland/if_irq)와 같다. IP-XACT 1685-2014, 탭, `kactus2:version` `3,12,11,0`, LF.

옛 트리(`apb4`, `apb4_rtl`, `apb4_absdef`, `apb4_decode`, `apb4_decode_rtl`)는 사용처 이전 후 삭제한다. `apb4_decode`는 현재 어떤 컴포넌트도 참조하지 않는다.

## Req2. `if_ahb` 라이브러리 교체

근거 페이지: `absdef-ip.html`, `absdef-last.html`, `ahb3lite.html`, `ahb5.html`.

생성:

- `busDef asicland:if_ahb:ahb:1.0` → [`rvm_awm/library/asicland/if_ahb/ahb/1.0/ahb.1.0.xml`](rvm_awm/library/asicland/if_ahb/ahb/1.0/ahb.1.0.xml). `directConnection=true`, `isAddressable=true`.
- `absDef asicland:if_ahb:absdef_ip:0|1|2`: 인스턴스 `00|01|02`의 ahb3lite 13신호 + ahb5 17신호를 모두 `illegal`.
- `absDef asicland:if_ahb:absdef_last:1.0`: `absdef_ip:2`를 extends. validator용 포트 하나 재기술.
- 블록 absDef는 매뉴얼 VLNV 표 전부. ahb3lite 56개, ahb5 72개.

옛 트리(`ahb3lite`, `ahb3lite_rtl`, `ahb3lite_absdef`)는 사용처 이전 후 삭제한다.

## Req3. 기존 사용처 이전

한 busInterface는 absDef 하나만 참조한다. 현재 `decode`가 4신호를 한 인터페이스에 묶고 있으므로, 분할 유지 방침에 따라 **신호별 busInterface 4개**로 나눈다. mux `slv`는 슬레이브 5개 × 신호 4개로 나눈다. 인스턴스 번호는 컴포넌트 포트 단위이므로, 각 인터페이스는 인스턴스 `00` 절단(`PSEL0` 등)을 쓴다. 카탈로그의 인스턴스 00~02 제한은 한 인터페이스에 여러 APB를 실을 때만 해당한다.

### APB 컴포넌트

대상:

- [`apb_gpio.1.0.xml`](rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml)
- [`apb_uart_sv.1.0.xml`](rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml)
- [`apb_timer.1.0.xml`](rvm_awm/library/aignacio/ip/apb_timer/1.0/apb_timer.1.0.xml)
- [`apb_event_unit.1.0.xml`](rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml)
- [`rst_ctrl_unit.1.0.xml`](rvm_awm/library/aignacio/ip/rst_ctrl_unit/1.0/rst_ctrl_unit.1.0.xml)
- [`apb_mux.1.0.xml`](rvm_awm/library/aignacio/ip/apb_mux/1.0/apb_mux.1.0.xml)
- [`ahb3lite_apb_bridge.1.0.xml`](rvm_awm/library/aignacio/ip/ahb3lite_apb_bridge/1.0/ahb3lite_apb_bridge.1.0.xml)

매핑:

- 슬레이브 `decode` → `psel`/`prdata`/`pready`/`pslverr`, absDef `asicland:if_apb:apb3:PSEL0` 등, 논리 이름 `apb3_00_PSEL` 등.
- `paddr`/`penable`/`pwrite`/`pwdata` → absDef `asicland:if_apb:apb3:PADDR0` 등. 기존 `IP_ID == n` 다중 매핑은 제거하고 물리 포트 하나에 `apb3_00_*`만 매핑한다.
- mux `mst`도 같은 4신호 slave. mux `slv`는 `slv0_psel`…`slv4_pslverr` master.
- bridge `decode`도 같은 4신호 master. bridge `apb`는 `busDef asicland:if_apb:apb:1.0` / `absDef asicland:if_apb:apb3:a0`로 바꾸고, `PPROT`/`PSTRB`는 portMap에서 뺀다. `IP_ID` 다중 인덱스 매핑도 제거한다.
- 물리 `PADDR` 폭 16, 논리 폭 32는 기존처럼 유지한다. RTL은 수정하지 않는다.

### APB 디자인

[`riscv_soc.design.1.0.xml`](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml):

- `apb_decode_mst`, `apb_decode_slv`, 슬레이브별 decode interconnection을 새 신호별 busRef에 맞게 고친다.
- 기존 ad-hoc broadcast(`PADDR`/`PENABLE`/`PWRITE`/`PWDATA`)와 `PPROT`/`PSTRB` 미연결은 유지한다.
- `kactus2:portPosition`/`kactus2:route`의 옛 busRef를 새 인터페이스 이름에 맞춘다.

### AHB 컴포넌트·계층

- `ahb3lite_rtl:all` → `asicland:if_ahb:ahb3lite:a0`, 논리 이름 `ahb3lite_00_HSEL` 등.
  - [`ahb3lite_interconnect`](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml) `mst0`–`mst2`, `slv0`–`slv5`
  - [`ahb_to_ri5cy`](rvm_awm/library/aignacio/ip/ahb_to_ri5cy/1.0/ahb_to_ri5cy.1.0.xml), [`ahb_ri5cy_rom`](rvm_awm/library/aignacio/ip/ahb_ri5cy_rom/1.0/ahb_ri5cy_rom.1.0.xml), bridge `ahb`
  - 계층 [`ri5cy_ahb_wrapper.1.0.xml`](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.1.0.xml)의 `ahb_instr`/`ahb_data`
- `no_hmastlock` → `ahb3lite:a0`, `HMASTLOCK` portMap 생략: [`ahb_dummy`](rvm_awm/library/aignacio/ip/ahb_dummy/1.0/ahb_dummy.1.0.xml), [`ahb3lite_sram1rw`](rvm_awm/library/aignacio/ip/ahb3lite_sram1rw/1.0/ahb3lite_sram1rw.1.0.xml)
- [`filter_oor`](rvm_awm/library/aignacio/ip/filter_oor/1.0/filter_oor.1.0.xml): `haddr` → `ahb3lite:HADDR0`, `hsel_*` → `ahb3lite:HSEL0`
- [`ri5cy_to_ahb`](rvm_awm/library/aignacio/ip/ri5cy_to_ahb/1.0/ri5cy_to_ahb.1.0.xml) `hsel` → `ahb3lite:HSEL0`
- 프로젝트 absDef [`aignacio:if_ahb:ahb3lite_rtl:intr_ahb`](rvm_awm/library/aignacio/if_ahb/ahb3lite_rtl/intr_ahb/ahb3lite_rtl.absDef.intr_ahb.xml): `busType`을 `asicland:if_ahb:ahb:1.0`으로, `extends`를 `asicland:if_ahb:absdef_last:1.0`으로 바꾸고, `HSEL`을 제외한 12신호를 `ahb3lite_00_*` 이름으로 `required` 재정의한다.

AHB design interconnection은 busRef만 쓰므로 VLNV 자체는 컴포넌트/계층 포트가 맞으면 유지된다. [`ri5cy_ahb_wrapper.design.1.0.xml`](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.design.1.0.xml)의 `hsel`/`haddr` 연결이 새 논리 이름으로 이어지는지 확인한다.

### 문서

옛 VLNV를 적은 [`doc/IP-XACT-Convert-Rule`](doc/IP-XACT-Convert-Rule)의 bus catalog, component, design 문서를 새 VLNV와 분할 인터페이스에 맞게 고친다.

## 범위 밖

- [`rvm_design`](rvm_design) RTL 수정 없음
- User Manual HTML 수정 없음
- `if_clock` / `if_reset` / `if_irq` 변경 없음
- APB를 `a0` 단일 인터페이스로 합치는 재구성 없음

## 검증

- 새 XML well-formed, VLNV·경로·파일명이 [`bus-abs-def.mdc`](.cursor/rules/bus-abs-def.mdc)와 일치
- 매뉴얼 표의 논리 이름·폭·방향·presence와 XML 대조
- `rvm_awm`에서 `apb4_rtl`, `ahb3lite_rtl`, `if_apb:apb4:1.0`, `if_ahb:ahb3lite:1.0` 잔여 참조 없음. 프로젝트 absDef `intr_ahb`만 예외로 남기되 부모는 새 `absdef_last`
- AWorldMagic에서 라이브러리·컴포넌트·`riscv_soc`/`ri5cy_ahb_wrapper` design 검증. 가능하면 Verilog generate로 AHB/APB 배선이 기존과 같은지 확인
