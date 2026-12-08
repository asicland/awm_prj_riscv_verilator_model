---
name: uart portmap memmap
overview: aignacio:ip:apb_uart_sv:1.0의 required 미매핑은 핀이 없는 logical을 공유 absDef가 required로 두기 때문이다. 인덱스 1·uart0·하드웨어 리셋만 required인 absDef로 바꾸고, core 하나의 apb는 paddr/penable/pwrite/pwdata로 나눈다. memory map mem은 SystemVerilog로 풀리는 값과 8비트 필드로 맞춘다.
todos:
  - id: absdef-dec-r-1
    content: asicland:if_apb:apb4_rtl:dec_r_1 생성 (인덱스 1만 required)
    status: completed
  - id: retarget-decode
    content: apb_uart_sv decode abstractionRef를 dec_r_1로 바꾸고 기존 인덱스 1 portMap 유지
    status: completed
  - id: split-apb
    content: apb(core) 인터페이스를 paddr/penable/pwrite/pwdata로 나누고 memoryMapRef는 paddr에 둔다
    status: completed
  - id: absdef-reset-hw
    content: asicland:if_reset:ahb_bus:hw 생성 후 rst를 그 VLNV로 바꾼다. sw는 portMap에 넣지 않는다
    status: completed
  - id: absdef-uart0
    content: asicland:if_intr:uart:uart0 생성 후 irq를 그 VLNV로 바꾼다. uart0 portMap만 유지
    status: completed
  - id: fix-memmap
    content: mem의 range, addressOffset, addressUnitBits, 레지스터 size 8, 필드 DATA[7:0] 수정
    status: completed
  - id: update-docs
    content: UART를 가리키는 변환 규칙 문서만 dec_r_1, 신호별 absDef, ahb_bus:hw, uart:uart0로 갱신
    status: completed
isProject: false
---

# apb_uart_sv 버스 매핑·메모리맵 검증 오류 수정

- **Created**: 2026-12-08 13:54
- **Last Modified**: 2026-12-08 13:54

## Summary

AWorldMagic `[Design/ProjectLib]` 로그는 `aignacio:ip:apb_uart_sv:1.0` 한 컴포넌트다. 핀이 없는 required logical을 portMap에 채우거나, `asicland:if_apb:apb4_rtl:dec_r` / `asicland:if_apb:apb4_rtl:core` / `asicland:if_reset:ahb_bus:1.0` / `asicland:if_intr:uart:1.0`의 presence를 바꾸지 않는다. `aignacio:ip:rst_ctrl_unit:1.0`과 같이, 이 슬레이브가 실제로 매핑하는 logical만 required인 absDef를 쓰고 나머지는 상속된 illegal로 남긴다.

## 오류와 원인

- `rst`: `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_sw`가 slave required. 물리 핀은 `RSTN`뿐이고 `ahb_bus_hresetn_hw`만 매핑되어 있다. `sw`는 `asicland:if_reset:absdef_cpu:1.0`에서 illegal이고, `ahb_bus:1.0`이 required로 덮어쓴다.
- `decode`: `asicland:if_apb:apb4_rtl:dec_r`가 `PSEL_n` / `PRDATA_n` / `PREADY_n` / `PSLVERR_n` (`n` = 0–9)를 required로 둔다. portMap은 인덱스 1만이다. 로그에 인덱스 1이 없는 이유다.
- `apb`: `asicland:if_apb:apb4_rtl:core`는 위 네 신호의 `_0`–`_9`도 required다. 이 인터페이스 portMap은 `PADDR` / `PWDATA` / `PWRITE` / `PENABLE`뿐이라 그 네 신호가 전부 미매핑으로 나온다.
- `irq`: `asicland:if_intr:uart:1.0`이 `uart0`–`uart3`를 required로 둔다. portMap은 `uart0` ← `event_o`만이다.
- `mem`: `AddressBlockValidator::hasValidRange`와 `RegisterBaseValidator::hasValidAddressOffset`는 `SystemVerilogExpressionParser`가 양의 정수로 푼 값만 받는다. `0x10000`, `0x0`–`0x7`은 실패한다. address block이 있는데 `addressUnitBits`가 비어 `MemoryMapValidator::hasValidAddressUnitBits`가 실패한다. 필드 `name` / `bitOffset` / `bitWidth`가 빈 문자열이다.

`addressUnitBits` 8에서 레지스터 `size` 32는 주소 단위 4칸이다. 오프셋을 `0`–`7`로만 고치면 `AddressBlockValidator`가 레지스터 겹침으로 다시 실패한다. RTL `register_adr = PADDR[2:0]`이고 저장은 `PWDATA[7:0]`이다. 오프셋은 그 3비트 인덱스 그대로 두고 `size`를 8로 줄이면 한 레지스터가 주소 단위 1칸이다.

## decode

`asicland:if_apb:apb4_rtl:dec_r_0`를 복제해 `asicland:if_apb:apb4_rtl:dec_r_1`을 만든다.

