# 한 번에 생성하는 순서

plan은 이 순서를 한 작업으로 적는다. 앞 단계 XML이 있어야 다음 `componentRef`와 `busType`이 성립한다. 단계를 나눠 커밋하지 않아도 된다. 파일 내용은 단계를 건너뛰지 않는다.

## 1. busDef

[04-bus-catalog.md](04-bus-catalog.md)의 busDef만 만든다. [08-asicland-if-bus.md](08-asicland-if-bus.md)의 공통 버스는 이미 있으므로 이 단계에서 만들지 않는다. absDef를 같은 단계에 섞어 쓰지 않는다. 이 규칙 문서가 refBusDef를 이미 지정했으므로, 생성 단계에서는 다시 묻지 않고 그 VLNV를 쓴다.

객체:

- `asicland:if_ahb:ahb3lite:1.0`
- `asicland:if_intr:intr:1.0`
- `asicland:if_event:event:1.0`
- `aignacio:if_apb:apb4:1.0`
- `asicland:if_apb:apb4_decode:1.0`
- `aignacio:if_wire:dmi:1.0`
- `aignacio:if_wire:ri5cy_mem:1.0`
- `aignacio:if_apu:apu_master:1.0`

## 2. absDef

각 absDef의 `busType`은 1번 VLNV다. `ipxact:name`에는 `.absDef`를 붙이지 않는다.

AHB는 `ahb3lite_absdef`를 먼저 만든다. 그 logical presence는 `illegal`이다. `ahb3lite_rtl` version은 그 absDef를 extend한다. `all`은 모든 logical이 `required`다. version이 logical 소문자인 absDef는 그 logical만 `required`이고 나머지는 상속된 `illegal`이다. APU도 같다. `apu_master_absdef`를 먼저 만들고, `apu_master_rtl` version이 그것을 extend한다. APB는 `asicland:if_apb:apb4_absdef:1.0`을 먼저 만든다. 그 logical presence는 `illegal`이다. 다음은 `asicland:if_apb:apb4_absdef:0`부터 `asicland:if_apb:apb4_absdef:9`다. `:0`은 `:1.0`을 extend하지 않고 자기 번호 logical만 적는다. `:1`부터는 직전 번호를 extend한다. presence는 `illegal`이다. `asicland:if_apb:apb4_absdef:last`는 `:9`를 extend하고 `PSLVERR_9`를 illegal로 한 번 적는다. `apb4_rtl` version은 `last`를 extend한다. `all`은 모든 logical이 `required`다. version이 logical 소문자인 absDef는 그 신호의 `_0`부터 `_9`만 `required`이고 나머지는 상속된 `illegal`이다. `core`는 `PPROT_n`과 `PSTRB_n`을 `required`로 바꾸지 않는다.

