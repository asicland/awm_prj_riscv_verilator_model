---
name: peri_clk absDef split
overview: 프로젝트 absDef를 core_clk와 peri_clk로 나누고, chip periph_clk 경계를 peri_clk로 바꾼 뒤 gpio/uart/timer 클럭을 hier periph_clk에 연결한다.
todos:
  - id: trim-core-clk-absdef
    content: absDef aignacio:riscv_soc:riscv_soc:core_clk와 칩 core_clk portMap에서 uart/gpio/timer 논리를 제거한다
    status: completed
  - id: create-peri-clk-absdef
    content: absDef aignacio:riscv_soc:riscv_soc:peri_clk를 만들고 uart_00_pclk, gpio_00_pclk, timer_00_pclk를 required로 연다
    status: completed
  - id: switch-periph-clk-boundary
    content: component aignacio:chip:riscv_soc:1.0의 periph_clk를 peri_clk로 바꾸고 세 논리만 물리 periph_clk에 portMap한다
    status: completed
  - id: reconnect-periph-clk-design
    content: design aignacio:chip:riscv_soc.design:1.0에서 gpio/uart/timer clk를 interconnection core_clk에서 빼고 hier periph_clk에 연결한다
    status: completed
  - id: sync-peri-clk-docs
    content: Convert-Rule 문서와 design description을 core_clk/peri_clk 분리와 periph_clk interconnection에 맞춘다
    status: completed
isProject: false
---

# peri_clk absDef 분리

- **Created**: 2026-12-21 13:45
- **Last Modified**: 2026-12-21 13:45

## Summary

[absDef aignacio:riscv_soc:riscv_soc:core_clk](rvm_awm/library/aignacio/riscv_soc/riscv_soc/core_clk/riscv_soc.absDef.core_clk.xml)에서 uart/gpio/timer 논리를 빼고, 새 [absDef aignacio:riscv_soc:riscv_soc:peri_clk](rvm_awm/library/aignacio/riscv_soc/riscv_soc/peri_clk/riscv_soc.absDef.peri_clk.xml)에 그 세 논리를 연다. [component aignacio:chip:riscv_soc:1.0](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.1.0.xml)의 경계 `periph_clk`를 `peri_clk`로 바꾸고, [design aignacio:chip:riscv_soc.design:1.0](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)에서 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`를 hier `periph_clk`에 연결한다.

확정 사항:

- leaf clk absDef는 그대로 둔다. `gpio`는 `asicland:if_clock:gpio:pclk0` / `gpio_00_pclk`, `uart`는 `asicland:if_clock:uart:pclk0` / `uart_00_pclk`, `apb_timer`는 `asicland:if_clock:timer:pclk0` / `timer_00_pclk`.
- `ahb_to_apb.clk_apb`, `apb_bus.clk`, `apb_event_unit.clk`, `rst_ctrl.clk`는 interconnection `core_clk`에 남긴다.
- busDef는 `asicland:if_clock:clock:1.0`을 유지한다. 부모는 `asicland:if_clock:absdef_last:1.0`이다.
- RTL, User Manual HTML, leaf component XML, `artix_wrapper`는 이번 범위 밖이다.

매뉴얼 근거: [overview.html](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\overview.html)은 busDef가 같으면 서로 다른 absDef도 interconnection할 수 있고, 이름이 같은 논리 포트의 물리 포트끼리 이어진다고 한다. [if-clock/overview.html](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-clock\overview.html)의 공통 busDef는 `asicland:if_clock:clock:1.0`이다. uart/gpio/timer 논리 이름은 각각 `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`이고, 폭 1, master `out`, slave `in`, default `1'b0`이다.

## 현재 상태

- `aignacio:riscv_soc:riscv_soc:core_clk` required 논리 10개: `system_00_sync_clk`, `cpu_00_hclk`, `cpu_00_ahb_bus_hclk`, `cpu_00_apb_ss_hclk`, `sfr_00_pclk`, `sfr_01_pclk`, `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`, `sram_00_hclk`.
- 칩 `core_clk`/`periph_clk`는 둘 다 `core_clk` absDef이고, 위 10개를 각 물리 핀에 portMap한다.
- design interconnection `core_clk` 하나가 hier `core_clk`와 leaf 19개 클럭을 묶는다. hier `periph_clk`에는 activeInterface가 없다.
- `peri_clk` 파일은 아직 없다.

```mermaid
flowchart LR
  corePin["hier core_clk<br/>aignacio:riscv_soc:riscv_soc:core_clk"]
  periPin["hier periph_clk<br/>aignacio:riscv_soc:riscv_soc:peri_clk"]
  icCore["interconnection core_clk"]
  icPeri["interconnection periph_clk"]
  coreLeaves["CPU AHB SRAM bridge mux event rst_ctrl rstgen"]
  periLeaves["gpio.clk apb_uart.clk apb_timer.clk"]
  corePin --> icCore --> coreLeaves
  periPin --> icPeri --> periLeaves
```

