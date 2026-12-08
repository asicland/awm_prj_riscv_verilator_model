# 2026-12-08 작업 기록

## 14:38 — artix_wrapper clk_en / viewRef 검증 오류 수정

- 커밋: `3e181b23fb6f` — 2026-12-08 14:38 — Clear artix_wrapper clk_en and empty viewRef errors
- `aignacio:system:artix_wrapper:1.0`의 `clk_sys`를 `asicland:if_clock:wire_1ch:clk`로 바꿔 `clk_en`을 illegal로 두었다. `clk`만 `clk_sys`에 매핑한다.
- `aignacio:system:artix_wrapper.designcfg:1.0`의 `riscv` view를 `viewRef="hierarchy"`로 바꾸고, `USE_SAME_CLOCK_CORE_PERIPH=0`을 그 view 안에 두었다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:33 — ProjectLib IP-XACT 검증 오류 수정

- 커밋: `f255fd1a1303` — 2026-12-08 14:33 — Clear ProjectLib IP-XACT validation errors
- 하드웨어 리셋만 있는 슬레이브의 `rst`를 `asicland:if_reset:ahb_bus:hw`로 바꿨다. SRAM과 dummy의 `ahb`는 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`이다. `aignacio:ip:riscv_core:1.0`의 `clk`는 `asicland:if_clock:wire_1ch:clk`, `instr`은 `aignacio:if_wire:ri5cy_mem_master:read`다.
- 메모리맵 range를 `'h`로 바꾸고 `addressUnitBits` 8을 넣었다. `asicland:if_apb:apb4_absdef:last`에 `PSLVERR_9`를 적고, `wdt2_wdogclk_en` 방향을 부모와 맞췄다. 매핑된 `ext_rstn`과 `sys_reset` presence는 required다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:21 — ahb3lite_interconnect portMap range·리셋 수정

- 커밋: `29196de7cf09` — 2026-12-08 14:21 — Match interconnect reset absDef and AHB port ranges
- `aignacio:ip:ahb3lite_interconnect:1.0`의 `rst`를 `asicland:if_reset:ahb_bus:hw`로 바꿨다. `ahb_bus_hresetn_hw`는 `HRESETn`에 그대로 두고, `ahb_bus_hresetn_sw`는 portMap에 넣지 않았다.
- `mst0`–`mst2`, `slv0`–`slv5`의 `HADDR`, `HWDATA`, `HRDATA`, `HSIZE`, `HBURST`, `HPROT`, `HTRANS` logical range를 physical range와 같게 넣었다. 1비트 `0:0` portMap은 그대로 두었다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:19 — apb_event_unit 버스 매핑·메모리맵 검증 오류 수정

- 커밋: `c872358feb58` — 2026-12-08 14:19 — Map event-unit slave ports onto narrow required absDefs
- `aignacio:ip:apb_event_unit:1.0`의 `rst`에서 `ahb_bus_hresetn_sw`를 `1'h1`로 tie-off했다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r_3`으로 바꿔 인덱스 3만 required로 맞췄다. `apb`는 `paddr`, `penable`, `pwrite`, `pwdata`로 나눴고 `memoryMapRef`는 `paddr`에 두었다.
- memory map `mem`의 `window` range를 `'h10000`으로 바꾸고 `addressUnitBits` 8을 넣었다. 레지스터는 추가하지 않았다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:15 — apb_mux 버스 매핑 검증 오류 수정

- 커밋: `2c44e623ff81` — 2026-12-08 14:15 — Map apb_mux ports onto narrow required absDefs
- `aignacio:ip:apb_mux:1.0`의 `rst`를 `asicland:if_reset:ahb_bus:hw`로, `slv`를 `asicland:if_apb:apb4_rtl:dec_r_0_4`로 바꿨다. 인덱스 0–4의 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`만 required다.
- 배열 portMap에 비트 range를 넣었다. 1비트 신호는 `0:0`, `PRDATA`는 `31:0`이다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:13 — apb_gpio 버스 매핑·메모리맵 검증 오류 수정

- 커밋: `3f92a13c5437` — 2026-12-08 14:13 — Map GPIO slave ports onto narrow required absDefs
- `aignacio:ip:apb_gpio:1.0`의 `rst`를 `asicland:if_reset:ahb_bus:hw`로, `decode`를 `asicland:if_apb:apb4_rtl:dec_r_0`로, `irq`를 `asicland:if_intr:gpio:gpio0`으로 바꿨다. `apb`는 `paddr`, `penable`, `pwrite`, `pwdata`로 나눴고 `memoryMapRef`는 `paddr`에 두었다.
- memory map `mem`의 range를 `'h10000`으로, `addressUnitBits`를 8로, 레지스터 `size`를 32로, 필드를 `DATA` 32비트로 맞췄다. 오프셋은 `'h00`부터 `'h44`다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:09 — apb_timer 버스 매핑·메모리맵 검증 오류 수정

