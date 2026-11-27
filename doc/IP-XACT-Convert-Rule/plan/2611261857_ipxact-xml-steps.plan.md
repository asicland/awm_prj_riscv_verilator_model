---
name: IP-XACT XML steps
overview: library/ipxact-bus의 새 버스, library/component의 leaf, platform, chip, system design을 그 순서대로 rvm_awm XML로 만든다. 연결은 각 design 문서와 overview/06-design-connections.md를 따른다.
todos:
  - id: step1-bus
    content: ipxact-bus 문서의 busDef를 만든 뒤 absDef를 extend 순서로 만든다. 이미 있는 asicland 공통 버스는 다시 만들지 않는다.
    status: completed
  - id: step2-component
    content: library/component 16개 md로 aignacio:ip leaf component XML을 만든다.
    status: completed
  - id: step3-platform
    content: aignacio:platform:ri5cy_ahb_wrapper:1.0 component와 경계 버스 portMap을 만든다.
    status: completed
  - id: step4-chip
    content: aignacio:chip:riscv_soc:1.0 component, design, designConfig와 인스턴스 interconnection을 만든다.
    status: completed
  - id: step5-system
    content: aignacio:system:artix_wrapper:1.0 component, design, designConfig와 riscv_soc 경계 interconnection을 만든다.
    status: completed
isProject: false
---

# RVM IP-XACT XML 생성

- **Created**: 2026-11-26 18:57
- **Last Modified**: 2026-11-27 09:52

## Summary

XML은 `rvm_awm/`에만 쓴다. `rvm_design/`은 읽기 전용이다. 스키마는 IEEE 1685-2014다. 새 component와 design의 vendor는 `aignacio`다. 이미 있는 `asicland:if_clock`, `asicland:if_reset`, `asicland:if_wire`는 다시 만들지 않고 interconnection에서 참조한다.

앞 단계 XML이 있어야 다음 `busType`과 `componentRef`가 성립한다. 단계를 건너뛰지 않는다.

출처 경로는 지금 폴더다. `overview/`로 옮겨진 번호 문서를 쓴다.

- [overview/01-scope.md](../overview/01-scope.md)
- [overview/02-vlnv-xml.md](../overview/02-vlnv-xml.md)
- [overview/03-soc-inventory.md](../overview/03-soc-inventory.md)
- [overview/04-bus-catalog.md](../overview/04-bus-catalog.md)
- [overview/05-component-catalog.md](../overview/05-component-catalog.md)
- [overview/06-design-connections.md](../overview/06-design-connections.md)
- [overview/07-one-shot-generation.md](../overview/07-one-shot-generation.md)
- [overview/08-asicland-if-bus.md](../overview/08-asicland-if-bus.md)
- [overview/09-hierarchy.md](../overview/09-hierarchy.md)

## Step 1. 신규 버스

입력은 [library/ipxact-bus](../library/ipxact-bus)다. 신호와 presence는 그 파일과 [overview/04-bus-catalog.md](../overview/04-bus-catalog.md)다.

busDef를 먼저 만든다. absDef는 그다음이다. `extends`가 있으면 부모가 먼저다.

busDef:

- `asicland:if_ahb:ahb3lite:1.0` — [ahb3lite.md](../library/ipxact-bus/ahb3lite.md)
- `asicland:if_intr:intr:1.0` — [intr.md](../library/ipxact-bus/intr.md)
- `asicland:if_event:event:1.0` — [event.md](../library/ipxact-bus/event.md)
- `aignacio:if_apb:apb4:1.0` — [apb4.md](../library/ipxact-bus/apb4.md)
- `asicland:if_apb:apb4_decode:1.0` — [apb4.md](../library/ipxact-bus/apb4.md), [overview/04-bus-catalog.md](../overview/04-bus-catalog.md)
- `aignacio:if_wire:dmi:1.0`
- `aignacio:if_wire:ri5cy_mem:1.0`

