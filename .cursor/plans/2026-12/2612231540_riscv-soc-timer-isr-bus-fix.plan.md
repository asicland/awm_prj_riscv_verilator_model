# `riscv_soc` Timer ISR 및 IP-XACT Bus 연결 수정 계획

- **Created**: 2026-12-23 15:40
- **Last Modified**: 2026-12-23 16:42

## Summary

AWorldMagic에서 생성된 `riscv_soc.v` / `ri5cy_ahb_wrapper.v`에서 `hello_world` 실행 시 `Check Printf ...  OK` 및 `Timer ISR!`이 출력되도록 아래 4가지 IP-XACT 설계 오류를 ad-hoc 없이 `asicland:if_*` Bus 기반으로 수정하고, `awm.exe`로 TB 생성 및 `hello_world` 회귀 검증을 수행한다.

- **IRQ 출력 경로 복구**: `component aignacio:ip:riscv_irq_encoder:1.0` 추가 및 `apb_event_unit.irq_out` → `u_irq_encoder` → `riscv_cpu.irq` → `riscv_core_i.irq` IP-XACT Bus 연결 (`busDef asicland:if_event:event:1.0`, `busDef asicland:if_wire:wire_mosi:1.0`)
- **주변장치 클럭 mux 추가**: `component aignacio:ip:periph_clk_mux:1.0` (`USE_SAME_CLOCK_CORE_PERIPH` 파라미터 기반) 추가 및 `busDef asicland:if_clock:clock:1.0` 연결
- **CPU/rstgen 리셋 연결 (`if_reset_hw` 반영)**: `if_reset_hw` 전환 작업([2612231553_if-reset-hw-sw-en-migration.plan.md](.cursor/plans/2026-12/2612231553_if-reset-hw-sw-en-migration.plan.md))으로 기존 논리 포트 불일치는 해소되었으나 여전히 미연결(`1'b0`)인 `riscv_cpu.rst` 및 `i_rstgen_main.rst`를 `busDef asicland:if_reset_hw:reset:1.0` 기반 `interconnection reset_n`에 포함
- **AHB 인터커넥트 `HREADY` 반전 수정**: `component aignacio:ip:ahb3lite_interconnect:1.0`의 `slv_HREADY`/`slv_HREADYOUT` 포트 방향 및 `slv0`~`slv5` portMap 수정

## 목표 버스 토폴로지

```mermaid
flowchart LR
  subgraph clkPath [Clock Path]
    coreClk["hier core_clk<br/>(aignacio:riscv_soc:riscv_soc:core_clk)"]
    periphClk["hier periph_clk<br/>(aignacio:riscv_soc:riscv_soc:peri_clk)"]
    clkMux["u_periph_clk_mux<br/>(USE_SAME_CLOCK_CORE_PERIPH=1)"]
    peris["gpio / apb_uart / apb_timer"]
    coreClk -->|"cpu_00_apb_ss_hclk"| clkMux
    periphClk -->|"timer_00_pclk"| clkMux
    clkMux -->|"peri_clk (uart/gpio/timer pclk)"| peris
  end

  subgraph irqPath [Interrupt Path]
    timerIp["apb_timer (irq0/irq1)<br/>gpio / apb_uart"]
    evUnit["apb_event_unit"]
    irqEnc["u_irq_encoder<br/>(32b -> 1b irq + 5b irq_id)"]
    cpuWrap["riscv_cpu<br/>(ri5cy_ahb_wrapper)"]
    cpuCore["riscv_core_i"]
    timerIp -->|"asicland:if_irq:irq:1.0"| evUnit
    evUnit -->|"asicland:if_event:event:1.0<br/>(absdef_ip0:1.0)"| irqEnc
    irqEnc -->|"asicland:if_wire:wire_mosi:1.0<br/>(wire_mosi_bit32:1.0, bit0..5)"| cpuWrap
    cpuWrap -->|"hier irq (wire_mosi_bit32:1.0)"| cpuCore
  end
```

## 수정 항목

### 1. IRQ 인코더 IP 추가 및 CPU IRQ Bus 연결 (ad-hoc 미사용)

