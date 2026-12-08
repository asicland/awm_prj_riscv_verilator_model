---
name: projectlib validator fixes
overview: 이번 ProjectLib 오류는 핀이 없는 required logical, SystemVerilog로 풀리지 않는 메모리맵, 포트가 없는 absDef, 상속 방향이 어긋난 enable, 설명과 달리 illegal인 presence가 원인이다. 공유 absDef의 방향을 바꾸지 않고, 없는 핀은 그 핀만 illegal인 absDef로 옮긴다.
todos:
  - id: retarget-rst
    content: sram, dummy, rom, ahb_to_ri5cy, dm_top, rstgen의 rst를 asicland:if_reset:ahb_bus:hw로 바꾼다
    status: completed
  - id: absdef-no-hmastlock
    content: asicland:if_ahb:ahb3lite_rtl:no_hmastlock을 만들고 sram과 dummy의 ahb를 그 VLNV로 바꾼다
    status: completed
  - id: fix-memmap
    content: bridge, sram, dummy, rom, ahb_to_ri5cy의 mem range를 'h로 고치고 addressUnitBits 8을 넣는다
    status: completed
  - id: absdef-core-buses
    content: wire_1ch:clk와 ri5cy_mem_master:read를 만들고 riscv_core의 clk, instr만 바꾼다
    status: completed
  - id: fix-absdef-extend
    content: apb4_absdef:last에 PSLVERR_9를 적고, roa_cmu_top의 wdt2_wdogclk_en 방향을 부모와 맞춘다
    status: completed
  - id: fix-illegal-presence
    content: roa_io_top의 ext_rstn 셋 포트와 roa_rst_top hw/sw의 sys_reset presence를 required로 바꾼다
    status: completed
  - id: update-docs
    content: 위 VLNV를 가리키는 변환 규칙 문서만 갱신한다
    status: completed
isProject: false
---

# ProjectLib 검증 오류 수정

- **Created**: 2026-12-08 14:24
- **Last Modified**: 2026-12-08 14:24

## Summary

로그 41건은 13개 VLNV다. 핀이 없는 required를 portMap에 채우거나 `logicalTieOff`하지 않는다. `aignacio:ip:apb_uart_sv:1.0`과 같이, 그 컴포넌트가 매핑하는 logical만 required인 absDef를 쓴다. 이미 required로 매핑하려는 포트가 XML에서 illegal이면 presence만 required로 바꾼다. 방향은 부모와 같게 둔다.

## 리셋 required 미매핑

`asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_sw`는 slave required다. 아래 `rst`는 `ahb_bus_hresetn_hw`만 매핑한다.

- `aignacio:ip:ahb3lite_sram1rw:1.0`
- `aignacio:ip:ahb_dummy:1.0`
- `aignacio:ip:ahb_ri5cy_rom:1.0`
- `aignacio:ip:ahb_to_ri5cy:1.0`
- `aignacio:ip:dm_top:1.0`
- `aignacio:ip:rstgen:1.0`

`abstractionRef` version을 `hw`로 바꾼다. VLNV는 `asicland:if_reset:ahb_bus:hw`. `busType` `asicland:if_reset:reset:1.0`과 `ahb_bus_hresetn_hw` portMap은 유지한다. `ahb_bus_hresetn_sw`는 부모의 illegal이라 portMap에 넣지 않는다. description은 hw absDef를 쓰고 sw는 illegal이라는 문장으로 바꾼다.

`aignacio:ip:ahb3lite_apb_bridge:1.0`의 `rst`/`rst_apb`는 이미 `1'h1` tie-off가 있어 이 로그에 없다. 그대로 둔다.

## HMASTLOCK

`aignacio:ip:ahb3lite_sram1rw:1.0`과 `aignacio:ip:ahb_dummy:1.0`의 `ahb`는 `asicland:if_ahb:ahb3lite_rtl:all`이다. 그 absDef는 `HMASTLOCK`을 required로 두고, 두 모듈에는 핀이 없다.

`asicland:if_ahb:ahb3lite_rtl:no_hmastlock`을 만든다.

- 경로: [rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/no_hmastlock/ahb3lite_rtl.absDef.no_hmastlock.xml](rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/no_hmastlock/ahb3lite_rtl.absDef.no_hmastlock.xml)
- `extends` `asicland:if_ahb:ahb3lite_absdef:1.0`
- `all`과 같이 required: `HSEL`, `HADDR`, `HWDATA`, `HRDATA`, `HWRITE`, `HSIZE`, `HBURST`, `HPROT`, `HTRANS`, `HREADY`, `HREADYOUT`, `HRESP`. 폭과 방향은 `all`과 같다
- `HMASTLOCK` 요소는 넣지 않는다. `ahb3lite_absdef`의 illegal이 유지된다

