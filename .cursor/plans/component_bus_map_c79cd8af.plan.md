---
name: component bus map
overview: ahb_dummy.md에 넣은 IP-XACT 버스 절과 같은 형식으로, 지정한 flat component 문서 15개에 포트별 busDef·absDef·logical을 추가한다. XML은 만들지 않는다.
todos:
  - id: ahb-components
    content: AHB 5개(ahb_ri5cy_rom, ahb3lite_sram1rw, ri5cy_to_ahb, ahb_to_ri5cy, ahb3lite_interconnect) 버스 절 추가
    status: completed
  - id: apb-components
    content: APB 7개(bridge, mux, gpio, uart, timer, event unit, rst_ctrl_unit) 버스 절 추가
    status: completed
  - id: dbg-rst-components
    content: dmi_jtag, dm_top, rstgen 버스 절 추가
    status: completed
isProject: false
---

# flat component IP-XACT 버스 절 추가

완료본 [ahb_dummy.md](doc/IP-XACT-Convert-Rule/library/component/ahb_dummy.md)의 `## IP-XACT 버스`만 따른다. physical port 표와 Verilog 목록은 그대로 두고, 그 사이에 버스 절을 넣는다. 고치는 파일은 아래 15개뿐이다. `04-bus-catalog.md`, `05-component-catalog.md`, XML은 이번 작업에서 바꾸지 않는다.

## 공통 표기

