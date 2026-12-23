---
name: riscv_soc clock interconnection
overview: design aignacio:chip:riscv_soc.design:1.0의 클럭을 clock-flow.md와 if_clock 계획대로 interconnection core_clk 하나로 hier core_clk에 묶고, 논리 이름·portMap·미연결 periph_clk를 검증한다.
todos:
  - id: keep-core-clk-interconnect
    content: design aignacio:chip:riscv_soc.design:1.0 interconnection core_clk를 유지하고, hier core_clk와 leaf 19개 클럭 인터페이스가 빠짐없이 묶여 있는지 확인·보정한다
    status: completed
  - id: verify-clock-portmaps
    content: hier core_clk와 leaf 클럭의 busDef/absDef/portMap/논리 이름이 clock-flow 표와 맞는지 확인하고, 어긋난 component XML만 고친다
    status: completed
  - id: leave-periph-clk-open
    content: hier periph_clk에 activeInterface가 없고, 클럭 물리 핀이 ad-hoc로 다시 묶이지 않으며 cpu_clk_en은 유지되는지 확인한다
    status: completed
  - id: sync-clock-docs
    content: design description과 Convert-Rule 문서가 interconnection core_clk 하나와 periph_clk 미연결을 말하도록 맞추고, README에 clock-flow.md를 넣는다
    status: completed
isProject: false
---

# riscv_soc clock interconnection

- **Created**: 2026-12-21 13:19
- **Last Modified**: 2026-12-21 13:25

## Summary

[doc/IP-XACT-Convert-Rule/clock/clock-flow.md](doc/IP-XACT-Convert-Rule/clock/clock-flow.md)와 [.cursor/plans/2026-12/2612211310_if-clock-manual-impl.plan.md](.cursor/plans/2026-12/2612211310_if-clock-manual-impl.plan.md)를 기준으로 [design aignacio:chip:riscv_soc.design:1.0](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)의 클럭을 상호 연결한다.

확정 사항:

- interconnection `core_clk` 하나로 hier `core_clk`와 모든 leaf 클럭 인터페이스를 묶는다.
- 기본 구성(`USE_SAME_CLOCK_CORE_PERIPH=1`)에서 내부 클럭은 전부 hier `core_clk`다. hier `periph_clk`는 연결하지 않는다.
- hier는 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:core_clk`로 SoC 논리 클럭을 모두 열고, leaf는 RTL 핀에 맞는 단일 클럭 absDef만 연다. 같은 논리 이름이 만나면 그 클럭이 이어진다.
- `ip_clock` splitter/combiner는 이 design에 넣지 않는다. `riscv_cpu.clk_en_i`는 ad-hoc `cpu_clk_en`로 유지한다.

매뉴얼 근거: [overview.html](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\overview.html)은 busDef가 같으면 서로 다른 absDef도 interconnection할 수 있고, 이름이 같은 논리 포트의 물리 포트끼리 이어진다고 한다. [if-clock/overview.html](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-clock\overview.html)의 공통 busDef는 `asicland:if_clock:clock:1.0`이다.

## 현재 상태

XML은 이미 위 토폴로지를 갖고 있다. 이번 작업은 그 연결을 유지하고, busDef / absDef / portMap / 논리 이름이 맞는지 검증한 뒤 어긋난 곳만 고친다.

- [component aignacio:chip:riscv_soc:1.0](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.1.0.xml)의 `core_clk`/`periph_clk`는 slave이고, 프로젝트 absDef의 required 논리 10개를 각 물리 핀에 portMap한다.
- design interconnection `core_clk`는 hier `core_clk`와 leaf 19개 인터페이스를 묶는다. `kactus2:route connRef="core_clk"`도 있다.
- leaf `clk`/`clk_apb`는 모두 slave이고, 아래 표의 단일 클럭 absDef와 논리 이름을 쓴다.

```mermaid
flowchart LR
  hier["hier core_clk<br/>aignacio:riscv_soc:riscv_soc:core_clk"]
  ic["interconnection core_clk"]
  cpu["riscv_cpu / debug<br/>cpu:hclk0 / cpu_00_hclk"]
  ahb["AHB fabric / ROM / dummy / bridge HCLK<br/>cpu:ahb_bus_hclk0"]
  apb["bridge PCLK / apb_bus<br/>cpu:apb_ss_hclk0"]
  peri["gpio uart timer event rst_ctrl sram rstgen"]
  hier --> ic
  ic --> cpu
  ic --> ahb
  ic --> apb
  ic --> peri