- `asicland:if_ahb:ahb3lite_absdef:1.0`
- `asicland:if_ahb:ahb3lite_rtl:all`
- `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`
- `asicland:if_ahb:ahb3lite_rtl:hsel`
- `asicland:if_ahb:ahb3lite_rtl:haddr`
- `asicland:if_ahb:ahb3lite_rtl:hwdata`
- `asicland:if_ahb:ahb3lite_rtl:hrdata`
- `asicland:if_ahb:ahb3lite_rtl:hwrite`
- `asicland:if_ahb:ahb3lite_rtl:hsize`
- `asicland:if_ahb:ahb3lite_rtl:hburst`
- `asicland:if_ahb:ahb3lite_rtl:hprot`
- `asicland:if_ahb:ahb3lite_rtl:htrans`
- `asicland:if_ahb:ahb3lite_rtl:hmastlock`
- `asicland:if_ahb:ahb3lite_rtl:hready`
- `asicland:if_ahb:ahb3lite_rtl:hreadyout`
- `asicland:if_ahb:ahb3lite_rtl:hresp`
- `asicland:if_intr:absdef_ip0:1.0`
- `asicland:if_intr:absdef_ip1:1.0`
- `asicland:if_intr:absdef_ip2:1.0`
- `asicland:if_intr:absdef_ip3:1.0`
- `asicland:if_intr:gpio:1.0`
- `asicland:if_intr:uart:1.0`
- `asicland:if_intr:timer_4irq:1.0`
- `asicland:if_event:absdef_ip0:1.0`
- `asicland:if_event:absdef_ip1:1.0`
- `asicland:if_event:absdef_ip2:1.0`
- `asicland:if_event:absdef_ip3:1.0`
- `asicland:if_apb:apb4_absdef:1.0`
- `asicland:if_apb:apb4_absdef:0`
- `asicland:if_apb:apb4_absdef:1`
- `asicland:if_apb:apb4_absdef:2`
- `asicland:if_apb:apb4_absdef:3`
- `asicland:if_apb:apb4_absdef:4`
- `asicland:if_apb:apb4_absdef:5`
- `asicland:if_apb:apb4_absdef:6`
- `asicland:if_apb:apb4_absdef:7`
- `asicland:if_apb:apb4_absdef:8`
- `asicland:if_apb:apb4_absdef:9`
- `asicland:if_apb:apb4_absdef:last`
- `asicland:if_apb:apb4_rtl:all`
- `asicland:if_apb:apb4_rtl:psel`
- `asicland:if_apb:apb4_rtl:penable`
- `asicland:if_apb:apb4_rtl:pprot`
- `asicland:if_apb:apb4_rtl:pwrite`
- `asicland:if_apb:apb4_rtl:pstrb`
- `asicland:if_apb:apb4_rtl:paddr`
- `asicland:if_apb:apb4_rtl:pwdata`
- `asicland:if_apb:apb4_rtl:prdata`
- `asicland:if_apb:apb4_rtl:pready`
- `asicland:if_apb:apb4_rtl:pslverr`
- `asicland:if_apb:apb4_rtl:core`
- `asicland:if_apb:apb4_decode_rtl:1.0`
- `aignacio:if_wire:dmi_link:1.0`
- `aignacio:if_wire:ri5cy_mem_master:1.0`
- `aignacio:if_wire:ri5cy_mem_master:read`
- `aignacio:if_wire:ri5cy_mem_slave:1.0`
- `aignacio:if_apu:apu_master_absdef:1.0`
- `aignacio:if_apu:apu_master_rtl:all`
- `aignacio:if_apu:apu_master_rtl:apu_master_req_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_ready_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_gnt_i`
- `aignacio:if_apu:apu_master_rtl:apu_master_operands_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_op_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_type_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_flags_o`
- `aignacio:if_apu:apu_master_rtl:apu_master_valid_i`
- `aignacio:if_apu:apu_master_rtl:apu_master_result_i`
- `aignacio:if_apu:apu_master_rtl:apu_master_flags_i`

logical 폭과 방향은 카탈로그와 같아야 한다.

## 3. leaf component

[05-component-catalog.md](05-component-catalog.md)의 `aignacio:ip:*:1.0`을 만든다. `riscv_soc`보다 먼저다.

각 파일에서 확인할 것:

- 물리 포트 이름과 폭이 해당 RTL 모듈과 같다.
- fileSet 경로가 `$(REPO_DESIGN)/`로 시작하고, 제외 목록 파일이 없다.
- UART fileSet은 `apb_uart.sv`이지 `apb_uart_sv.sv`가 아니다.
- SRAM component는 하나이고, 깊이 차이는 design 파라미터다.

레지스터를 추가하기 전에 출처 파일을 다시 읽는다. 카탈로그에 오프셋이 없으면 addressBlock만 둔다.

## 4. 계층 component, design, designConfig

한 디렉터리에 세 파일이다.

- `aignacio:platform:riscv_soc:1.0`
- `aignacio:platform:riscv_soc.design:1.0`
- `aignacio:platform:riscv_soc.designcfg:1.0`

`chip` design의 인스턴스 집합은 [06-design-connections.md](06-design-connections.md)와 같아야 한다. `artix_wrapper`, VHDL UART, `filter_oor`가 그 design에 있으면 실패다. `filter_oor`는 `aignacio:platform:ri5cy_ahb_wrapper.design:1.0`의 `ahb_instr_filter`, `ahb_data_filter`다.

## 5. 생성 뒤 검사

XML을 만든 뒤 다음을 센다. 설명을 고쳐서 숫자를 맞추지 않는다. XML을 고친다.

