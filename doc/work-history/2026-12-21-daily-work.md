# 2026-12-21 작업 기록

## 14:41 — 프로젝트 absDef `intr_ahb`를 `ahb3lite:a0`와 `HSEL0`로 대체

- 커밋: `dffa2b572630` — 2026-12-21 14:41 — Replace project absDef intr_ahb with ahb3lite a0 and HSEL0
- `component aignacio:ip:ri5cy_to_ahb:1.0`의 `ahb` absDef를 `asicland:if_ahb:ahb3lite:a0`로 바꾸고, `hsel_o`가 `hsel`에 있으므로 `ahb` portMap에서 `HSEL`만 생략했다. `hsel`은 `asicland:if_ahb:ahb3lite:HSEL0`를 유지했다.
- 프로젝트 absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` XML을 삭제했다.
- Convert-Rule 문서의 `ri5cy_to_ahb.ahb`, wrapper converter `ahb`, AHB 카탈로그 설명을 `a0`와 `HSEL` portMap 생략에 맞췄다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:17 — debug HSEL을 `ahb_m2`에 연결하고 wrapper 중복 HSEL interconnection 삭제

- 커밋: `6e456dd8b92e` — 2026-12-21 14:17 — Connect debug HSEL on ahb_m2 and drop duplicate wrapper HSEL links
- `rvm_awm/library/asicland/if_ahb` 133개 VLNV는 매뉴얼과 맞아 XML을 바꾸지 않았다.
- `design aignacio:chip:riscv_soc.design:1.0` interconnection `ahb_m2`에 `debug_unit_ahb_master.hsel`을 넣어 `debug_unit_ahb_master.ahb`, `ahb_interconnect.mst2`와 같이 이었다.
- `design aignacio:platform:ri5cy_ahb_wrapper.design:1.0`에서 `hsel_o` 중복 interconnection `ahb_instr_filter_hsel_o_to_ahb_instr`, `ahb_data_filter_hsel_o_to_ahb_data`와 그 route를 삭제했다. `hsel_o`는 `ahb_instr_bus`/`ahb_data_bus`에 남겼다.
- Convert-Rule 문서의 debug HSEL 설명을 `ahb_m2` 연결에 맞추고, 계획 파일 `.cursor/plans/2026-12/2612211413_if-ahb-usage-check.plan.md`를 같은 커밋에 포함했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 13:46 — `riscv_soc` 클럭을 `core_clk`와 `peri_clk` absDef로 분리

- 커밋: `8cfc0f1f6930` — 2026-12-21 13:46 — Split riscv_soc clocks into core_clk and peri_clk absDefs
- `absDef aignacio:riscv_soc:riscv_soc:core_clk`에서 `uart_00_pclk`, `gpio_00_pclk`, `timer_00_pclk`를 빼고, `absDef aignacio:riscv_soc:riscv_soc:peri_clk`에 그 세 논리를 열었다.
- `component aignacio:chip:riscv_soc:1.0`의 `periph_clk`를 `peri_clk`로 바꾸고, `design aignacio:chip:riscv_soc.design:1.0`에서 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`를 hier `periph_clk`에 연결했다.
- Convert-Rule 문서와 계획 파일 `.cursor/plans/2026-12/2612211345_peri-clk-absdef-split.plan.md`를 같은 커밋에 포함했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 13:26 — if_clock 매뉴얼 라이브러리 교체 및 `riscv_soc` 클럭 interconnection

