---
name: rst-ctrl decode memmap
overview: aignacio:ip:rst_ctrl_unit:1.0의 decode는 인덱스 4만 쓰는 슬레이브인데 absDef asicland:if_apb:apb4_rtl:dec_r가 0–9를 모두 required로 두고 있어 미매핑 오류가 납니다. memory map mem은 SystemVerilog로 풀리지 않는 range와 비어 있는 addressUnitBits 때문에 실패합니다.
todos:
  - id: absdef-dec-r-4
    content: asicland:if_apb:apb4_rtl:dec_r_4 생성 (dec_r_0와 같은 형, 인덱스 4만 required)
    status: completed
  - id: retarget-decode
    content: aignacio:ip:rst_ctrl_unit:1.0 decode abstractionRef를 dec_r_4로 바꾸고 기존 인덱스 4 portMap 유지
    status: completed
  - id: fix-memmap
    content: memory map mem의 range를 'h10000으로, addressUnitBits를 8로 설정
    status: completed
  - id: update-docs
    content: rst_ctrl decode를 가리키는 변환 규칙 문서를 dec_r_4로 갱신
    status: completed
isProject: false
---

# rst_ctrl_unit decode·memory map 검증 오류 수정

- **Created**: 2026-12-08 13:47
- **Last Modified**: 2026-12-08 13:47

## Summary

AWorldMagic이 `aignacio:ip:rst_ctrl_unit:1.0`에서 보고한 오류는 두 종류다.

- slave bus interface `decode`가 `asicland:if_apb:apb4_rtl:dec_r`의 required logical `PSEL_n` / `PRDATA_n` / `PREADY_n` / `PSLVERR_n` (`n` = 0,1,2,3,5,6,7,8,9)를 portMap에 두지 않는다. 인덱스 4만 매핑되어 있어 그 네 개는 오류에 없다.
- memory map `mem`의 address block `window` range `0x10000`은 SystemVerilog 정수가 아니고, address block이 있는데 `addressUnitBits`가 비어 있다. `MemoryMapValidator::hasValidAddressUnitBits`는 블록이 있으면 빈 값을 거부하고, `AddressBlockValidator::hasValidRange`는 `SystemVerilogExpressionParser`가 푼 값이 양의 정수일 때만 통과한다. `0x`는 그 파서가 받지 않는다. ROA는 `'h40`과 `addressUnitBits` 8을 쓴다.

`dec_r` 자체를 optional로 바꾸거나, 없는 핀을 `IP_ID == n` portMap으로 채우지 않는다. 변환 규칙은 이 인터페이스가 `IP_ID`를 쓰지 않고, 핀이 없는 인덱스는 portMap에 넣지 않는다고 적혀 있다. 같은 패턴의 기존 absDef는 `asicland:if_apb:apb4_rtl:dec_r_0`이다. 브리지 `decode`와 mux `mst`가 그 VLNV로 인덱스 0만 required로 둔다.

## decode

`asicland:if_apb:apb4_rtl:dec_r_0`를 복제해 `asicland:if_apb:apb4_rtl:dec_r_4`를 만든다.

- 경로: [rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_4/apb4_rtl.absDef.dec_r_4.xml](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_4/apb4_rtl.absDef.dec_r_4.xml)
- `busType` `asicland:if_apb:apb4:1.0`, `extends` `asicland:if_apb:apb4_absdef:last`
- required는 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4`만. 폭·방향은 `dec_r_0`와 같고 인덱스만 4다. `PRDATA_4` 폭은 32.
- 나머지 logical은 상속된 illegal이라 portMap에 넣지 않는다. `PADDR_4`도 이 absDef에 없다.

[rvm_awm/library/aignacio/ip/rst_ctrl_unit/1.0/rst_ctrl_unit.1.0.xml](rvm_awm/library/aignacio/ip/rst_ctrl_unit/1.0/rst_ctrl_unit.1.0.xml)의 `decode` `abstractionRef` version을 `dec_r`에서 `dec_r_4`로 바꾼다. 기존 portMap 네 개(`PSEL`→`PSEL_4`, `PRDATA`→`PRDATA_4`, `PREADY`→`PREADY_4`, `PSLVERR`→`PSLVERR_4`)와 `busType`은 유지한다. description의 absDef VLNV만 맞춘다.

design `apb_decode_slv` / `apb_bus_slv_to_rst_ctrl_decode`는 그대로 둔다. `aignacio:ip:apb_mux:1.0`의 `slv`는 계속 `asicland:if_apb:apb4_rtl:dec_r`다. 양끝 `busType`은 `asicland:if_apb:apb4:1.0`이고, `InterconnectionValidator`는 abstraction VLNV를 비교하지 않는다.

## memory map

같은 component의 `mem`만 고친다. `memoryMapRef`는 `paddr`에 둔다.

- `window`의 `range`를 `0x10000`에서 `'h10000`으로 바꾼다. `addressUnitBits` 8이면 64KiB이고, mux 슬롯 마스크 `0xFFFF0000`과 같다.
- address block 다음에 `<ipxact:addressUnitBits>8</ipxact:addressUnitBits>`를 넣는다.
- `baseAddress` 0, `width` 32, 레지스터 없음은 유지한다. RTL `rst_ctrl_unit`은 `PADDR`로 레지스터를 나누지 않는다.

## 문서

아래 문장에서 `rst_ctrl` / `rst_ctrl_unit`의 `decode` absDef만 `asicland:if_apb:apb4_rtl:dec_r_4`로 고친다. mux `slv`와 다른 슬레이브의 `dec_r` 서술은 유지한다.

- [doc/IP-XACT-Convert-Rule/library/component/rst_ctrl_unit.md](doc/IP-XACT-Convert-Rule/library/component/rst_ctrl_unit.md)
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md) — `dec_r_4` 행을 `dec_r_0` 옆에 추가
- [doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md](doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md)
- [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)의 `rst_ctrl.decode` 행

## 범위 밖

`asicland:if_apb:apb4_rtl:dec_r`를 바꾸지 않는다. `apb_gpio`, `apb_uart_sv`, `apb_timer`, `apb_event_unit`의 `decode`와 `apb_mux`의 `slv`도 자기 핀이 없는 required 인덱스를 매핑하지 않아 같은 검증을 열면 같은 종류의 오류가 난다. 이번 로그는 `rst_ctrl_unit`만 고친다.