두 컴포넌트의 `ahb` `abstractionRef` version을 `no_hmastlock`으로 바꾼다. `aignacio:ip:ahb_ri5cy_rom:1.0`과 `aignacio:ip:ahb_to_ri5cy:1.0`은 `HMASTLOCK`을 매핑하므로 `all`을 유지한다.

## 메모리맵

`AddressBlockValidator::hasValidRange`는 `SystemVerilogExpressionParser`가 양의 정수로 푼 값만 받는다. `0x100000`, `0x10000`은 실패한다. address block이 있는데 `addressUnitBits`가 비어 `MemoryMapValidator::hasValidAddressUnitBits`가 실패한다. 레지스터는 없다.

`mem` / address block `window`만 고친다. `baseAddress` `0`, `width` `32`는 유지한다. address block 다음에 `<ipxact:addressUnitBits>8</ipxact:addressUnitBits>`를 넣는다. `addressUnitBits` 8에서 기존 숫자는 바이트 창 크기다.

- `aignacio:ip:ahb3lite_apb_bridge:1.0`, `aignacio:ip:ahb3lite_sram1rw:1.0`: `0x100000` → `'h100000`
- `aignacio:ip:ahb_dummy:1.0`, `aignacio:ip:ahb_ri5cy_rom:1.0`, `aignacio:ip:ahb_to_ri5cy:1.0`: `0x10000` → `'h10000`

## riscv_core 클록과 명령 포트

`aignacio:ip:riscv_core:1.0`의 `clk`는 `asicland:if_clock:wire_1ch:1.0`이다. `clk`만 `clk_i`에 있고 `clk_en`은 required다. `clock_en_i`는 ad-hoc로 둔다. `wire_1ch:1.0`은 다른 컴포넌트가 `clk`와 `clk_en`을 같이 쓰므로 presence를 바꾸지 않는다.

`asicland:if_clock:wire_1ch:clk`를 만든다.

- 경로: [rvm_awm/library/asicland/if_clock/wire_1ch/clk/wire_1ch.absDef.clk.xml](rvm_awm/library/asicland/if_clock/wire_1ch/clk/wire_1ch.absDef.clk.xml)
- `extends` `asicland:if_clock:wire_1ch:1.0`, `busType` `asicland:if_clock:clock:1.0`
- `clk`는 required. master out / slave in
- `clk_en`은 illegal. 방향은 부모와 같이 master in / slave out

`clk`의 `abstractionRef` version을 `clk`로 바꾼다.

`instr`은 `aignacio:if_wire:ri5cy_mem_master:1.0` master다. `we`, `be`, `wdata`는 required이고 명령 포트에 핀이 없다. `data`는 여덟 logical을 모두 매핑하므로 `1.0`을 유지한다.

`aignacio:if_wire:ri5cy_mem_master:read`를 만든다.

- 경로: [rvm_awm/library/aignacio/if_wire/ri5cy_mem_master/read/ri5cy_mem_master.absDef.read.xml](rvm_awm/library/aignacio/if_wire/ri5cy_mem_master/read/ri5cy_mem_master.absDef.read.xml)
- `extends` `aignacio:if_wire:ri5cy_mem_master:1.0`
- `req`, `addr`, `gnt`, `rvalid`, `rdata`는 required. 폭과 방향은 `1.0`과 같다
- `we`, `be`, `wdata`는 illegal. 방향은 부모와 같다

`instr`만 이 VLNV로 바꾼다.

## apb4_absdef:last

[rvm_awm/library/asicland/if_apb/apb4_absdef/last/apb4_absdef.absDef.last.xml](rvm_awm/library/asicland/if_apb/apb4_absdef/last/apb4_absdef.absDef.last.xml)는 `asicland:if_apb:apb4_absdef:9`를 extend하고 포트가 없다. `AbstractionDefinitionValidator`는 포트가 하나도 없으면 실패한다. 로그의 `PSLVERR_9`는 직전 포트 이름이 남은 것이다.

`asicland:if_apb:apb4_absdef:9`의 `PSLVERR_9`를 그대로 한 번 적는다. presence illegal, 폭 1, master in / slave out. `asicland:if_apb:apb4_rtl:pslverr` 등이 이 포트를 required로 덮어쓸 때의 방향과 같다. 다른 logical은 추가하지 않는다.