- 커밋: `c8e3c7f6633a` — 2026-12-21 13:26 — Rebuild if_clock from the manual and connect riscv_soc clocks
- AWorldMagic User Manual에 맞춰 `rvm_awm/library/asicland/if_clock/`를 `busDef asicland:if_clock:clock:1.0`, 상속 사슬(`absDef asicland:if_clock:absdef_ip:0`~`2`, `absDef asicland:if_clock:absdef_last:1.0`), 블록 absDef로 교체하고 옛 `ahb_bus`/`wire_1ch` VLNV를 삭제했다.
- 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:core_clk`를 추가하고, leaf·wrapper·artix·`ip_clock`·`ip_xclk` 클럭 인터페이스를 단일 클럭 absDef로 옮겼다.
- `design aignacio:chip:riscv_soc.design:1.0`은 interconnection `core_clk` 하나로 hier `core_clk`와 leaf 클럭을 묶고, 기본 구성에서 hier `periph_clk`는 연결하지 않았다.
- `doc/IP-XACT-Convert-Rule/clock/clock-flow.md`와 Convert-Rule 문서를 갱신하고, 계획 파일 `.cursor/plans/2026-12/2612211310_if-clock-manual-impl.plan.md`, `.cursor/plans/2026-12/2612211319_riscv-soc-clock-interconnection.plan.md`를 같은 커밋에 포함했다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 10:20 — AHB/APB 버스 라이브러리 재구성 및 `riscv_soc` APB `if_apb_w`/`if_apb_r` 연결

- 커밋: `bfae3b4c9cea` — 2026-12-21 10:20 — Replace AHB/APB bus libraries and group riscv_soc APB
- AWorldMagic User Manual에 맞춰 `rvm_awm/library/asicland/if_ahb/`와 `rvm_awm/library/asicland/if_apb/`를 재구성하고, 기존 `apb4_*`/`ahb3lite_rtl` 라이브러리를 새 `busDef asicland:if_ahb:ahb:1.0`, `busDef asicland:if_apb:apb:1.0` 및 absDef 사슬로 교체했다.
- AHB 사용자 컴포넌트와 `ri5cy_ahb_wrapper`를 새 absDef로 옮기고, `component aignacio:ip:ahb3lite_apb_bridge:1.0`와 `component aignacio:ip:apb_mux:1.0`에 프로젝트 absDef `aignacio:riscv_soc:ahb_to_apb:if_apb_w`, `aignacio:riscv_soc:ahb_to_apb:if_apb_r`, `aignacio:riscv_soc:apb_bus:if_apb_r`를 추가했다.
- `apb_gpio`, `apb_uart_sv`, `apb_timer`, `apb_event_unit`, `rst_ctrl_unit`의 APB 단일 신호 인터페이스를 `if_apb_w`/`if_apb_r`로 묶고, `design aignacio:chip:riscv_soc.design:1.0`의 APB interconnection을 같은 그룹으로 다시 연결했다.
- `doc/IP-XACT-Convert-Rule/` 관련 문서와 계획 파일 `.cursor/plans/2026-12/2612210925_if-apb-if-ahb-reorg.plan.md`, `.cursor/plans/2026-12/2612211005_riscv-soc-apb-if-apb-w-r.plan.md`를 같은 커밋에 포함했다.

## 08:47 — `riscv_soc` `apb_event_unit`과 주변장치 `asicland:if_irq` interconnection 연결

- 커밋: `a89a575bb69a` — 2026-12-21 08:47 — Connect peripheral IRQs to apb_event_unit via asicland:if_irq
- `component aignacio:ip:apb_event_unit:1.0`에 `busDef asicland:if_irq:irq:1.0` / `absDef aignacio:riscv_soc:apb_event_unit:if_irq` 기반 `slave` 인터페이스 `if_irq`를 추가하고 `irq_i[23..28]`을 6개 논리 포트에 portMap했다.
- `component aignacio:ip:apb_uart_sv:1.0`(`absDef asicland:if_irq:uart:a0`), `component aignacio:ip:apb_gpio:1.0`(`absDef asicland:if_irq:gpio:a0`), `component aignacio:ip:apb_timer:1.0`(`irq0`: `absDef asicland:if_irq:timer:a0`, `irq1`: `absDef asicland:if_irq:timer:a1`)의 인터럽트 인터페이스를 `busDef asicland:if_irq:irq:1.0` `master`로 전환했다.
- `design aignacio:chip:riscv_soc.design:1.0`에 4개의 `if_irq` 2-endpoint interconnection·route와 `irq_i[22:0]`/`irq_i[31:29]` 상수 `0` ad-hoc tie-off를 추가하고, `doc/IP-XACT-Convert-Rule/` 관련 문서와 계획 파일(`.cursor/plans/2026-12/2612181955_riscv-soc-if-irq-interconnection.plan.md`)을 함께 커밋했다.

## 08:40 — 프로젝트 전용 `absDef aignacio:riscv_soc:apb_event_unit:if_irq` 생성

- 커밋: `611d7690e227` — 2026-12-21 08:40 — Add project-specific if_irq absDef for apb_event_unit
- `component aignacio:ip:apb_event_unit:1.0`이 `aignacio:chip:riscv_soc.design:1.0`에서 수신하는 6개 인터럽트(`uart_00`, `gpio_00`, `timer_00_overflow`, `timer_00_output_compare`, `timer_01_overflow`, `timer_01_output_compare`)를 `required`로 여는 `absDef aignacio:riscv_soc:apb_event_unit:if_irq` (`rvm_awm/library/aignacio/riscv_soc/apb_event_unit/if_irq/apb_event_unit.absDef.if_irq.xml`)를 생성했다.
- `busDef asicland:if_irq:irq:1.0`을 참조하고 `absDef asicland:if_irq:absdef_last:1.0`을 상속하며, 관련 계획 파일 `.cursor/plans/2026-12/2612210820_project-if-irq-absdef.plan.md`를 같은 커밋에 포함했다.
- 다른 작업에서 진행 중인 컴포넌트 XML 수정과 `riscv_soc.design.1.0.xml` 연결은 이번 커밋에서 제외했다.

## 08:39 — 공통 `asicland:if_irq` busDef 및 absDef 라이브러리 추가

- 커밋: `dde783244785` — 2026-12-21 08:39 — Add shared asicland:if_irq busDef and absDef library
- RVM의 `rvm_awm/library/asicland/if_irq/` 아래에 공통 `busDef asicland:if_irq:irq:1.0`, 상속 사슬(`absDef asicland:if_irq:absdef_ip:0`~`2`, `absDef asicland:if_irq:absdef_last:1.0`), 그리고 블록별 absDef(`gpio`, `uart`, `timer`, `dma`, `qspi`, `spi_dual`) 37개 XML을 추가했다.

## 08:39 — Asicland Bus Model 스킬 추가 및 버스 규칙 보강

- 커밋: `4d530fcdfcfa` — 2026-12-21 08:39 — Add Asicland Bus Model skill and update bus reference rules
- `.cursor/skills/asicland-bus-model/SKILL.md`를 추가하고 경량 조회/전체 조회 분기 및 `AWorldMagicData` 루트 재귀 검색 금지 가드를 반영했다.
- `.cursor/rules/bus-abs-def.mdc`, `.cursor/rules/project-context.mdc`, `.cursor/rules/outside-project-files.mdc`에 로컬 AWorldMagic User Manual HTML 참조 경로와 `asicland:if_*` absDef VLNV 축 요약을 반영했다.
