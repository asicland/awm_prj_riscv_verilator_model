# 2026-11-27 작업 기록

## 17:37 — AWorldMagic 회귀를 Verilator SoC로 실행

- 커밋: `a51c9533ab53` — 2026-11-27 17:37 — Run AWorldMagic regression on the Verilator SoC
- `tb_compile.py`가 Verilator로 `riscv_soc`를 만들고, `tb_run.py`는 `${SEL_DIR}/output_verilator/riscv_soc`에 `${SEL_DIR}/${TEST}/${TEST}.elf`를 넘겨 실행한다. 펌웨어 make의 산출 경로는 그 디렉터리이고, 크로스툴 PATH는 `regression.sh`에 둔다.
- `aignacio:chip:riscv_soc:1.0`, `aignacio:platform:ri5cy_ahb_wrapper:1.0`, `aignacio:system:artix_wrapper:1.0`과 인스턴스된 IP의 rtlSource에 래퍼 RTL과 누락 모듈을 넣었다. `hello_world`와 `boot_rom`의 맵 파일은 `$(ODIR)`를 따른다.
- 생성 sim_list, 시뮬레이션 로그, filesync 해시, Kactus stub `ri5cy_ahb_wrapper.v`는 커밋하지 않았다.