absDef 순서는 [overview/07-one-shot-generation.md](../overview/07-one-shot-generation.md)의 2절이다. AHB는 `asicland:if_ahb:ahb3lite_absdef:1.0`이 먼저다. logical presence는 `illegal`이다. `asicland:if_ahb:ahb3lite_rtl:all`과 version이 logical 소문자인 `ahb3lite_rtl`은 그 absDef를 extend한다. `all`은 모든 logical이 `required`다. 소문자 version은 그 logical만 `required`다. IRQ는 `absdef_ip0`, `absdef_ip1`, `absdef_ip2`, `absdef_ip3` 다음에 `gpio`, `uart`, `timer_4irq`다. `absdef_ip*`의 logical presence는 `illegal`이다. `gpio`, `uart`, `timer_4irq`는 `absdef_ip3`를 extend하고 자기 그룹만 `required`다. event도 `absdef_ip0`부터 `absdef_ip3` 순이다.

폴더는 `rvm_awm/library/{vendor}/{library}/{name}/{version}/`다. busDef 파일 이름은 `{name}.{version}.xml`, absDef는 `{name}.absDef.{version}.xml`이다. `ipxact:name`에 `.absDef`를 붙이지 않는다.

## Step 2. leaf component

입력은 [library/component](../library/component)의 md 16개와 [overview/05-component-catalog.md](../overview/05-component-catalog.md)다. VLNV는 `aignacio:ip:{모듈}:1.0`이다.

- `ahb_dummy`, `ahb_ri5cy_rom`, `ahb3lite_sram1rw`, `ri5cy_to_ahb`, `ahb_to_ri5cy`, `ahb3lite_interconnect`
- `ahb3lite_apb_bridge`, `apb_mux`, `apb_gpio`, `apb_uart_sv`, `apb_timer`, `apb_event_unit`, `rst_ctrl_unit`
- `dmi_jtag`, `dm_top`, `rstgen`

`ahb3lite_sram1rw`는 component 하나다. `instr_ram`과 `data_ram`은 나중 design의 인스턴스 둘이다. fileSet은 각 md의 Verilog 표다. 경로는 `$(REPO_DESIGN)/`다. UART fileSet은 `apb_uart.sv`다.

버스 인터페이스와 portMap은 각 component md의 `IP-XACT 버스` 절이다. IRQ는 `asicland:if_intr:gpio:1.0`, `asicland:if_intr:uart:1.0`, `asicland:if_intr:timer_4irq:1.0`이다. event unit의 `irq_i`, `irq_o`는 `asicland:if_event`다. 핀이 없는 `required` logical은 portMap에 넣지 않는다.

## Step 3. platform

입력은 [design/platform/ri5cy_ahb_wrapper.md](../design/platform/ri5cy_ahb_wrapper.md)다.

한 폴더에 세 파일이다.

- component `aignacio:platform:ri5cy_ahb_wrapper:1.0`
- design `aignacio:platform:ri5cy_ahb_wrapper.design:1.0`
- designConfig `aignacio:platform:ri5cy_ahb_wrapper.designcfg:1.0`

view 이름은 `hierarchy`다. leaf fileSet은 없다. `ri5cy_ahb_wrapper.sv`는 fileSet에 넣지 않는다.

인스턴스 다섯 개다. `riscv_core_i`는 `aignacio:ip:riscv_core:1.0`이다. `instr_ahb`와 `data_ahb`는 `aignacio:ip:ri5cy_to_ahb:1.0`이다. `ahb_instr_filter`와 `ahb_data_filter`는 `aignacio:ip:filter_oor:1.0`이다. `SRC_RI5CY`, `COMMON_CELLS`, `SRC_FPNEW`에서 `ips/riscv/tb/**`와 `register_file_test_wrap.sv`를 뺀 파일은 `riscv_core` fileSet이다. 파이프라인 스테이지는 component로 쪼개지 않는다.

### 3.1 interconnection

인스턴스 사이 연결과 경계 portMap은 [design/platform/ri5cy_ahb_wrapper.md](../design/platform/ri5cy_ahb_wrapper.md)다. `HADDR`와 hier `HSEL`은 `ahb_instr_bus`와 `ahb_data_bus`다. 변환기 `hsel`은 `instr_hsel`과 `data_hsel`로 필터 `hsel_i`에 잇는다. 명령 메모리의 `we`, `be`, `wdata`는 `instr_ahb`의 상수다.