- RTL 추가: [rvm_awm/rtl/riscv_irq_encoder.sv](rvm_awm/rtl/riscv_irq_encoder.sv)
- 컴포넌트 추가: `component aignacio:ip:riscv_irq_encoder:1.0` ([rvm_awm/library/aignacio/ip/riscv_irq_encoder/1.0/riscv_irq_encoder.1.0.xml](rvm_awm/library/aignacio/ip/riscv_irq_encoder/1.0/riscv_irq_encoder.1.0.xml))
- CPU 경계 버스 인터페이스 `irq` (`slave`, `busDef asicland:if_wire:wire_mosi:1.0`, `absDef asicland:if_wire:wire_mosi_bit32:1.0`, `bit0` ↔ `irq_i`, `bit1`~`bit5` ↔ `irq_id_i[0]`~`irq_id_i[4]`) 추가:
  - `component aignacio:ip:riscv_core:1.0`
  - `component aignacio:platform:ri5cy_ahb_wrapper:1.0`
- `design aignacio:platform:ri5cy_ahb_wrapper.design:1.0`: `irq_i`, `irq_id_i` ad-hoc 제거 후 `interconnection cpu_irq` 연결
- `design aignacio:chip:riscv_soc.design:1.0` / `riscv_soc.designcfg.1.0.xml`: `u_irq_encoder` 추가 및 `event_irq_out`, `cpu_irq` interconnection 연결

### 2. 주변장치 클럭 mux IP 추가 (`USE_SAME_CLOCK_CORE_PERIPH` 반영)

- RTL 추가: [rvm_awm/rtl/periph_clk_mux.sv](rvm_awm/rtl/periph_clk_mux.sv)
- 컴포넌트 추가: `component aignacio:ip:periph_clk_mux:1.0` ([rvm_awm/library/aignacio/ip/periph_clk_mux/1.0/periph_clk_mux.1.0.xml](rvm_awm/library/aignacio/ip/periph_clk_mux/1.0/periph_clk_mux.1.0.xml))
- `design aignacio:chip:riscv_soc.design:1.0` / `riscv_soc.designcfg.1.0.xml`: `u_periph_clk_mux` 추가 및 `core_clk` / `periph_clk` / `periph_clk_mux_out` interconnection 구성

### 3. CPU 및 `rstgen` 리셋 연결 (`busDef asicland:if_reset_hw:reset:1.0` 반영)

- `absDef aignacio:riscv_soc:riscv_soc:reset_n`, `component aignacio:chip:riscv_soc:1.0`, `component aignacio:system:artix_wrapper:1.0`에 `system_00_sys_reset` 추가
- `design aignacio:chip:riscv_soc.design:1.0`: `interconnection reset_n`에 `riscv_cpu.rst` 및 `i_rstgen_main.rst` 추가

### 4. `ahb3lite_interconnect` `slv_HREADY`/`slv_HREADYOUT` 반전 및 CPU `PULP_SECURE` 파라미터 수정

- `component aignacio:ip:ahb3lite_interconnect:1.0`: `slv_HREADY` (`out` → `in`), `slv_HREADYOUT` (`in` → `out`) 방향 및 `slv0`~`slv5` portMap 반전 수정
- `component aignacio:platform:ri5cy_ahb_wrapper:1.0` 및 `component aignacio:ip:riscv_core:1.0`: `rvm_design/tb/inc/config_ri5cy.v`와 일치하도록 `PULP_SECURE=1` (`mtvec` 쓰기 허용으로 벡터 테이블 `0x20000100` 진입)으로 수정 (`DM_HaltAddress`는 Verilator `WIDTHCONCAT` 방지를 위해 기존 `32'h1A110800` 유지)

### 5. TB 빌드 및 `hello_world` 회귀 검증

- `& "C:\Asicland\github\AWorldMagicData\bin\win\awm\awm.exe" sim tb build -vlnv=aignacio:system:artix_wrapper:1.0 -view=hierarchy -generate_verilog=true`
- `& "C:\Asicland\github\AWorldMagicData\bin\win\awm\awm.exe" sim tc run -tb=awm_tb_artix_wrapper_latest -tc=hello_world`
- 출력 로그에서 `Check Printf ...  OK` (`main.c:118`) 및 `Timer ISR!` (`main.c:71`) 확인
