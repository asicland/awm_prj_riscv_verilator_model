# 2026-11-28 작업 기록

## 18:40 — 생성 riscv_soc에 Verilator public 함수를 유지

- 커밋: `0899cf330282` — 2026-11-28 18:40 — Keep Verilator public functions in generated riscv_soc
- `testbench.cpp`가 `core->riscv_soc`의 public 함수를 호출하는데, 생성 모듈에는 그 함수가 없었다.
- 함수 다섯 개를 `riscv_soc.verilator_public.vh`에 두고, `aignacio:chip:riscv_soc:1.0`의 `AWM:verilogFooter`와 fileSet dependency로 include되게 했다. `rvm_design`은 바꾸지 않았다.

## 18:10 — APB·AHB 배열 포트를 unpacked로 생성하는 계획

- 커밋: `fb64fe8ebc67` — 2026-11-28 18:10 — Record the unpacked array Verilog generation plan
- 생성 `riscv_soc`가 IP-XACT 배열을 packed wire로 쓰고 인덱스를 빼서, AHB interconnect와 APB mux의 unpacked 포트에 연결되지 않았다.
- 계획은 `wire [31:0] name [N]` 선언과 portMap·ad-hoc partSelect의 `[index]` 대입을 적는다. 생성기 수정은 AWorldMagic 커밋 `a7b547dfe20b`에 있다.

## 17:00 — 로컬 WSL Verilator와 RISC-V 툴체인 경로

- 커밋: `b177ac52162b` — 2026-11-28 17:00 — Point the simulation scripts at the local WSL tools
- `awm.sim_cfg.json`의 tool_server를 wsl로 두고, `make_tb.sh`는 로컬 Verilator 5.052를, `regression.sh`와 `tc_build.sh`는 로컬 xpack 툴체인을 PATH에 넣는다.
- `tb_compile.py`에 `-Wno-UNOPTTHREADS`를 넣었고, `.gitignore`에 `*.o`와 `*.so`를 추가했다.

## 17:00 — APB 디코드를 dec_r 버스 하나와 32'h tiedValue로 연결

- 커밋: `649b12f0aa38` — 2026-11-28 17:00 — Connect APB slaves through one indexed dec_r bus
- `asicland:if_apb:apb4_absdef` 0부터 last와 `asicland:if_apb:apb4_rtl` 조각, `dec_r_0`, `dec_r`를 라이브러리에 두었다. `PADDR`는 두 absDef에 없다.
- `aignacio:ip:apb_mux:1.0`의 `slv` 하나와 주변장치 `decode`를 interconnection `apb_decode_slv`로 연결했다. logical 0은 gpio, 1은 uart, 2는 timer, 3은 event unit, 4는 rst_ctrl이다.
- 슬롯별 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR` ad-hoc은 뺐다. `slv_addr`와 `slv_mask`의 `tiedValue`는 `32'h`로 바꿨다.
