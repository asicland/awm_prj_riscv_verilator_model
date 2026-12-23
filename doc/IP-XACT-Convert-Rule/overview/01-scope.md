# 범위와 원본

## 산출물 위치

| 경로 | 역할 |
|---|---|
| `rvm_design/` | upstream RTL, Makefile, 펌웨어. IP-XACT 변환에서 수정하지 않는다 |
| `rvm_awm/library/aignacio/` | 이 프로젝트가 새로 만드는 leaf component, busDef, absDef. vendor는 `aignacio` |
| `rvm_awm/library/asicland/` | 이미 있는 공통 버스. interconnection은 이 `asicland:if_*`를 쓴다 |
| `rvm_awm/designs/aignacio/` | 계층 design (`riscv_soc`). vendor는 `aignacio` |
| `doc/IP-XACT-Convert-Rule/` | 이 규칙. XML이 아니다 |

이 프로젝트 이름은 rvm이다. IP-XACT는 `rvm_awm`, upstream RTL은 `rvm_design`이다. 새로 만드는 객체의 vendor는 `aignacio`, version은 `1.0`이다. 클록, 리셋, 단방향 와이어는 `rvm_awm/library/asicland/`에 있는 버스를 쓴다. 그 VLNV의 vendor는 `asicland`로 유지한다. ROA는 `roa_awm/library`와 `roa_awm/designs`로 IP-XACT를 나눈다. rvm도 library와 designs 두 갈래다. ROA component version 문자열 `roa`는 쓰지 않는다.

`rvm_awm/library/asicland/`의 `asicland:if_*`는 공통 busDef와 absDef다. 클록, 리셋, 단방향 와이어의 interconnection은 이 버스를 쓴다. 같은 역할의 버스를 다시 만들지 않는다. VLNV와 대응은 [08-asicland-if-bus.md](08-asicland-if-bus.md)다.

## 첫 생성에 포함

`rvm_design/tb/wrappers/riscv_soc.sv`에 인스턴스된 블록과, 그 블록이 실제로 연결하는 버스다.

- RI5CY를 감싼 `ri5cy_ahb_wrapper` 한 개. 그 안은 `riscv_core`, `ri5cy_to_ahb` 두 개, `filter_oor` 두 개다. 파이프라인 스테이지는 별도 component로 쪼개지 않는다.
- JTAG debug (`dmi_jtag`, `dm_top`)와 AHB 변환기 (`ri5cy_to_ahb`, `ahb_to_ri5cy`). `tb/inc/config_soc.v`가 `USE_RI5CY`와 `USE_RI5CY_JTAG`를 정의한다.
- AHB interconnect, ROM, IRAM, DRAM, Verilator dump slave, AHB–APB bridge, APB mux.
- APB slave 다섯 개: GPIO, SystemVerilog UART, timer, event unit, reset control.
- 클록, 리셋, UART, JTAG, IRQ, AHB, APB의 interconnection은 이미 있는 `asicland:if_*` 버스를 쓴다. AHB3-Lite는 `asicland:if_ahb:ahb:1.0`이고 [library/ipxact-bus/asicland/ahb3lite.md](../library/ipxact-bus/asicland/ahb3lite.md)다. APB3는 `asicland:if_apb:apb:1.0`이고 [library/ipxact-bus/asicland/apb3.md](../library/ipxact-bus/asicland/apb3.md)다. DMI, RI5CY 메모리 포트는 [04-bus-catalog.md](04-bus-catalog.md)대로 만든다.

주소의 기준 파일은 `rvm_design/tb/inc/config_soc.v`이다. README 메모리 맵과 같다. 두 문서가 다르면 `config_soc.v`를 따른다.

## 첫 생성에서 제외

| 대상 | 이유 |
|---|---|
| `tb/wrappers/fpga_wrapper/fpga_wrapper.sv` (`artix_wrapper`) | FPGA 전용. MMCM으로 `core_clk`와 `periph_clk`를 나누고 `USE_SAME_CLOCK_CORE_PERIPH`를 0으로 넘긴다. 다음 단계 |
| `ips/apb_uart/` VHDL `apb_uart` | FPGA 전용. Verilator는 `ifdef VERILATOR` 안에서 `apb_uart_sv`를 쓴다 |
| `ips/utils/filter_oor.sv`를 `riscv_soc` 직접 인스턴스로 두기 | `chip`에는 인스턴스가 없다. `aignacio:ip:filter_oor:1.0`은 platform design의 `ahb_instr_filter`, `ahb_data_filter`다 |
| `ips/riscv/rtl/` 파이프라인 모듈을 component로 쪼개기 | `aignacio:ip:riscv_core:1.0`의 fileSet으로만 포함한다 |
| `tb/cpp/`, `sw/`, `fpga/` | 시뮬레이션 하네스, 펌웨어, Vivado 스크립트 |
| ROA의 CMU, pad, SFR, `amba.com` 라이브러리 | 이 SoC에 대응 블록이 없다. XML을 가져오지 않는다 |
| Kactus2 좌표, `kactus2:portPosition` | 연결 정보가 아니다 |

## RTL을 읽는 위치

경로는 모두 `rvm_design/` 기준이다.

| 역할 | 파일 |
|---|---|
| SoC 최상위 | `tb/wrappers/riscv_soc.sv` |
| CPU AHB 경계 | `tb/wrappers/ri5cy_ahb_wrapper.sv` |
| 주소, 마스터/슬레이브 개수 | `tb/inc/config_soc.v` |
| Verilator가 컴파일하는 파일 목록 | `Makefile`의 `SOC_IPS`, `SRC_RI5CY`, `SRC_RI5CY_DBG`, `COMMON_CELLS`, `SRC_FPNEW` |
| AHB 인터페이스 | `ips/utils/ahb3lite_if.sv` |
| APB 인터페이스 | `ips/utils/apb4_if.sv` |
| 아키텍처 설명, 메모리 맵 | `rvm_design/README.md`와 upstream README |

fileSet 경로는 `$(REPO_DESIGN)/`로 시작한다. 이 변수는 `rvm_design/` 루트다. 예: `$(REPO_DESIGN)/ips/utils/ahb_dummy.sv`.

## 파라미터 기본값

`riscv_soc` 파라미터와 Makefile 기본값을 그대로 적는다.

| 이름 | 값 | 출처 |
|---|---|---|
| `USE_SAME_CLOCK_CORE_PERIPH` | 1 | `riscv_soc` 파라미터. 1이면 APB 클록도 `core_clk` |
| `DEFAULT_BOOT_ADDR` | `32'h1A00_0000` | `riscv_soc` 파라미터 |
| `AHB_MASTERS_NUM` | 3 | `config_soc.v` |
| `AHB_SLAVES_NUM` | 6 | `config_soc.v` |
| `AHB_HADDR_SIZE`, `AHB_HDATA_SIZE` | 32, 32 | `config_soc.v` |
| `APB_SLAVES_NUM` | 5 | `config_soc.v` |
| `APB_PADDR_SIZE`, `APB_PDATA_SIZE` | 32, 32 | `config_soc.v` |
| `APB_ADDR_WIDTH` | 16 | `config_soc.v`. slave에 들어가는 하위 주소 폭 |
| `IRAM_KB_SIZE`, `DRAM_KB_SIZE` | 32, 32 | `Makefile` 기본값. 주소 창은 1MB로 더 넓다 |
| `JTAG_BOOT` | 0 | `Makefile` 기본값 |

주소 디코드 창(1MB IRAM/DRAM)과 물리 메모리 깊이(기본 32KB)를 한 숫자로 합치지 않는다.
