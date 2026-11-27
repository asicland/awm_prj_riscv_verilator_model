---
name: tb run verilator elf
overview: tb_run.py가 simv 대신 SEL_DIR/output_verilator/riscv_soc를 실행하고, 테스트케이스 빌드 결과물은 SEL_DIR/AWM_TEST_CASE에 만든다.
todos:
  - id: replace-simv-cmd
    content: generate_command의 simv 명령을 ${SEL_DIR}/output_verilator/riscv_soc 와 ${SEL_DIR}/${AWM_TEST_CASE}/${AWM_TEST_CASE}.elf 로 바꾼다
    status: completed
  - id: build-testcase-make
    content: rom_cpu 대신 make -C sw/${TEST} 를 ODIR와 TEMP가 ${SEL_DIR}/${AWM_TEST_CASE} 가 되도록 실행한다. PATH는 넣지 않는다
    status: completed
  - id: sw-makefile-odir
    content: hello_world와 boot_rom Makefile의 맵 경로를 $(ODIR)/image.map 으로 바꾸고 mkdir는 $(TEMP)를 만든다
    status: completed
  - id: drop-project-json
    content: tb_run.py에서 project_roa.json 읽기를 제거한다
    status: completed
isProject: false
---

# tb_run Verilator 실행

- **Created**: 2026-11-27 17:08
- **Last Modified**: 2026-11-27 17:12

## Summary

[tb_run.py](rvm_tool/bin/tb_run.py)의 실행 대상을 `simv`에서 `${SEL_DIR}/output_verilator/riscv_soc`로 바꾼다. 이 바이너리는 [testbench.cpp](rvm_design/tb/cpp/testbench.cpp)에서 `argv[1]`로 ELF를 받는다. 테스트케이스 빌드 결과물은 `${SEL_DIR}/${AWM_TEST_CASE}`에 만든다.

## 실행 명령

`generate_command`의 VCS 명령(`simv`, `+vcs+licqueue`, `+notimingcheck`, `-l`, `+TEST_CASE_HEX`)을 다음으로 바꾼다.

```
${SEL_DIR}/output_verilator/riscv_soc ${SEL_DIR}/${AWM_TEST_CASE}/${AWM_TEST_CASE}.elf
```

`SEL_DIR`은 [regression.sh](rvm_awm/simulation/regression.sh)가 넣는 테스트벤치 디렉터리다. 같은 스크립트 6행이 `TEST=${AWM_TEST_CASE}`이므로 `tb_run.py`는 `ENV['TEST']`로 이 경로를 만든다. ELF 파일 이름은 sw Makefile의 `TARGET_NAME=$(notdir $(pwd))`라서 테스트케이스 디렉터리 이름과 같다. `hello_world`이면 `${SEL_DIR}/hello_world/hello_world.elf`이다.

시뮬레이션이 chdir하는 `${SEL_DIR}/${TEST}_${time}`과는 다른 디렉터리다. ELF 경로는 절대 경로로 넘긴다.

## 테스트케이스 빌드

`main`의 `run_make_target('rom_cpu')`를 뺀다. 그 대신 `REPO_DESIGN`의 sw Makefile을 다음처럼 실행한다.

```
make -C ${REPO_DESIGN}/sw/${TEST} PREFIX=riscv-none-elf- ODIR=${SEL_DIR}/${TEST} TEMP=${SEL_DIR}/${TEST}
```

`ODIR`과 `TEMP`는 Makefile에서 `:=`로 두지만, make 명령행 값이 그 대입을 덮어쓴다. `hello_world`이면 elf, bin, asm, data, map, 오브젝트는 모두 `${SEL_DIR}/hello_world/`에 생긴다.

크로스툴 `PATH`는 [regression.sh](rvm_awm/simulation/regression.sh) 4행에서 이미 `~/opt/toolchains/xpack-riscv-none-elf-gcc-15.2.0-1/bin`을 앞에 둔다. `make run`이 그 환경을 물려받으므로 `tb_run.py`는 `PATH`를 다시 넣지 않는다. `tc_build.sh` 자체는 호출하지 않는다. 그 스크립트는 로그 파일까지 만들고, 산출물을 `sw/${TEST}/output`에 둔다.

## sw Makefile

[hello_world Makefile](rvm_design/sw/hello_world/Makefile)과 [boot_rom Makefile](rvm_design/sw/boot_rom/Makefile)은 맵 파일을 `output/image.map`에 고정한다. `ODIR`만 바꾸면 링크가 `sw/${TEST}/output`을 찾는다. 두 파일의 맵 옵션을 `-Wl,-Map=$(ODIR)/image.map`으로 바꾼다.

같은 파일의 `mkdir -p $(ODIR)_temp`는 `mkdir -p $(TEMP)`로 바꾼다. `ODIR`이 절대 경로이면 지금 식은 `${SEL_DIR}/${TEST}_temp`를 만든다.

`-Tsections.ld`는 `make -C`의 작업 디렉터리인 `sw/${TEST}` 기준이라 그대로 둔다.

## project_roa.json

실행 파일과 ELF 경로는 `SEL_DIR`, `REPO_DESIGN`, `TEST`로 충분하다. `project_roa.json`을 읽지 않는다.
