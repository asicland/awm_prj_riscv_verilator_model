---
name: if_clock 매뉴얼 구현
overview: AWorldMagic User Manual의 if_clock 규칙으로 rvm_awm/library/asicland/if_clock를 교체하고, 기존 클럭 사용처를 단일 클럭 absDef와 프로젝트 클럭 마스터 absDef로 이전한다.
todos:
  - id: rebuild-if-clock-lib
    content: 매뉴얼 기준으로 rvm_awm/library/asicland/if_clock 전체 VLNV(busDef clock:1.0, absdef_ip 0..2, absdef_last, 12개 블록 absDef 148개) 생성
    status: completed
  - id: create-core-clk-absdef
    content: 프로젝트 absDef aignacio:riscv_soc:riscv_soc:core_clk 생성. SoC에서 쓰는 클럭 logical을 required로 연다
    status: completed
  - id: migrate-clock-users
    content: 컴포넌트·wrapper·riscv_soc·artix·ip_clock·ip_xclk의 ahb_bus/wire_1ch 클럭을 단일 클럭 absDef와 프로젝트 마스터로 이전
    status: completed
  - id: remove-old-clock-docs
    content: 옛 if_clock XML 삭제, Convert-Rule 문서 갱신, 잔여 참조와 XML well-formed 확인
    status: completed
isProject: false
---

# if_clock 매뉴얼 기준 구현

- **Created**: 2026-12-21 13:10
- **Last Modified**: 2026-12-21 13:10

## Summary

[`if-clock/overview.html`](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-clock\overview.html)를 근거로 [`rvm_awm/library/asicland/if_clock`](rvm_awm/library/asicland/if_clock)를 `if_irq`/`if_apb`와 같은 상속 모델로 교체한다. 이어서 기존 `ahb_bus`/`wire_1ch` 클럭 사용처를 새 VLNV로 옮긴다.

확정 사항:

- 라이브러리 교체와 사용처 이전을 같이 한다.
- 매뉴얼에 없는 기존 VLNV(`ahb_bus`, `wire_1ch`, `apb_ss`, `cm3`, `sfr_wrap`, `absdef_system`/`absdef_cpu`/`absdef_ip0`..`2`)는 삭제한다.
- 슬레이브는 RTL 핀에 맞는 **단일 클럭 absDef**를 쓴다. `a0`의 미사용 클럭(`uclk`, `extclk` 등)은 열지 않는다.
- `core_clk` fan-out은 계층 핀의 **프로젝트 absDef**가 쓰는 logical을 모두 열고, 같은 물리 핀에 묶은 뒤 기존처럼 interconnection 하나로 연결한다.
- RTL과 User Manual HTML은 수정하지 않는다.

## 현재와 목표

현재 busDef는 `asicland:if_clock:clock:1.0`이지만, leaf는 `absDef asicland:if_clock:ahb_bus:1.0`(`ahb_bus_hclk`), 칩/CPU 핀은 `wire_1ch`이다. 상속은 `absdef_system` → `absdef_cpu` → `absdef_ip0`..`2`이고 `absdef_last`가 없다. 논리 이름도 `uart0_pclk`처럼 매뉴얼의 `uart_00_pclk`와 다르다.

목표 상속:

```mermaid
flowchart TB
  clkBus["busDef asicland:if_clock:clock:1.0"]
  ip0["absDef asicland:if_clock:absdef_ip:0"]
  ip1["absDef asicland:if_clock:absdef_ip:1"]
  ip2["absDef asicland:if_clock:absdef_ip:2"]
  last["absDef asicland:if_clock:absdef_last:1.0"]
  blk["system/cpu/sfr/uart/gpio/... 블록 absDef"]
  ip0 --> ip1 --> ip2 --> last --> blk
  clkBus -.-> blk
```

클럭 방향은 master `out`, slave `in`. 폭 1, default `1'b0`. 새 모델에는 `clk_en`이 없다.

## Req1. `if_clock` 라이브러리 교체

근거: `absdef-ip.html`, `absdef-last.html`, `system.html`, `cpu.html`, `sfr.html`, `uart.html`, `gpio.html`, `qspi.html`, `spi-dual.html`, `timer.html`, `dma.html`, `sram.html`, `wdt.html`, `can.html`.

생성:

- `busDef asicland:if_clock:clock:1.0` → [`rvm_awm/library/asicland/if_clock/clock/1.0/clock.1.0.xml`](rvm_awm/library/asicland/if_clock/clock/1.0/clock.1.0.xml). `directConnection=true`, `isAddressable=false`.
- `absDef asicland:if_clock:absdef_ip:0|1|2`: 인스턴스 `00|01|02`의 매뉴얼 논리 포트 25개를 모두 `illegal`. `0`은 부모 없음, `1`은 `0`을 extend, `2`는 `1`을 extend.
- `absDef asicland:if_clock:absdef_last:1.0`: `absdef_ip:2`를 extend. 매뉴얼은 추가 포트 없음. 기존 `if_irq`/`if_apb`처럼 validator용으로 마지막 포트 하나(`can_02_timer_hclk`)를 `illegal`로 재기술한다.
- 블록 absDef는 각 페이지 VLNV 표 전부 생성한다. 합계 148개. 각 파일은 `absdef_last:1.0`을 extend하고 해당 논리 포트만 `required`.

경로 예:

- `asicland:if_clock:absdef_ip:0` → `rvm_awm/library/asicland/if_clock/absdef_ip/0/absdef_ip.absDef.0.xml`
- `asicland:if_clock:sram:hclk0` → `rvm_awm/library/asicland/if_clock/sram/hclk0/sram.absDef.hclk0.xml`
- `asicland:if_clock:uart:pclk0` → `rvm_awm/library/asicland/if_clock/uart/pclk0/uart.absDef.pclk0.xml`

XML은 IP-XACT 1685-2014, 탭, LF, kactus2 `3,12,11,0`. 생성 후 옛 트리(`ahb_bus`, `wire_1ch`, `absdef_ip0` 등)를 삭제한다.

## 사용처 이전

슬레이브 absDef (단일 클럭):

- `component aignacio:ip:apb_gpio:1.0` `HCLK` → `asicland:if_clock:gpio:pclk0` / `gpio_00_pclk`
- `component aignacio:ip:apb_uart_sv:1.0` `CLK` → `asicland:if_clock:uart:pclk0` / `uart_00_pclk`
- `component aignacio:ip:apb_timer:1.0` `HCLK` → `asicland:if_clock:timer:pclk0` / `timer_00_pclk`
- `component aignacio:ip:ahb3lite_sram1rw:1.0` `HCLK` → `asicland:if_clock:sram:hclk0` / `sram_00_hclk`  
  `instr_ram`과 `data_ram`이 같은 component를 쓰므로 둘 다 `hclk0`이다.
- `component aignacio:ip:riscv_core:1.0`, `component aignacio:platform:ri5cy_ahb_wrapper:1.0`, debug/`dmi_jtag`/`dm_top`/`ri5cy_to_ahb`/`ahb_to_ri5cy` → `asicland:if_clock:cpu:hclk0` / `cpu_00_hclk`
- AHB interconnect, ROM, dummy, bridge `HCLK` → `asicland:if_clock:cpu:ahb_bus_hclk0` / `cpu_00_ahb_bus_hclk`
- bridge `PCLK`, `component aignacio:ip:apb_mux:1.0` → `asicland:if_clock:cpu:apb_ss_hclk0` / `cpu_00_apb_ss_hclk`
- `component aignacio:ip:apb_event_unit:1.0` `HCLK` → `asicland:if_clock:sfr:pclk0` / `sfr_00_pclk`
- `component aignacio:ip:rst_ctrl_unit:1.0` `PCLK` → `asicland:if_clock:sfr:pclk1` / `sfr_01_pclk`
- `component aignacio:ip:rstgen:1.0` → `asicland:if_clock:system:sync_clk0` / `system_00_sync_clk`
- `component aignacio:system:artix_wrapper:1.0` `clk_sys` → `asicland:if_clock:system:main_clk0` / `system_00_main_clk`

프로젝트 마스터 absDef (요청에 refBusDef가 있으므로 생성):

- VLNV `aignacio:riscv_soc:riscv_soc:core_clk`
- refBusDef `asicland:if_clock:clock:1.0`
- 부모 `asicland:if_clock:absdef_last:1.0`
- 파일 `rvm_awm/library/aignacio/riscv_soc/riscv_soc/core_clk/riscv_soc.absDef.core_clk.xml`
- required: 위 SoC에서 쓰는 logical 전부. `component aignacio:chip:riscv_soc:1.0`의 `core_clk`/`periph_clk`가 이 absDef를 쓰고, 모든 required logical을 물리 `core_clk` 또는 `periph_clk`에 portMap한다.
- `periph_clk`는 지금처럼 design에서 활성 연결이 없다.

`design aignacio:chip:riscv_soc.design:1.0`의 interconnection `core_clk`는 유지한다. 계층 `core_clk`와 각 leaf `clk`가 같은 이름의 logical로 이어진다. `clk_en` tie-off와 `wire_1ch` 참조는 제거한다. `riscv_core`의 `clock_en_i` ad-hoc는 유지한다.

같이 고칠 사용처:

- [`rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.1.0.xml`](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.1.0.xml) 및 그 design의 clk interconnection
- [`rvm_awm/library/asicland/ip_clock`](rvm_awm/library/asicland/ip_clock) splitter/combiner: `qspi:1.0`/`spi_dual:1.0` → `qspi:a0`/`spi_dual:a0`, 분리 핀은 `hclk0`/`sclk0` 또는 `pclk0`/`sclk0`. `wire_1ch`와 `*_en` logical은 제거
- [`rvm_awm/library/asicland/ip_xclk/convert_xclk_to_clock/xoclkdig60_to_wire/convert_xclk_to_clock.xoclkdig60_to_wire.xml`](rvm_awm/library/asicland/ip_xclk/convert_xclk_to_clock/xoclkdig60_to_wire/convert_xclk_to_clock.xoclkdig60_to_wire.xml): `wire_1ch` → `system:main_clk0`

## 문서와 확인

- [`doc/IP-XACT-Convert-Rule`](doc/IP-XACT-Convert-Rule)의 `wire_1ch`/`ahb_bus` 클럭 기술을 새 VLNV로 고친다. `08-asicland-if-bus.md`에 if_clock 카탈로그 요약을 둔다.
- 잔여 참조(`ahb_bus` 클럭, `wire_1ch`, `clk_en`, `uart0_pclk`)가 XML에 없는지 확인한다.
- XML well-formed 확인. AWorldMagic GUI/Verilog generate는 이 환경에서 실행하지 못하면 그 사실만 남긴다.

## 범위 밖

- `if_reset` 이전
- RTL/`rvm_design` 수정
- User Manual HTML 수정
- git commit