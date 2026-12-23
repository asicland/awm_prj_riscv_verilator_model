# 2026-12-23 작업 기록

## 16:56 — `riscv_soc` Timer ISR 경로 IP-XACT Bus 연결 및 `hello_world` 회귀 검증

- 커밋: `f578b25e6e81` — 2026-12-23 16:56 — Fix riscv_soc Timer ISR path using IP-XACT buses without ad-hoc ports
- `rvm_awm/rtl/riscv_irq_encoder.sv` 및 `component aignacio:ip:riscv_irq_encoder:1.0`을 추가하고 `apb_event_unit.irq_out`(`busDef asicland:if_event:event:1.0` / `absDef asicland:if_event:absdef_ip0:1.0`) → `u_irq_encoder` → `riscv_cpu.irq` → `riscv_core_i.irq`(`busDef asicland:if_wire:wire_mosi:1.0` / `absDef asicland:if_wire:wire_mosi_bit32:1.0`)를 ad-hoc 없이 IP-XACT Bus로 연결했다.
- `rvm_awm/rtl/periph_clk_mux.sv` 및 `component aignacio:ip:periph_clk_mux:1.0`(`USE_SAME_CLOCK_CORE_PERIPH` 파라미터, `busDef asicland:if_clock:clock:1.0`)을 추가해 `design aignacio:chip:riscv_soc.design:1.0`에서 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`에 클럭을 공급했다.
- `absDef aignacio:riscv_soc:riscv_soc:reset_n`, `component aignacio:chip:riscv_soc:1.0`, `component aignacio:system:artix_wrapper:1.0`에 `system_00_sys_reset`을 추가하고 `interconnection reset_n`에 `riscv_cpu.rst`와 `i_rstgen_main.rst`를 연결했다.
- `component aignacio:ip:ahb3lite_interconnect:1.0`의 `slv_HREADY`/`slv_HREADYOUT` 방향과 `slv0`~`slv5` portMap 반전을 바로잡고, `component aignacio:ip:riscv_core:1.0` 및 `component aignacio:platform:ri5cy_ahb_wrapper:1.0`의 `PULP_SECURE`를 `1`로 맞췄다.
- 계획 파일 `.cursor/plans/2026-12/2612231540_riscv-soc-timer-isr-bus-fix.plan.md`를 같은 커밋에 포함했고, `awm.exe` TB 빌드 및 `hello_world` 실행에서 `Check Printf ...  OK`와 `Timer ISR!` 출력을 확인했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 16:55 — AWorldMagic TB 생성 및 `hello_world` 검증 Cursor rule 추가

- 커밋: `3b1aaf3e305c` — 2026-12-23 16:55 — Add Cursor rule for AWorldMagic TB build and hello_world validation
- `rvm_awm/library/` 및 `rvm_awm/designs/` 수정 후 `awm.exe sim tb build`와 `awm.exe sim tc run`(`hello_world`) 실행 절차를 `.cursor/rules/awm-simulation-validation.mdc`로 추가했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 16:28 — `if_reset_hw` / `if_reset_sw` / `if_reset_en` 라이브러리 구축 및 RVM 리셋 이전

- 커밋: `8ad0b55433b5` — 2026-12-23 16:28 — Migrate RVM reset libraries to if_reset_hw, if_reset_sw, and if_reset_en
- 기존 `rvm_awm/library/asicland/if_hw_reset/`(17개 XML)와 `rvm_awm/library/asicland/if_reset/`(26개 XML)를 삭제하고, 외부 리셋용 `rvm_awm/library/asicland/if_xrst/`는 유지했다.
- AWorldMagic User Manual 기준에 맞춰 `busDef asicland:if_reset_hw:reset:1.0`, `busDef asicland:if_reset_sw:reset:1.0`, `busDef asicland:if_reset_en:reset:1.0` 및 상속 사슬(`absdef_ip:0`~`2` → `absdef_last:1.0`)과 12개 블록 absDef를 각 137개 XML(총 411개)로 생성했다.
- 프로젝트 absDef `absDef aignacio:riscv_soc:riscv_soc:reset_n`을 추가하고, `component asicland:ip_xrst:convert_to_reset:ext_reset_to_wire_sw`, `rvm_awm/library/aignacio/ip/` 17개 leaf IP(18개 리셋 인터페이스), `component aignacio:platform:ri5cy_ahb_wrapper:1.0`, `component aignacio:chip:riscv_soc:1.0`, `design aignacio:chip:riscv_soc.design:1.0` 설명, `component aignacio:system:artix_wrapper:1.0`을 새 리셋 VLNV로 이전했다.
- 계획 파일 `.cursor/plans/2026-12/2612231553_if-reset-hw-sw-en-migration.plan.md`를 같은 커밋에 포함했고, `awm.exe`로 `component aignacio:system:artix_wrapper:1.0` hierarchy view Verilog 생성 및 테스트벤치 빌드를 오류 없이 확인했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.