- 표 열은 `물리 포트 | 버스 | logical`이다. 버스 칸은 `busDef / absDef`다.
- 클록 핀 이름은 `HCLK`, `clk`, `clk_i`, `CLK`, `PCLK` 중 무엇이든 `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0`의 `ahb_bus_hclk`다. 인터페이스 role은 slave다.
- 리셋 핀 이름은 `HRESETn`, `rstn`, `rst_ni`, `RSTN`, `PRESETn`, `RESETn` 중 무엇이든 `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_hw`다. active-low는 description에 적는다. 같은 absDef의 `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다고 한 줄 적는다.
- ROA용 `asicland:if_clock:uart:1.0`, `gpio`, `timer`, `sram`, `apb_ss`와 같은 이름의 리셋 absDef는 쓰지 않는다. `ahb_dummy`가 `ahb_bus`를 고른 것과 같다.
- AHB 데이터 버스는 `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0`이다. logical 이름은 `HSEL` 등이고, 물리 이름이 `haddr_o`처럼 달라도 logical은 그 이름이다. `HMASTLOCK`이 absDef에 required로 있고 모듈에 핀이 없으면 portMap에서만 뺀다.
- APB는 `aignacio:if_apb:apb4:1.0` / `aignacio:if_apb:apb4_rtl:1.0`이다. 슬레이브에 없는 `PPROT`, `PSTRB`는 optional이라 portMap에서 뺀다. 슬레이브 `PADDR` 물리 폭 16과 logical 폭 32의 차이는 문장으로 남기고, 비트를 자르거나 붙이는 식은 쓰지 않는다.
- 디코드 버스는 `aignacio:if_apb:apb4_decode:1.0` / `aignacio:if_apb:apb4_decode_rtl:1.0`이다.
- 단방향 와이어는 [08-asicland-if-bus.md](doc/IP-XACT-Convert-Rule/08-asicland-if-bus.md)의 `asicland:if_wire:wire_mosi:1.0`과 `wire_mosi_bit1` 또는 `wire_mosi_bit32`다.
- 버스에 넣지 않는 핀은 표에 행을 만들지 않고, `ahb_dummy`의 `HMASTLOCK` 문장처럼 ad-hoc으로 적는다. 기준은 [05-component-catalog.md](doc/IP-XACT-Convert-Rule/05-component-catalog.md)다.

## AHB

- [ahb_ri5cy_rom.md](doc/IP-XACT-Convert-Rule/library/component/ahb_ri5cy_rom.md): `clk`, `rstn`은 클록·리셋. `hsel_i`부터 `hresp_o`는 AHB slave. `hmastlock_i`가 있으므로 `HMASTLOCK`도 portMap에 넣는다.
- [ahb3lite_sram1rw.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_sram1rw.md): `ahb_dummy`와 같은 AHB slave. `HMASTLOCK`은 portMap에서 뺀다. `instr_ram`과 `data_ram`은 이 표 하나다.
- [ri5cy_to_ahb.md](doc/IP-XACT-Convert-Rule/library/component/ri5cy_to_ahb.md): `clk`, `rstn`은 클록·리셋. `req_i`부터 `rdata_o`는 `aignacio:if_wire:ri5cy_mem:1.0` / `ri5cy_mem_master:1.0` slave. `hsel_o`부터 `hresp_i`는 AHB master. `hmastlock_o`를 포함한다.
- [ahb_to_ri5cy.md](doc/IP-XACT-Convert-Rule/library/component/ahb_to_ri5cy.md): AHB slave와 `ri5cy_mem_slave:1.0` master. `gnt`, `rvalid` logical은 이 absDef에 없으므로 적지 않는다.
- [ahb3lite_interconnect.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_interconnect.md): `HCLK`, `HRESETn`은 클록·리셋. `mst_*[0..2]`는 AHB slave 3개, `slv_*[0..5]`는 AHB master 6개다. 배열 칸마다 인터페이스 이름을 `mst0`처럼 적고, 대표 신호 묶음으로 행을 쓴다. `mst_priority`, `slv_addr_base`, `slv_addr_mask`는 ad-hoc이다.

## APB

- [ahb3lite_apb_bridge.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_apb_bridge.md): `HCLK`/`HRESETn`과 `PCLK`/`PRESETn`은 각각 클록·리셋 인터페이스다. 둘 다 `ahb_bus` absDef를 쓴다. AHB slave는 `HMASTLOCK` 포함. APB master는 `apb4_rtl`이고 `PPROT`, `PSTRB`도 핀이 있으므로 포함한다. `PSEL`, `PADDR`, `PRDATA`, `PREADY`, `PSLVERR`는 추가로 `apb4_decode_rtl` master다. 카탈로그와 같이 `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`는 디코드 버스에 넣지 않는다.
- [apb_mux.md](doc/IP-XACT-Convert-Rule/library/component/apb_mux.md): `PCLK`, `PRESETn`은 클록·리셋. `MST_*`는 decode slave 1개. `SLV_*[0..4]`는 decode master 5개. `slv_addr`, `slv_mask`는 ad-hoc이다.
- [apb_gpio.md](doc/IP-XACT-Convert-Rule/library/component/apb_gpio.md), [apb_uart_sv.md](doc/IP-XACT-Convert-Rule/library/component/apb_uart_sv.md), [apb_timer.md](doc/IP-XACT-Convert-Rule/library/component/apb_timer.md), [apb_event_unit.md](doc/IP-XACT-Convert-Rule/library/component/apb_event_unit.md), [rst_ctrl_unit.md](doc/IP-XACT-Convert-Rule/library/component/rst_ctrl_unit.md): 클록·리셋과 APB slave. 와이어는 카탈로그대로다. GPIO `interrupt`와 UART `event_o`는 `wire_mosi_bit1`의 `bit0` master. UART `rx_i`는 slave, `tx_o`는 master. timer `irq_o[3:0]`는 `wire_mosi_bit32`의 `bit0`–`bit3` master. event unit `irq_i`는 slave, `irq_o`는 master이고 둘 다 `bit0`–`bit31`이다. GPIO의 `gpio_*`와 `dft_cg_enable_i`, event unit의 `clk_i`·`event_i`·fetch·clock gate, `rst_addr_o`는 ad-hoc이다.

## 디버그·리셋

- [dmi_jtag.md](doc/IP-XACT-Convert-Rule/library/component/dmi_jtag.md): `clk_i`, `rst_ni`는 클록·리셋. `tck_i`, `tms_i`, `td_i`, `trst_ni`는 `wire_mosi_bit32`의 `bit0`–`bit3` slave. `td_o`는 `wire_mosi_bit1` master. DMI는 `aignacio:if_wire:dmi:1.0` / `dmi_link:1.0` master다. `testmode_i`, `dmi_rst_no`, `tdo_oe_o`는 ad-hoc이다.
- [dm_top.md](doc/IP-XACT-Convert-Rule/library/component/dm_top.md): `clk_i`, `rst_ni`는 클록·리셋. DMI는 slave. `master_*`는 `ri5cy_mem_master` master. `slave_*`는 `ri5cy_mem_slave` slave이고 `gnt`·`rvalid`는 없다. `testmode_i`, `ndmreset_o`, `dmactive_o`, `debug_req_o`, `unavailable_i`, `hartinfo_i`, `dmi_rst_ni`는 ad-hoc이다.
- [rstgen.md](doc/IP-XACT-Convert-Rule/library/component/rstgen.md): `clk_i`, `rst_ni`만 버스다. `test_mode_i`, `rst_no`, `init_no`는 ad-hoc이다.
