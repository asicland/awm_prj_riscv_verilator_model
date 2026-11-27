---
name: maketb ahb3lite_if cause
overview: sim_list.f에 ahb3lite_if.sv와 apb4_if.sv가 들어가도록, 이미 인스턴스된 library 컴포넌트의 rtlSource에 두 파일을 추가한다.
todos:
  - id: add-ahb-if
    content: aignacio:ip:ahb3lite_interconnect:1.0 rtlSource에 ahb3lite_if.sv 추가
    status: completed
  - id: add-apb-if
    content: aignacio:ip:ahb3lite_apb_bridge:1.0 rtlSource에 apb4_if.sv 추가
    status: completed
isProject: false
---

# maketb ahb3lite_if 누락 원인

- **Created**: 2026-11-27 15:39
- **Last Modified**: 2026-11-27 15:45

## Summary

[maketb_tb_roa_remote.log](rvm_awm/simulation/output/maketb_tb_roa_remote.log)의 에러는 `riscv_soc` RTL 버그가 아니다. `verilator -f sim_list.f`가 컴파일한 목록에 `ahb3lite_if` 정의가 없어서, [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv) 110행의 인터페이스 배열 `ahb_master`를 모듈 인스턴스로 잘못 보고 `HSEL` 등을 찾지 못했다.

## 로그가 멈춘 지점

- 명령은 `tb_compile.py`가 작업 디렉터리에서 `verilator ... -f sim_list.f`를 실행한 것이다.
- 첫 에러는 [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv) 154행이다.

```109:112:rvm_design/tb/wrappers/riscv_soc.sv
  ahb3lite_if #(`AHB_HADDR_SIZE, `AHB_HDATA_SIZE) ahb_slave [`AHB_SLAVES_NUM] ();
  ahb3lite_if #(`AHB_HADDR_SIZE, `AHB_HDATA_SIZE) ahb_master [`AHB_MASTERS_NUM] ();
  apb4_if #(`APB_PADDR_SIZE, `APB_PDATA_SIZE) apb_ahb_bridge ();
  apb4_if #(`APB_PADDR_SIZE, `APB_PDATA_SIZE) apb_slaves [`APB_SLAVES_NUM] ();
```

- 인터페이스 본체는 [ahb3lite_if.sv](rvm_design/ips/utils/ahb3lite_if.sv)의 `interface ahb3lite_if`이다. `HSEL`, `HADDR`, `HREADYOUT`는 이 파일에 있다.
- 이번 실행의 목록 [sim_list.f](rvm_sim/sim/awm_tb_artix_wrapper_1127_153605/sim_list.f)에는 `ahb3lite_if.sv`가 없다. Verilator는 정의를 못 찾으면 그 이름을 없는 모듈로 취급하고, 점 참조 `ahb_master[m].HSEL`을 전부 에러로 찍은 뒤 `--error-limit=50`에서 중단했다.

## 원본 성공 로그와의 차이

[make_all_origin_success.log](rvm_awm/simulation/output/make_all_origin_success.log) 1행은 `rvm_design/Makefile`의 Verilator 인자다. 그 목록에는 다음이 있다.

- `ips/utils/ahb3lite_if.sv`
- `ips/utils/apb4_if.sv`

이번 `sim_list.f`에는 둘 다 없다. include 경로는 이미 `ips/riscv/rtl/include`가 들어가 있어, 직전 로그의 `` `USE_APU_* `` / `apu_macros.sv` 문제와는 다른 실패다.

`apb4_if`도 [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv) 111–112행에서 쓰인다. `ahb3lite_if`만 넣으면 같은 형태의 에러가 `apb4_if`에서 다시 난다.

성공 명령에는 있고 이번 `sim_list.f`에는 없는 다른 파일도 있다. 이번 로그는 인터페이스 에러 50개에서 끊겨 아직 여기까지 도달하지 않았다.

- `ips/utils/cluster_clock_inverter.sv`, `ips/utils/io_generic_fifo.sv`, `ips/utils/pulp_clock_mux2.sv`
- `ips/apb_event_unit/generic_service_unit.sv`, `sleep_unit.sv`
- `ips/riscv/tb/dm/riscv_tb_pkg.sv`, `ips/riscv/tb/dm/boot_rom.sv`, `ips/riscv/tb/core/cluster_clock_gating.sv`
- `ips/riscv/rtl/register_file_test_wrap.sv`
- `ips/common_cells/include/common_cells/registers.svh`
- memory 모델 여러 개 (`rl_ram_1rw.sv`, `rl_queue.sv`, easic 변형)

반대로 이번 `sim_list.f`에만 있는 `tb/wrappers/fpga_wrapper/fpga_wrapper.sv`는 성공 명령에 없다. 이번 에러 메시지의 원인은 아니다.

## 수정

AWorldMagic은 디자인에 인스턴스된 컴포넌트의 `rtlSource`만 `sim_list.f`로 모은다. 새 컴포넌트를 `rvm_awm/library`에만 만들면 인스턴스가 없어 목록에 들어가지 않는다. 이미 `aignacio:chip:riscv_soc:1.0` 디자인에 있는 library 컴포넌트의 `rtlSource`에 파일을 추가한다.

- `aignacio:ip:ahb3lite_interconnect:1.0` — [ahb3lite_interconnect.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml)의 `rtlSource`에 `$(REPO_DESIGN)/ips/utils/ahb3lite_if.sv` (`systemVerilogSource`)
- `aignacio:ip:ahb3lite_apb_bridge:1.0` — [ahb3lite_apb_bridge.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_apb_bridge/1.0/ahb3lite_apb_bridge.1.0.xml)의 `rtlSource`에 `$(REPO_DESIGN)/ips/utils/apb4_if.sv` (`systemVerilogSource`)

디자인 XML과 다른 누락 파일은 이번 범위가 아니다. 반영 후 `sim_list.f`를 다시 만들면 두 경로가 컴파일 목록에 포함된다.
