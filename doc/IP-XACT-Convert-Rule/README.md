# RISC-V SoC IP-XACT 변환 규칙

이 프로젝트 이름은 rvm이다. 이 폴더는 `rvm_design`의 Verilator SoC를 AWorldMagic IP-XACT로 옮길 때 따르는 기준이다. XML은 아직 만들지 않는다. 이후 plan을 쓰고, 그 plan이 이 문서만 보고 `rvm_awm` 아래 XML을 한 번에 만들 수 있게 적는다.

상위 프로젝트는 [aignacio/riscv_verilator_model](https://github.com/aignacio/riscv_verilator_model)이다. 로컬 사본은 `rvm_design/`이다. 새로 만드는 IP-XACT의 vendor는 `aignacio`다. 클록, 리셋, 단방향 와이어는 `rvm_awm/library/asicland/`에 있는 버스를 쓴다. 구조의 본보기는 ROA의 `roa_awm`이다. ROA XML을 복사하지 않는다.

## 읽는 순서

| 문서 | 내용 |
|---|---|
| [01-scope.md](01-scope.md) | 무엇을 만들고, 무엇을 만들지 않는지. 원본 RTL 위치 |
| [02-vlnv-xml.md](02-vlnv-xml.md) | 폴더, VLNV, 파일 이름, XML 골격 |
| [03-soc-inventory.md](03-soc-inventory.md) | `riscv_soc` 인스턴스, 클록, 리셋, 주소, RTL에만 있는 glue |
| [09-hierarchy.md](09-hierarchy.md) | `rvm_design`을 system, chip, platform, subplat0, subplat1, flat으로 분류 |
| [04-bus-catalog.md](04-bus-catalog.md) | 이 SoC가 새로 만드는 busDef / absDef와 logical port |
| [08-asicland-if-bus.md](08-asicland-if-bus.md) | 이미 있는 `asicland:if_*` 공통 버스. interconnection은 이 VLNV를 쓴다 |
| [clock/clock-flow.md](clock/clock-flow.md) | `riscv_soc` 클럭의 RTL 흐름과 IP-XACT interconnection `core_clk` |
| [05-component-catalog.md](05-component-catalog.md) | leaf component, RTL 파일, 버스 인터페이스 |
| [06-design-connections.md](06-design-connections.md) | `riscv_soc` design의 인스턴스와 연결 |
| [07-one-shot-generation.md](07-one-shot-generation.md) | 한 번에 생성하는 순서와 끝난 뒤 검사 |

## 이후 plan이 할 일

1. 이 폴더의 문서를 기준으로 plan을 작성한다.
2. XML은 `rvm_awm/`에만 쓴다. `rvm_design/`은 읽기 전용이다.
3. 생성 순서는 [07-one-shot-generation.md](07-one-shot-generation.md)를 따른다.
4. 문서에 없는 레지스터 비트 필드, 주소, 포트 폭을 만들지 않는다. RTL에 없으면 plan에 질문으로 남긴다.

## 한 줄 범위

첫 생성의 최상위는 Verilator용 `riscv_soc`이다. FPGA `artix_wrapper`, VHDL UART, MMCM, C++ 테스트벤치, `sw/` 펌웨어는 그 생성에 넣지 않는다.