경계 버스는 다음이다.

| 인터페이스 | role | 버스 |
|---|---|---|
| `clk` | slave | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` |
| `rst` | slave | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` |
| `ahb_instr` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` |
| `ahb_data` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` |
| `apu` | master | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` |

`clk_en`은 portMap에서 뺀다. `HMASTLOCK`은 핀이 있으므로 넣는다. ad-hoc 목록은 그 md 마지막 문장이다. `chip`이 `riscv_cpu`에 이 인터페이스를 잇는 일은 Step 4다.

## Step 4. chip

입력은 [design/chip/riscv_soc.md](../design/chip/riscv_soc.md)와 [overview/06-design-connections.md](../overview/06-design-connections.md)다.

한 폴더에 세 파일이다.

- component `aignacio:chip:riscv_soc:1.0`
- design `aignacio:chip:riscv_soc.design:1.0`
- designConfig `aignacio:chip:riscv_soc.designcfg:1.0`

view 이름은 `hierarchy`다. leaf fileSet은 없다. 인스턴스 view는 `rtl`이고, `riscv_cpu`만 platform이다.

인스턴스는 그 md의 표 18개다. `instr_ram`과 `data_ram`은 같은 `aignacio:ip:ahb3lite_sram1rw:1.0`이다.

### 4.1 interconnection

hier 버스는 `riscv_soc.md`의 경계 표다. `core_clk`와 `periph_clk`는 인터페이스가 둘이다. `serial_rx`와 `serial_tx`를 한 인터페이스에 넣지 않는다. `jtag_in`과 `jtag_tdo`도 나눈다.

인스턴스 사이 interconnection과 ad-hoc는 [overview/06-design-connections.md](../overview/06-design-connections.md)다. `riscv_cpu.ahb_instr`은 interconnect `mst0`, `ahb_data`는 `mst1`이다. `riscv_cpu.apu`는 `chip` 경계로 나가지 않는다. 입력 logical은 상수 0이고 출력 logical은 열린다. `irq_id` 루프, `dm_gnt`/`dm_rvalid`, 리셋 AND, `gpio_in` 패딩은 component로 만들지 않고 ad-hoc로 남긴다.

## Step 5. system

입력은 [design/system/artix_wrapper.md](../design/system/artix_wrapper.md)다. [overview/01-scope.md](../overview/01-scope.md)는 첫 생성에서 이 래퍼를 빼지만, 이 plan은 Step 5로 넣는다.

- component `aignacio:system:artix_wrapper:1.0`
- design `aignacio:system:artix_wrapper.design:1.0`
- designConfig `aignacio:system:artix_wrapper.designcfg:1.0`

`system`은 다른 design 안에 넣지 않는다.

### 5.1 interconnection

인스턴스 `riscv`는 `aignacio:chip:riscv_soc:1.0`이다. 파라미터 `USE_SAME_CLOCK_CORE_PERIPH`는 0이다. 경계 인터페이스는 `artix_wrapper.md`의 표다. `clk_sys`, `reset_n`, `jtag_in`, `jtag_tdo`, `serial_rx`, `serial_tx`, mirror 둘을 `riscv`의 같은 역할 인터페이스에 잇는다.

`clk_mmcm`의 모듈 `mmcm`은 flat component가 아니다. component interconnection으로 두지 않는다. `jtag_trstn` 핀은 없고 `reset_n`에 묶는다. `gpio_out`, `gpio_in`, `clk_locked`는 ad-hoc다. VHDL `apb_uart_vhd`는 만들지 않는다.

## 하지 않는 일

- `rvm_design/` 수정
- 이미 있는 클록, 리셋, `wire_mosi` XML을 다시 만들기
- RI5CY 파이프라인 스테이지와 IRQ 인코더를 새 component로 쪼개기
- vendor `amba.com`, `arm.com`, version `roa`
- Kactus2 좌표
- 문서에 없는 레지스터 비트 필드