| 항목 | 기대 |
|---|---|
| 새로 만든 busDef 파일 | 8. 공통 `asicland:if_*`는 다시 세지 않는다 |
| 새로 만든 absDef 파일 | 43 |
| `library/.../ip/` component | 19. SRAM 모듈은 component 1개. `riscv_core`와 `filter_oor`를 포함한다 |
| design 인스턴스 | 18. CPU, JTAG, DM, rstgen, AHB 변환 2, interconnect, ROM, dump, SRAM 2, bridge, mux, GPIO, UART, timer, event, rst_ctrl |
| AHB master interconnection | 3 |
| AHB slave interconnection | 6 |
| APB decode interconnection | 브리지–mux 1, mux–슬레이브 5 |
| `periph_clk`에 연결된 인스턴스 | 0 |
| VHDL 파일, `fpga_wrapper` | 0 |
| `chip` design 안의 `filter_oor` 인스턴스 | 0 |
| `ips/utils/filter_oor.sv`를 fileSet으로 가진 component | `aignacio:ip:filter_oor:1.0` 하나 |
| Kactus2 좌표 요소 | 0 |

추가로 주소 여섯 개와 APB 다섯 개의 베이스, 끝, 마스크가 [03-soc-inventory.md](03-soc-inventory.md)와 같은지 본다.

## 생성기가 하지 말 것

- `rvm_design/`의 RTL, Makefile, README를 수정한다.
- ROA `roa_awm`의 XML을 복사하거나 vendor `arm.com`, `amba.com`을 만든다.
- version을 `roa`로 둔다.
- 새 component, design, busDef의 vendor를 `asicland`로 둔다. vendor는 `aignacio`다.
- `asicland:if_clock:clock:1.0`, `asicland:if_reset:reset:1.0`, `asicland:if_wire:wire_mosi:1.0`과 그 absDef를 다시 만든다. interconnection은 [08-asicland-if-bus.md](08-asicland-if-bus.md)의 파일을 쓴다.
- RI5CY 파이프라인을 component로 쪼갠다.
- IRQ 인코더, `dm_rvalid` 플롭, 리셋 AND를 새 RTL 모듈로 만든다.
- GPIO 32비트 포트를 12비트와 4비트로 줄인다.
- IRAM/DRAM 디코드 창 1MB를 `MEM_DEPTH` 8192에 맞춰 줄인다.
- 비트 필드, 리셋값을 RTL에 없는 레지스터에 채운다.
- FPGA 구성과 Verilator 구성을 한 design에 `ifdef`처럼 겹쳐 적는다. 첫 design은 Verilator 기본 파라미터만이다.
- 파라미터 폭이 0이라는 이유로 포트를 component와 Generate Verilog에서 뺀다. `ext_perf_counters_i`(`N_EXT_PERF_COUNTERS` 0)와 `apu_master_type_o`(`WAPUTYPE` 0)는 `aignacio:ip:riscv_core:1.0`과 `aignacio:platform:ri5cy_ahb_wrapper:1.0`에 남긴다. `riscv_soc.sv`가 래퍼의 그 핀을 연결한다.

## plan에 적을 출처

plan 본문은 이 폴더를 생성 입력으로 가리킨다.

- `doc/IP-XACT-Convert-Rule/README.md`
- `doc/IP-XACT-Convert-Rule/01-scope.md`
- `doc/IP-XACT-Convert-Rule/02-vlnv-xml.md`
- `doc/IP-XACT-Convert-Rule/03-soc-inventory.md`
- `doc/IP-XACT-Convert-Rule/09-hierarchy.md`
- `doc/IP-XACT-Convert-Rule/04-bus-catalog.md`
- `doc/IP-XACT-Convert-Rule/08-asicland-if-bus.md`
- `doc/IP-XACT-Convert-Rule/05-component-catalog.md`
- `doc/IP-XACT-Convert-Rule/06-design-connections.md`
- `doc/IP-XACT-Convert-Rule/07-one-shot-generation.md`

RTL이 이 문서와 다르면 RTL을 따른다. 그 차이는 plan에 한 줄로 적고, 문서를 무시하고 넘기지 않는다.