- 경로: [rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_1/apb4_rtl.absDef.dec_r_1.xml](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_1/apb4_rtl.absDef.dec_r_1.xml)
- `busType` `asicland:if_apb:apb4:1.0`, `extends` `asicland:if_apb:apb4_absdef:last`
- required는 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1`만. `PRDATA_1` 폭 32. 나머지 logical은 상속된 illegal.

[rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml](rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml)의 `decode` `abstractionRef` version을 `dec_r`에서 `dec_r_1`로 바꾼다. 기존 portMap 네 개와 `busType`은 유지한다.

design `apb_bus_slv_to_apb_uart_decode`는 그대로 둔다. mux `slv`는 계속 `asicland:if_apb:apb4_rtl:dec_r`다. 양끝 `busType`은 `asicland:if_apb:apb4:1.0`이다.

## apb를 신호별 인터페이스로 분리

버스 인터페이스 `apb` (`asicland:if_apb:apb4_rtl:core`)를 지우고, `rst_ctrl_unit`과 같이 네 slave로 나눈다. 기존 `isPresent` `IP_ID == n` portMap을 신호별로 옮긴다. `memoryMapRef` `mem`은 `paddr`에 둔다.

- `paddr` → `asicland:if_apb:apb4_rtl:paddr`, `PADDR_0`–`PADDR_9` ← `PADDR`
- `penable` → `asicland:if_apb:apb4_rtl:penable`, `PENABLE_0`–`PENABLE_9` ← `PENABLE`
- `pwrite` → `asicland:if_apb:apb4_rtl:pwrite`, `PWRITE_0`–`PWRITE_9` ← `PWRITE`
- `pwdata` → `asicland:if_apb:apb4_rtl:pwdata`, `PWDATA_0`–`PWDATA_9` ← `PWDATA`

`PSEL` / `PRDATA` / `PREADY` / `PSLVERR`는 `decode`에만 둔다. design의 ad-hoc `apb_paddr_apb_uart`, `apb_penable_apb_uart`, `apb_pwrite_apb_uart`, `apb_pwdata_apb_uart`는 물리 `portRef`라 그대로 둔다. `busRef="apb"`는 design에 없다.

## rst

`asicland:if_reset:ahb_bus:hw`를 만든다.

- 경로: [rvm_awm/library/asicland/if_reset/ahb_bus/hw/ahb_bus.absDef.hw.xml](rvm_awm/library/asicland/if_reset/ahb_bus/hw/ahb_bus.absDef.hw.xml)
- `extends` `asicland:if_reset:absdef_ip2:1.0` (`ahb_bus:1.0`과 같은 부모)
- `ahb_bus_hresetn_hw`만 required. 폭 1, slave 방향 in, master 방향 out, default `1'b0`
- `ahb_bus_hresetn_sw`는 부모 체인의 illegal 그대로. portMap과 `logicalTieOff`에 넣지 않는다

`rst`의 `abstractionRef` version을 `1.0`에서 `hw`로 바꾼다. `ahb_bus_hresetn_hw` ← `RSTN`과 `busType` `asicland:if_reset:reset:1.0`은 유지한다. `asicland:if_reset:ahb_bus:1.0`은 다른 컴포넌트가 그대로 쓴다.

## irq

`asicland:if_intr:uart:uart0`을 만든다.

- 경로: [rvm_awm/library/asicland/if_intr/uart/uart0/uart.absDef.uart0.xml](rvm_awm/library/asicland/if_intr/uart/uart0/uart.absDef.uart0.xml)
- `extends` `asicland:if_intr:absdef_ip3:1.0`
- `uart0`만 required. 폭 1, master out / slave in
- `uart1`, `uart2`, `uart3`는 `absdef_ip*`의 illegal 그대로

`irq`의 `abstractionRef` version을 `1.0`에서 `uart0`으로 바꾼다. `uart0` ← `event_o`와 `busType` `asicland:if_intr:intr:1.0`은 유지한다. `asicland:if_intr:uart:1.0`은 유지한다.

## memory map

`mem` / address block `regs`만 고친다.

- `range` `0x10000` → `'h10000`
- address block 다음에 `<ipxact:addressUnitBits>8</ipxact:addressUnitBits>`
- 레지스터 오프셋 `0x0`–`0x7` → `0`–`7`. 값은 `PADDR[2:0]` 인덱스다
- 각 레지스터 `size` `32` → `8`. address block `width` 32와 `access` read-write, 레지스터 이름은 유지한다
- 빈 필드를 레지스터마다 하나 둔다. `name` `DATA`, `bitOffset` `0`, `bitWidth` `8`. RTL이 `PWDATA[7:0]`만 레지스터에 쓴다. DLAB로 겹치는 RBR/THR/DLL 비트 필드는 이번 로그를 닫는 데 넣지 않는다

## 문서

UART를 가리키는 문장만 고친다. gpio, timer, event unit, mux `slv`, `dec_r`, `core`, `ahb_bus:1.0`, `uart:1.0` 서술은 유지한다.

- [doc/IP-XACT-Convert-Rule/library/component/apb_uart_sv.md](doc/IP-XACT-Convert-Rule/library/component/apb_uart_sv.md) — `rst`는 `asicland:if_reset:ahb_bus:hw`, `decode`는 `dec_r_1`, `apb` 대신 `paddr` / `penable` / `pwrite` / `pwdata`, `irq`는 `asicland:if_intr:uart:uart0`. 메모리맵 오프셋·`size` 8·`addressUnitBits` 8을 한 줄 적는다
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md) — `dec_r_1` 행을 `dec_r_0` 옆에 추가하고, UART의 `core` 서술을 신호별 absDef로 바꾼다
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/intr.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/intr.md) — `uart:uart0` 행. `uart:1.0`은 네 핀 required로 남긴다
- [doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md](doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md), [doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md](doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md)
- [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)의 `apb_uart.decode` absDef만 `dec_r_1`. ad-hoc `PADDR` 행은 유지한다

리셋 카탈로그 파일이 없으면 `apb_uart_sv.md`의 `RSTN` 행이 `ahb_bus:hw`를 적는 것으로 끝낸다.

## 범위 밖

`apb_gpio`, `apb_timer`, `apb_event_unit`, `apb_mux`의 `slv`, `rst_ctrl_unit`의 `logicalTieOff`는 고치지 않는다. design XML의 interconnection 이름은 바꾸지 않는다.