## wdt2_wdogclk_en 방향

`asicland:if_clock:absdef_ip2:1.0`의 `wdt2_wdogclk_en`은 master out / slave in이다. 파일 설명이 이 포트만 enable 방향의 예외라고 적는다. `asicland:if_clock:roa:1.0`과 `asicland:if_clock:roa_rst_top:1.0`도 그 방향이다.

`asicland:if_clock:roa_cmu_top:1.0`만 master in / slave out이라 `extendWirePortIsValid`가 실패한다. 이 포트의 방향을 master out / slave in으로 맞추고 presence required와 폭 1은 유지한다. `absdef_ip2`의 방향은 바꾸지 않는다. 이 absDef를 쓰는 컴포넌트 portMap은 없다.

## illegal인데 매핑된 포트

설명은 required이고 XML presence는 양쪽 illegal이다. 방향은 부모와 같다. presence만 required로 바꾼다.

- `asicland:if_pad:roa_io_top:1.0`의 `ext_rstn_O`, `ext_rstn_DS`, `ext_rstn_PUE`. `asicland:ip_pad:roa_io_top_pad_splitter:1.0`의 slave `roa_io_top`이 이 셋을 매핑한다. `ext_rstn_O`는 slave out, `ext_rstn_DS`와 `ext_rstn_PUE`는 slave in이다
- `asicland:if_reset:roa_rst_top:hw`의 `sys_reset_hw`. master out / slave in. `asicland:ip_reset:roa_rst_top_combiner_hw:1.0`의 master가 `o_sys_reset_hw`에 매핑한다
- `asicland:if_reset:roa_rst_top:sw`의 `sys_reset_sw`. master in / slave out. `asicland:ip_reset:roa_rst_top_splitter_sw:1.0`의 master가 `i_sys_reset_sw`에 매핑한다

`asicland:if_reset:roa_rst_top:1.0`의 `sys_reset_hw`도 presence가 illegal이지만 이번 로그의 컴포넌트는 `hw`/`sw`를 쓴다. `1.0`은 고치지 않는다.

## 문서

이번 VLNV를 가리키는 문장만 고친다.

- [doc/IP-XACT-Convert-Rule/library/component/ahb3lite_sram1rw.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_sram1rw.md), [ahb_dummy.md](doc/IP-XACT-Convert-Rule/library/component/ahb_dummy.md): `rst`는 `asicland:if_reset:ahb_bus:hw`, `ahb`는 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`. `addressUnitBits` 8과 `'h` range 한 줄
- [ahb_ri5cy_rom.md](doc/IP-XACT-Convert-Rule/library/component/ahb_ri5cy_rom.md), [ahb_to_ri5cy.md](doc/IP-XACT-Convert-Rule/library/component/ahb_to_ri5cy.md), [dm_top.md](doc/IP-XACT-Convert-Rule/library/component/dm_top.md), [rstgen.md](doc/IP-XACT-Convert-Rule/library/component/rstgen.md): `rst`만 `ahb_bus:hw`. ROM과 `ahb_to_ri5cy`는 메모리맵 한 줄. `HMASTLOCK`은 `all` 유지
- [ahb3lite_apb_bridge.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_apb_bridge.md): 메모리맵 `'h100000`과 `addressUnitBits` 8. 리셋 tie-off 문장은 유지
- [riscv_core.md](doc/IP-XACT-Convert-Rule/library/component/riscv_core.md): `clk`는 `asicland:if_clock:wire_1ch:clk`, `instr`은 `aignacio:if_wire:ri5cy_mem_master:read`. `data`는 `1.0`
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md)와 [04-bus-catalog.md](doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md), [02-vlnv-xml.md](doc/IP-XACT-Convert-Rule/overview/02-vlnv-xml.md), [07-one-shot-generation.md](doc/IP-XACT-Convert-Rule/overview/07-one-shot-generation.md): `asicland:if_apb:apb4_absdef:last`가 `PSLVERR_9`를 illegal로 한 번 적는다고 고친다

## 범위 밖

RTL, design interconnection, AWorldMagic validator, `asicland:if_reset:ahb_bus:1.0` presence, `asicland:if_ahb:ahb3lite_rtl:all`, `asicland:if_clock:wire_1ch:1.0`, `aignacio:if_wire:ri5cy_mem_master:1.0`, bridge의 sw tie-off, `asicland:if_clock:absdef_ip2:1.0`의 `wdt2_wdogclk_en` 방향, `asicland:if_reset:roa_rst_top:1.0`은 바꾸지 않는다.