## 구현

### 1. core_clk에서 uart/gpio/timer 제거

[riscv_soc.absDef.core_clk.xml](rvm_awm/library/aignacio/riscv_soc/riscv_soc/core_clk/riscv_soc.absDef.core_clk.xml)에서 `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk` 포트 블록을 삭제한다. 남는 required는 7개다.

- `system_00_sync_clk`
- `cpu_00_hclk`
- `cpu_00_ahb_bus_hclk`
- `cpu_00_apb_ss_hclk`
- `sfr_00_pclk`
- `sfr_01_pclk`
- `sram_00_hclk`

description은 hier `core_clk`가 이 7개를 연다는 내용으로 고친다.

[riscv_soc.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.1.0.xml)의 busInterface `core_clk`에서 위 세 논리의 portMap을 삭제한다. 남는 7개는 모두 물리 `core_clk`에 묶는다.

### 2. peri_clk 생성

새 파일: [rvm_awm/library/aignacio/riscv_soc/riscv_soc/peri_clk/riscv_soc.absDef.peri_clk.xml](rvm_awm/library/aignacio/riscv_soc/riscv_soc/peri_clk/riscv_soc.absDef.peri_clk.xml)

기존 `core_clk`와 같은 프로젝트 라이브러리 관례를 따른다. VLNV는 `aignacio:riscv_soc:riscv_soc:peri_clk`이다.

- `busType`: `asicland:if_clock:clock:1.0`
- `extends`: `asicland:if_clock:absdef_last:1.0`
- required: `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`
- 폭 1, master `out`, slave `in`, default `1'b0`
- `kactus2:version`은 기존 core_clk와 같이 `3,12,11,0`

### 3. 경계 periph_clk를 peri_clk로 변경

칩 경계 absDef는 design XML이 아니라 [component aignacio:chip:riscv_soc:1.0](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.1.0.xml)에 있다. busInterface `periph_clk`를 다음처럼 고친다.

- `abstractionRef`를 `aignacio:riscv_soc:riscv_soc:peri_clk`로 바꾼다.
- portMap은 `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`만 남기고, 모두 물리 `periph_clk`에 묶는다.
- slave 모드는 유지한다.

### 4. design interconnection

[riscv_soc.design.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml):

- interconnection `core_clk`에서 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`를 뺀다. 남는 leaf는 16개다.
- interconnection `periph_clk`를 추가한다. `hierInterface busRef="periph_clk"`와 위 세 `activeInterface`를 넣는다.
- `kactus2:route connRef="periph_clk"`를 추가한다. 기존 `periph_clk` interfaceGraphics는 유지한다.
- design description을 두 interconnection과 두 프로젝트 absDef에 맞게 고친다.
- `cpu_clk_en` ad-hoc는 유지한다.

### 5. Convert-Rule 문서

현재 문서는 칩 핀 둘 다 `core_clk` absDef이고, 모든 leaf가 interconnection `core_clk`에 있다고 적혀 있다. 아래를 이번 토폴로지에 맞춘다.

- [doc/IP-XACT-Convert-Rule/clock/clock-flow.md](doc/IP-XACT-Convert-Rule/clock/clock-flow.md)
- [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)
- [doc/IP-XACT-Convert-Rule/overview/06-design-connections.md](doc/IP-XACT-Convert-Rule/overview/06-design-connections.md)
- [doc/IP-XACT-Convert-Rule/overview/08-asicland-if-bus.md](doc/IP-XACT-Convert-Rule/overview/08-asicland-if-bus.md)
- [doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md](doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md)
- [doc/IP-XACT-Convert-Rule/overview/07-one-shot-generation.md](doc/IP-XACT-Convert-Rule/overview/07-one-shot-generation.md)의 `periph_clk` 연결 인스턴스 수
- [doc/IP-XACT-Convert-Rule/overview/03-soc-inventory.md](doc/IP-XACT-Convert-Rule/overview/03-soc-inventory.md)의 기본 생성 클럭 연결 문장

RTL 설명은 그대로 둔다. 칩 기본값 `USE_SAME_CLOCK_CORE_PERIPH=1`이면 RTL은 APB 클럭도 `core_clk` mux를 쓴다. IP-XACT design은 gpio/uart/timer를 hier `periph_clk`에 연결한다.

### 6. 검증

XML well-formed를 확인한다. `core_clk` absDef와 칩 `core_clk` portMap에 uart/gpio/timer가 없는지, `peri_clk`와 칩 `periph_clk`에 그 세 논리만 있는지, design에서 세 leaf가 interconnection `periph_clk`에만 있는지 본다. AWorldMagic GUI/Verilog generate는 이 환경에서 실행하지 못하면 그 사실만 남긴다.

## 범위 밖

- leaf component의 clk absDef/portMap 변경
- RTL / `rvm_design` 수정
- User Manual HTML 수정
- `artix_wrapper` MMCM glue
- git commit
