---
name: maketb missing modules
overview: 이번 make tb의 MODMISSING 7건은 sim_list.f에 없는 하위 모듈 6개 때문이다. 그 모듈을 인스턴스하는 library 컴포넌트의 rtlSource에 성공 로그와 같은 RTL 경로를 추가한다.
todos:
  - id: add-riscv-core-files
    content: aignacio:ip:riscv_core:1.0 rtlSource에 register_file_test_wrap.sv와 cluster_clock_gating.sv 추가
    status: completed
  - id: add-dmi-jtag-files
    content: aignacio:ip:dmi_jtag:1.0 rtlSource에 cluster_clock_inverter.sv와 pulp_clock_mux2.sv 추가
    status: completed
  - id: add-event-unit-files
    content: aignacio:ip:apb_event_unit:1.0 rtlSource에 generic_service_unit.sv와 sleep_unit.sv 추가
    status: completed
isProject: false
---

# maketb 누락 모듈 추가

- **Created**: 2026-11-27 15:48
- **Last Modified**: 2026-11-27 15:48

## Summary

[maketb_tb_roa_remote.log](rvm_awm/simulation/output/maketb_tb_roa_remote.log)는 Verilator가 모듈 7곳을 찾지 못하고 끝난다. `ahb3lite_if` 에러는 더 이상 없다. 빠진 파일은 [make_all_origin_success.log](rvm_awm/simulation/output/make_all_origin_success.log)의 소스 목록에 있고, 인스턴스하는 컴포넌트의 `rtlSource`에는 없다.

## 추가할 파일

AWorldMagic은 인스턴스된 컴포넌트의 `rtlSource`만 `sim_list.f`에 넣는다. 새 컴포넌트는 만들지 않고, 이미 디자인에 있는 컴포넌트에 `systemVerilogSource`로 붙인다.

- `aignacio:ip:riscv_core:1.0` — [riscv_core.1.0.xml](rvm_awm/library/aignacio/ip/riscv_core/1.0/riscv_core.1.0.xml)
  - `$(REPO_DESIGN)/ips/riscv/rtl/register_file_test_wrap.sv` (`riscv_id_stage.sv` 956행)
  - `$(REPO_DESIGN)/ips/riscv/tb/core/cluster_clock_gating.sv` (`riscv_core.sv` 441행). `ips/riscv/tb/verilator-model/` 사본은 쓰지 않는다. 성공 로그는 `tb/core` 쪽이다.
- `aignacio:ip:dmi_jtag:1.0` — [dmi_jtag.1.0.xml](rvm_awm/library/aignacio/ip/dmi_jtag/1.0/dmi_jtag.1.0.xml)
  - `$(REPO_DESIGN)/ips/utils/cluster_clock_inverter.sv` (`dmi_jtag_tap.sv` 215행)
  - `$(REPO_DESIGN)/ips/utils/pulp_clock_mux2.sv` (`dmi_jtag_tap.sv` 220행)
- `aignacio:ip:apb_event_unit:1.0` — [apb_event_unit.1.0.xml](rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml)
  - `$(REPO_DESIGN)/ips/apb_event_unit/generic_service_unit.sv` (82행, 105행)
  - `$(REPO_DESIGN)/ips/apb_event_unit/sleep_unit.sv` (128행)

`generic_service_unit.sv`와 `sleep_unit.sv`는 `` `include "defines_event_unit.sv" ``를 한다. 이 include와 `+incdir+`는 이미 `aignacio:ip:apb_event_unit:1.0`의 `rtlSource`에 있다.

디자인 XML은 바꾸지 않는다. 파일 목록을 다시 만든 뒤 `make tb`를 실행해야 `sim_list.f`에 반영된다.