- 커밋: `3a0a7a9c966a` — 2026-12-08 14:09 — Map timer slave ports onto narrow required absDefs
- `aignacio:ip:apb_timer:1.0`의 `decode`를 `asicland:if_apb:apb4_rtl:dec_r_2`로, `irq`를 `asicland:if_intr:timer_4irq:timer0`으로 바꿨다. `apb`는 `paddr`, `penable`, `pwrite`, `pwdata`로 나눴고 `memoryMapRef`는 `paddr`에 두었다.
- memory map `mem`의 range를 `'h10000`으로, `addressUnitBits`를 8로 맞췄다. `TIMER`와 `CMP`는 `VALUE` 32비트, `TIMER_CTRL`은 `ENABLE`과 `PRESCALER`다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 14:02 — apb_uart_sv 버스 매핑·메모리맵 검증 오류 수정

- 커밋: `0d7cf64e13de` — 2026-12-08 14:02 — Map UART slave ports onto narrow required absDefs
- `aignacio:ip:apb_uart_sv:1.0`의 `decode`를 `asicland:if_apb:apb4_rtl:dec_r_1`로, `rst`를 `asicland:if_reset:ahb_bus:hw`로, `irq`를 `asicland:if_intr:uart:uart0`으로 바꿨다. `apb`는 `paddr`, `penable`, `pwrite`, `pwdata`로 나눴고 `memoryMapRef`는 `paddr`에 두었다.
- memory map `mem`의 range를 `'h10000`으로, `addressUnitBits`를 8로, 레지스터 `size`를 8로, 필드를 `DATA` 8비트로 맞췄다. 오프셋은 `PADDR[2:0]` 인덱스 `0`–`7`이다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 13:54 — rst_ctrl decode·memory map 검증 오류 수정

- 커밋: `84d837bc230b` — 2026-12-08 13:54 — Map rst_ctrl decode to index-4 APB absDef
- `aignacio:ip:rst_ctrl_unit:1.0`의 `decode`를 `asicland:if_apb:apb4_rtl:dec_r_4`로 바꿔 인덱스 4만 required로 맞췄다. `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4` portMap은 그대로다.
- memory map `mem`의 `window` range를 `'h10000`으로 바꾸고 `addressUnitBits` 8을 넣었다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 13:47 — SoC 주소 마스크 tied value를 ProjectDesign이 받게 수정

- 커밋: `beb802bb897a` — 2026-12-08 13:47 — Rewrite SoC address-mask ties so ProjectDesign accepts them
- `aignacio:chip:riscv_soc.design:1.0`의 마스크 11개를 signed 32-bit `toInt()`가 받는 식으로 바꿨다. 64KB 창 8곳은 `32'h0-32'h10000`, 1MB 창 3곳은 `32'h0-32'h100000`이다.
- 32비트 감산 결과는 기존 `32'hFFFF0000` / `32'hFFF00000`과 같다. 베이스 주소와 `mst_priority`는 그대로다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.

## 13:42 — IP-XACT portMap range·designcfg viewRef ProjectDesign 오류 수정

- 커밋: `b7f2ee265e1c` — 2026-12-08 13:42 — Fix IP-XACT portMap ranges and designcfg viewRefs for ProjectDesign
- `aignacio:ip:ahb3lite_interconnect:1.0` AHB 배열 portMap에 wire vector `range`를 넣어 GlobalLib physical left/right 오류를 없앴다.
- `aignacio:platform:ri5cy_ahb_wrapper:1.0` / `aignacio:ip:riscv_core:1.0`의 `ext_perf_counters_i`·`apu_master_type_o` vector를 `0:0`으로 바꿔 음수 left 검증 오류를 없앴다.
- `ri5cy_ahb_wrapper`·`riscv_soc` designcfg의 빈 `viewRef`를 `rtl`/`hierarchy`로 채웠다.
- 이번 커밋에 넣지 않은 다른 수정은 적지 않았다.
