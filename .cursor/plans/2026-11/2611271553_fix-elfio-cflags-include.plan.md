---
name: fix elfio cflags include
overview: make tb의 g++ 실패는 -CFLAGS의 include가 tb/cpp라서 elfio 헤더를 못 찾기 때문이다. 성공 빌드와 같이 tb/cpp/elfio를 절대 경로로 넣는다.
todos:
  - id: fix-cflags-inc
    content: tb_compile.py -CFLAGS 의 -I를 rvm_design/tb/cpp/elfio 절대 경로로 바꾼다
    status: completed
isProject: false
---

# ELF include 경로 수정

- **Created**: 2026-11-27 15:53
- **Last Modified**: 2026-11-27 15:53

## Summary

[maketb_tb_roa_remote.log](rvm_awm/simulation/output/maketb_tb_roa_remote.log)에서 Verilator는 통과한다. `g++`가 `testbench.cpp`를 컴파일할 때 `elfio/elfio/elfio.hpp` 42행의 `<elfio/elf_types.hpp>`를 찾지 못해 `testbench.o`가 실패한다.

## 원인

[tb_compile.py](rvm_tool/bin/tb_compile.py) 376행 `-CFLAGS`의 `-I`가 `rvm_design/tb/cpp`이다. 실제 헤더는 `rvm_design/tb/cpp/elfio/elfio/elf_types.hpp`이다. `-I`는 그 부모인 `tb/cpp/elfio`여야 한다.

[rvm_design/Makefile](rvm_design/Makefile) 178행 `INC_CPP`는 `../tb/cpp/elfio`이다. 원본은 `rvm_design/output_verilator`에서 make하므로 그 상대 경로가 맞다. 이번 make는 `rvm_sim/sim/awm_tb_.../output_verilator`에서 돌아가므로 같은 상대 경로는 쓸 수 없다. `cpp_dir / 'elfio'` 절대 경로를 `-CFLAGS`에 넣는다.

416행 `-I{cpp_dir}`는 Verilator의 Verilog include이다. 이번 `g++` 에러의 원인이 아니므로 그대로 둔다.

## 수정

[tb_compile.py](rvm_tool/bin/tb_compile.py)에서 `cflags`의 `-I{cpp_dir}`만 `-I{cpp_dir / 'elfio'}`로 바꾼다.
