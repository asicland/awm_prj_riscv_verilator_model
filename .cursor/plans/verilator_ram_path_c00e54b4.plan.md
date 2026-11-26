---
name: Verilator RAM path
overview: Verilator 5.052에서 깨지는 IRAM/DRAM 백도어 경로를, rl_ram_1r1w의 unnamed genblk 대신 명시적 generate 이름으로 고정한다.
todos:
  - id: label-generate
    content: rl_ram_1r1w.sv의 세 begin에 gen_n3xs, gen_n3x, gen_generic 라벨을 붙인다
    status: completed
  - id: update-soc-path
    content: riscv_soc.sv writeWordIRAM/writeWordDRAM 경로를 gen_generic.ram_inst.mem_array로 바꾼다
    status: completed
  - id: verify-note
    content: Ubuntu에서 make all로 Verilator 5.052 elaboration을 확인한다
    status: completed
isProject: false
---

# Verilator RAM 계층 경로 고정

- **Created**: 2026-11-26 14:06
- **Last Modified**: 2026-11-26 14:06

## Summary

`writeWordIRAM` / `writeWordDRAM`이 Verilator 4.018의 unnamed generate 이름 `genblk2.genblk2`를 하드코딩하고 있다. Verilator 5.052는 그 스코프를 만들지 않아 `make all`이 실패한다. `rl_ram_1r1w`의 세 `begin`에 이름을 붙이고, SoC 경로는 GENERIC 분기의 그 이름을 쓰게 한다.

## 원인

ELF 로더는 [riscv_design/tb/cpp/testbench.cpp](riscv_design/tb/cpp/testbench.cpp)에서 `writeWordIRAM` / `writeWordDRAM`을 호출한다. 두 함수는 [riscv_design/tb/wrappers/riscv_soc.sv](riscv_design/tb/wrappers/riscv_soc.sv)에서 다음 경로로 메모리를 쓴다.

```systemverilog
instr_ram.ram_inst.genblk2.genblk2.ram_inst.mem_array[addr_val] = word_val;
data_ram.ram_inst.genblk2.genblk2.ram_inst.mem_array[addr_val] = word_val;
```

`instr_ram` / `data_ram`은 `ahb3lite_sram1rw`이고, 그 안의 `ram_inst`는 `rl_ram_1r1w`이다. `TECHNOLOGY("GENERIC")`이면 [riscv_design/ips/memory/rtl/verilog/rl_ram_1r1w.sv](riscv_design/ips/memory/rtl/verilog/rl_ram_1r1w.sv)의 `else` 분기가 `rl_ram_1r1w_generic` 인스턴스 `ram_inst`를 만든다. `mem_array`는 그 모듈의 변수이며, generic RAM 안의 `write` generate에는 들어 있지 않다.

```mermaid
flowchart TD
  socRam["instr_ram or data_ram"] --> wrap["ram_inst rl_ram_1r1w"]
  wrap --> genGeneric["gen_generic"]
  genGeneric --> genericRam["ram_inst rl_ram_1r1w_generic"]
  genericRam --> memArray["mem_array"]
```

## 변경

1. [riscv_design/ips/memory/rtl/verilog/rl_ram_1r1w.sv](riscv_design/ips/memory/rtl/verilog/rl_ram_1r1w.sv)의 세 unnamed `begin`에만 라벨을 붙인다. 조건, 인스턴스 이름 `ram_inst`, 포트 연결은 그대로 둔다.
   - N3XS 분기: `begin : gen_n3xs`
   - N3X 분기: `begin : gen_n3x`
   - GENERIC 분기: `begin : gen_generic`
2. [riscv_design/tb/wrappers/riscv_soc.sv](riscv_design/tb/wrappers/riscv_soc.sv)의 두 대입을 다음으로 바꾼다.
   - `instr_ram.ram_inst.gen_generic.ram_inst.mem_array[addr_val] = word_val;`
   - `data_ram.ram_inst.gen_generic.ram_inst.mem_array[addr_val] = word_val;`

함수 옆 주석에, 이 이름이 `rl_ram_1r1w`의 GENERIC generate 라벨이라고 한 줄 남긴다. `testbench.cpp` 호출부와 README의 Verilator 4.018 서술은 바꾸지 않는다.

## 확인

Ubuntu 호스트에서 `riscv_design/` 기준 `make all`로 Verilator 5.052 elaboration이 735/744행 오류 없이 끝나는지 본다. 이 Windows 편집 환경에서는 Verilator를 실행하지 않는다.

## 범위 밖

- `rl_ram_1r1w_generic`의 `mem_array`나 `write` generate
- N3X / N3XS 메모리 동작
- Verilator 버전 다운그레이드
