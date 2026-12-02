---
name: verilator public functions
overview: make tb는 Verilog elaboration을 통과한 뒤, 생성된 riscv_soc에 Verilator public 함수가 없어 testbench.cpp의 core->riscv_soc 호출이 실패합니다. 원본 래퍼의 함수 다섯 개를 생성 모듈 안에 넣고, 다음 생성에서도 유지합니다.
todos:
  - id: vh-footer
    content: 원본 public 함수 5개를 생성 넷 이름으로 riscv_soc.verilator_public.vh에 적는다
    status: completed
  - id: xml-hook
    content: aignacio:chip:riscv_soc:1.0 vendorExtensions에 footer 파일 이름을 적는다
    status: completed
  - id: generator-include
    content: writeModuleEnd가 확장이 있을 때 endmodule 앞에 include를 낸다
    status: completed
  - id: regen-tb
    content: riscv_soc.v를 다시 생성하고 make tb의 riscv_soc 멤버 오류 6곳이 사라지는지 확인한다
    status: completed
isProject: false
---

# Verilator public 함수를 생성 모듈에 넣기

- **Created**: 2026-11-28 18:14
- **Last Modified**: 2026-11-28 18:19

## Summary

[maketb_tb_roa_remote.log](rvm_awm/simulation/output/maketb_tb_roa_remote.log)의 오류는 한 종류다. Verilator elaboration은 통과했고, `testbench.o` 컴파일이 `Vriscv_soc`에 `riscv_soc` 멤버가 없다고 실패한다. [testbench.cpp](rvm_design/tb/cpp/testbench.cpp)는 `core->riscv_soc->getbufferReq()`, `printfbufferReq()`, `writeRstAddr()`, `writeWordIRAM()`, `writeWordDRAM()`을 호출한다. `core`는 `Vriscv_soc*`다.

Verilator는 `/* verilator public */` 함수가 있는 모듈 인스턴스를 모델 클래스의 포인터로 연다. 원본 [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv) 707–748행의 함수는 top 모듈 `riscv_soc` 안에 있으므로 포인터 이름이 `riscv_soc`다. 생성 파일 [riscv_soc.v](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.v)에는 이 함수가 없다. 포인터도 생기지 않는다.

`${REPO_DESIGN}`은 `rvm_design/`이다. 이 폴더의 파일은 읽기만 한다. [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv), [testbench.cpp](rvm_design/tb/cpp/testbench.cpp), [rst_ctrl_unit.sv](rvm_design/ips/utils/rst_ctrl_unit.sv), SRAM RTL, Makefile을 고치거나 옮기거나 지우지 않는다. 생성 [riscv_soc.v](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.v)도 손으로 고치지 않는다. 다음 Generate Verilog가 덮어쓴다.

## 원본과 생성본의 식

함수 본문만 생성 넷 이름에 맞춘다. 계층 경로는 인스턴스 이름이 같아서 그대로다.

- `ahb_master[1].HWDATA`, `HADDR`, `HWRITE`는 CPU 데이터 마스터다. 생성본의 interconnection `ahb_m1` 넷 `ahb_m1_HWDATA`, `ahb_m1_HADDR`, `ahb_m1_HWRITE`다. printf 주소 `32'h1C00_0000`은 유지한다.
- `rst_ctrl.rst_addr`는 유지한다. 생성 인스턴스 이름은 `rst_ctrl`이고, [rst_ctrl_unit.sv](rvm_design/ips/utils/rst_ctrl_unit.sv)의 내부 `rst_addr`다. 포트 `rst_addr_o`가 아니다.
- `instr_ram.ram_inst.gen_generic.ram_inst.mem_array`와 `data_ram`의 같은 경로는 유지한다. 두 인스턴스 모두 `ahb3lite_sram1rw`이고 `TECHNOLOGY`는 `"GENERIC"`이라 `gen_generic`이 생긴다.

함수는 `` `ifdef VERILATOR `` 안에 두고, 각 함수 선언 바로 다음에 `/* verilator public */`을 둔다. 원본과 같다.

## 변경 범위

- 쓴다: `rvm_awm/`의 footer 파일과 `aignacio:chip:riscv_soc:1.0` XML, AWorldMagic `ComponentVerilogWriter`.
- 쓰지 않는다: `${REPO_DESIGN}` 아래 전부. 원본 함수는 그 폴더에서 베끼기만 하고, 맞출 넷 이름만 생성본 기준으로 바꾼다.

## 구현

- 함수 본문은 [rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.verilator_public.vh](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.verilator_public.vh)에 둔다. `module`과 `endmodule`은 넣지 않는다.
- [riscv_soc.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.1.0.xml)의 `ipxact:vendorExtensions`에 이 파일 이름을 적는다. component `aignacio:chip:riscv_soc:1.0`만 가진다.
- [ComponentVerilogWriter.cpp](C:\AsicLand\gitlab\al_sw_tools\AWorldMagic\src_qt\Plugins\VerilogGenerator\ComponentVerilogWriter\ComponentVerilogWriter.cpp)의 `writeModuleEnd`가 그 확장이 있으면 `endmodule` 앞에 `` `include "riscv_soc.verilator_public.vh" ``를 쓴다. 확장이 없는 component는 지금처럼 `endmodule`만 쓴다. include는 생성 `.v`와 같은 폴더에서 찾는다.

## 확인

AWorldMagic으로 `aignacio:chip:riscv_soc:1.0`을 다시 생성한 뒤 `make tb`를 돌린다. `testbench.cpp`의 `riscv_soc` 멤버 오류 6곳이 없어지면 된다. `IdcodeValue`와 include 경로는 이 로그의 오류가 아니므로 건드리지 않는다.
