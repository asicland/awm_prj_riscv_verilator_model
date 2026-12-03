# awm_prj_riscv_verilator_model (RVM)

AWorldMagic용 RISC-V Verilator 예제 프로젝트입니다.

[AWorldMagic Verilator Ex1](https://asicland.github.io/aworldmagic/simulation/verilator-ex1.html) 문서에서 다루는 예제 저장소입니다. 문서의 `git clone` 대상이 이 프로젝트입니다.

## 원본 소스

업스트림 SoC·RTL·펌웨어·Verilator 테스트벤치는 다음 저장소를 바탕으로 합니다.

- [aignacio/riscv_verilator_model](https://github.com/aignacio/riscv_verilator_model)

이 저장소(RVM)는 위 원본 위에 AWorldMagic(IP-XACT 등) 산출물을 두고 Verilator 시뮬레이션 예제로 쓰는 형태입니다.

## 폴더 구성

| 폴더 | 역할 |
|------|------|
| `rvm_awm/` | AWorldMagic — IP-XACT XML(component, design, busDef/absDef 등) 및 파생 작업 |
| `rvm_design/` | 업스트림 설계 — [riscv_verilator_model](https://github.com/aignacio/riscv_verilator_model) 기반 RTL/TB/SW |
| `rvm_sim/` | AWorldMagic에서 생성·실행하는 시뮬레이션 산출물 |
| `rvm_tool/` | 프로젝트용 도구·스크립트 |

업스트림 Verilator/FPGA 사용법은 `rvm_design/README.md`를 참고하세요.

## AWorldMagic에서 사용하기

자세한 단계는 공식 문서를 따릅니다.

1. 이 저장소를 clone합니다.
2. AWorldMagic에서 **Project › Open Project**로 프로젝트 폴더를 엽니다.
3. **Simulation › Make TestBench**로 테스트벤치를 만듭니다.
4. **Simulation › Regression Select TestCase**로 `hello_world` 등을 실행합니다.

→ [Verilator Ex1 가이드](https://asicland.github.io/aworldmagic/simulation/verilator-ex1.html)

## 라이선스

업스트림 및 이 저장소의 `LICENSE`를 확인하세요.