```

## 연결 표

모든 인터페이스의 busDef는 `asicland:if_clock:clock:1.0`이다. hier `core_clk`는 아래 논리 이름을 모두 required로 연다.

- `system_00_sync_clk` — `i_rstgen_main.clk` (`asicland:if_clock:system:sync_clk0`, 물리 `clk_i`)
- `cpu_00_hclk` — `riscv_cpu.clk`, `i_dmi_jtag.clk`, `i_dm_top.clk`, `debug_unit_ahb_master.clk`, `ahb_slave_debug_unit.clk` (`asicland:if_clock:cpu:hclk0`)
- `cpu_00_ahb_bus_hclk` — `ahb_interconnect.clk`, `ahb_riscv_rom.clk`, `printf_verilator.clk`, `ahb_to_apb.clk` (`asicland:if_clock:cpu:ahb_bus_hclk0`)
- `cpu_00_apb_ss_hclk` — `ahb_to_apb.clk_apb`, `apb_bus.clk` (`asicland:if_clock:cpu:apb_ss_hclk0`)
- `sfr_00_pclk` — `apb_event_unit.clk` (`asicland:if_clock:sfr:pclk0`)
- `sfr_01_pclk` — `rst_ctrl.clk` (`asicland:if_clock:sfr:pclk1`)
- `uart_00_pclk` — `apb_uart.clk` (`asicland:if_clock:uart:pclk0`)
- `gpio_00_pclk` — `gpio.clk` (`asicland:if_clock:gpio:pclk0`)
- `timer_00_pclk` — `apb_timer.clk` (`asicland:if_clock:timer:pclk0`)
- `sram_00_hclk` — `instr_ram.clk`, `data_ram.clk` (`asicland:if_clock:sram:hclk0`)

`component aignacio:platform:ri5cy_ahb_wrapper:1.0`의 바깥 `clk`는 `cpu_00_hclk`다. 안쪽 `riscv_core_i.clk`, `instr_ahb.clk`, `data_ahb.clk`는 [design aignacio:platform:ri5cy_ahb_wrapper.design:1.0](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.design.1.0.xml)에 이미 있다. 이번 범위는 chip design이다.

## 구현

1. interconnection `core_clk`를 유지한다. 위 19개 `activeInterface`와 `hierInterface busRef="core_clk"`가 빠지거나 `periph_clk`가 들어가면 고친다. 2-endpoint로 나누지 않는다.
2. hier `core_clk` portMap이 프로젝트 absDef required 10개와 같고, 모두 물리 `core_clk`인지 확인한다. leaf portMap의 논리 이름이 위 표와 같은지 확인한다. 어긋나면 component XML만 고친다.
3. 클럭 물리 핀이 ad-hoc로 hier `core_clk`에 다시 묶여 있지 않은지 확인한다. `cpu_clk_en`은 유지한다.
4. design description과 [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md), [doc/IP-XACT-Convert-Rule/overview/06-design-connections.md](doc/IP-XACT-Convert-Rule/overview/06-design-connections.md), [doc/IP-XACT-Convert-Rule/clock/clock-flow.md](doc/IP-XACT-Convert-Rule/clock/clock-flow.md)가 interconnection `core_clk` 하나, `periph_clk` 미연결을 그대로 말하는지 맞춘다. [doc/IP-XACT-Convert-Rule/README.md](doc/IP-XACT-Convert-Rule/README.md)에 `clock/clock-flow.md`를 읽는 순서에 넣는다.
5. XML well-formed를 확인한다. AWorldMagic GUI/Verilog generate는 이 환경에서 실행하지 못하면 그 사실만 남긴다.

## 범위 밖

- `if_reset` 이전
- RTL / `rvm_design` 수정
- User Manual HTML 수정
- `artix_wrapper` MMCM glue, FPGA `USE_SAME_CLOCK_CORE_PERIPH=0` 구성
- `ip_clock` / `ip_xclk`를 `riscv_soc` design 인스턴스로 추가
- git commit
