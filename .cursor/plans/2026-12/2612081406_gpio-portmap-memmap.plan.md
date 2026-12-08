---
name: gpio portmap memmap
overview: aignacio:ip:apb_gpio:1.0의 required 미매핑은 핀이 없는 logical을 공유 absDef가 required로 두기 때문이다. 인덱스 0·gpio0·하드웨어 리셋만 required인 absDef로 바꾸고, core 하나의 apb는 paddr/penable/pwrite/pwdata로 나눈다. memory map mem은 SystemVerilog로 풀리는 값과 32비트 필드로 맞춘다.
todos:
  - id: retarget-rst
    content: aignacio:ip:apb_gpio:1.0 rst abstractionRef를 asicland:if_reset:ahb_bus:hw로 바꾼다. sw는 portMap에 넣지 않는다
    status: completed
  - id: retarget-decode
    content: decode abstractionRef를 asicland:if_apb:apb4_rtl:dec_r_0로 바꾸고 기존 인덱스 0 portMap 유지
    status: completed
  - id: split-apb
    content: apb(core) 인터페이스를 paddr/penable/pwrite/pwdata로 나누고 memoryMapRef는 paddr에 둔다
    status: completed
  - id: absdef-gpio0
    content: asicland:if_intr:gpio:gpio0 생성 후 irq를 그 VLNV로 바꾼다. gpio0 portMap만 유지
    status: completed
  - id: fix-memmap
    content: mem의 range, addressOffset, addressUnitBits 8, 필드 DATA[31:0] 수정. size 32 유지
    status: completed
  - id: update-docs
    content: GPIO를 가리키는 변환 규칙 문서만 dec_r_0, 신호별 absDef, ahb_bus:hw, gpio:gpio0로 갱신
    status: completed
isProject: false
---

# apb_gpio 버스 매핑·메모리맵 검증 오류 수정

- **Created**: 2026-12-08 14:06
- **Last Modified**: 2026-12-08 14:06

## Summary

AWorldMagic `[Design/ProjectLib]` 로그는 `aignacio:ip:apb_gpio:1.0` 한 컴포넌트다. 핀이 없는 required logical을 portMap에 채우거나, `asicland:if_apb:apb4_rtl:dec_r` / `asicland:if_apb:apb4_rtl:core` / `asicland:if_reset:ahb_bus:1.0` / `asicland:if_intr:gpio:1.0`의 presence를 바꾸지 않는다. `aignacio:ip:apb_uart_sv:1.0`과 같이, 이 슬레이브가 실제로 매핑하는 logical만 required인 absDef를 쓰고 나머지는 상속된 illegal로 남긴다.

## 오류와 원인

- `rst`: `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_sw`가 slave required. 물리 핀은 `HRESETn`뿐이고 `ahb_bus_hresetn_hw`만 매핑되어 있다. `asicland:if_reset:ahb_bus:hw`는 이미 있고 `ahb_bus_hresetn_hw`만 required다.
- `decode`: `asicland:if_apb:apb4_rtl:dec_r`가 `PSEL_n` / `PRDATA_n` / `PREADY_n` / `PSLVERR_n` (`n` = 0–9)를 required로 둔다. portMap은 인덱스 0만이다. 로그에 인덱스 0이 없는 이유다. `asicland:if_apb:apb4_rtl:dec_r_0`는 이미 그 네 신호만 required다.
- `apb`: `asicland:if_apb:apb4_rtl:core`는 위 네 신호의 `_0`–`_9`도 required다. 이 인터페이스 portMap은 `PADDR` / `PWDATA` / `PWRITE` / `PENABLE`뿐이라 그 네 신호가 전부 미매핑으로 나온다.
- `irq`: `asicland:if_intr:gpio:1.0`이 `gpio0`–`gpio3`를 required로 둔다. portMap은 `gpio0` ← `interrupt`만이다.
- `mem`: `AddressBlockValidator::hasValidRange`와 `RegisterBaseValidator::hasValidAddressOffset`는 `SystemVerilogExpressionParser`가 양의 정수로 푼 값만 받는다. `0x10000`, `0x00`–`0x44`는 실패한다. address block이 있는데 `addressUnitBits`가 비어 `MemoryMapValidator::hasValidAddressUnitBits`가 실패한다. 필드 `name` / `bitOffset` / `bitWidth`가 빈 문자열이다.

RTL `s_apb_addr = PADDR[6:2]`이고 저장은 `PWDATA` 32비트다. `addressUnitBits` 8에서 레지스터 `size` 32는 주소 단위 4칸이다. 오프셋을 `'h00`, `'h04`, … `'h44`로 두면 겹치지 않는다. `size`를 줄이지 않는다.

## rst

[rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml](rvm_awm/library/aignacio/ip/apb_gpio/1.0/apb_gpio.1.0.xml)의 `rst` `abstractionRef` version을 `1.0`에서 `hw`로 바꾼다. `ahb_bus_hresetn_hw` ← `HRESETn`과 `busType` `asicland:if_reset:reset:1.0`은 유지한다. `ahb_bus_hresetn_sw`는 portMap에 넣지 않는다. `asicland:if_reset:ahb_bus:1.0`은 다른 컴포넌트가 그대로 쓴다.

## decode

`decode` `abstractionRef` version을 `dec_r`에서 `dec_r_0`로 바꾼다. 기존 portMap 네 개(`PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`)와 `busType` `asicland:if_apb:apb4:1.0`은 유지한다. 새 absDef는 만들지 않는다.

design `apb_bus_slv_to_gpio` 쪽 interconnection은 그대로 둔다. mux `slv`는 계속 `asicland:if_apb:apb4_rtl:dec_r`다. 양끝 `busType`은 `asicland:if_apb:apb4:1.0`이다.

## apb를 신호별 인터페이스로 분리

버스 인터페이스 `apb` (`asicland:if_apb:apb4_rtl:core`)를 지우고, `aignacio:ip:apb_uart_sv:1.0`과 같이 네 slave로 나눈다. 기존 `isPresent` `IP_ID == n` portMap을 신호별로 옮긴다. `memoryMapRef` `mem`은 `paddr`에 둔다.

- `paddr` → `asicland:if_apb:apb4_rtl:paddr`, `PADDR_0`–`PADDR_9` ← `PADDR`
- `penable` → `asicland:if_apb:apb4_rtl:penable`, `PENABLE_0`–`PENABLE_9` ← `PENABLE`
- `pwrite` → `asicland:if_apb:apb4_rtl:pwrite`, `PWRITE_0`–`PWRITE_9` ← `PWRITE`
- `pwdata` → `asicland:if_apb:apb4_rtl:pwdata`, `PWDATA_0`–`PWDATA_9` ← `PWDATA`

`PSEL` / `PRDATA` / `PREADY` / `PSLVERR`는 `decode`에만 둔다. design의 ad-hoc `apb_paddr_gpio`, `apb_penable_gpio`, `apb_pwrite_gpio`, `apb_pwdata_gpio`는 물리 `portRef`라 그대로 둔다. `busRef="apb"`는 gpio에 없다.

## irq

`asicland:if_intr:gpio:gpio0`을 만든다.

- 경로: [rvm_awm/library/asicland/if_intr/gpio/gpio0/gpio.absDef.gpio0.xml](rvm_awm/library/asicland/if_intr/gpio/gpio0/gpio.absDef.gpio0.xml)
- `extends` `asicland:if_intr:absdef_ip3:1.0`
- `gpio0`만 required. 폭 1, master out / slave in
- `gpio1`, `gpio2`, `gpio3`는 `absdef_ip*`의 illegal 그대로

`asicland:if_intr:uart:uart0`과 같은 형이다. `irq`의 `abstractionRef` version을 `1.0`에서 `gpio0`으로 바꾼다. `gpio0` ← `interrupt`와 `busType` `asicland:if_intr:intr:1.0`은 유지한다. `asicland:if_intr:gpio:1.0`은 유지한다.

## memory map

`mem` / address block `regs`만 고친다.

- `range` `0x10000` → `'h10000`
- address block 다음에 `<ipxact:addressUnitBits>8</ipxact:addressUnitBits>`
- 레지스터 오프셋 `0x00`–`0x44` → `'h00`, `'h04`, `'h08`, `'h0C`, `'h10`, `'h14`, `'h18`, `'h1C`, `'h20`, `'h24`, `'h28`, `'h2C`, `'h30`, `'h34`, `'h38`, `'h3C`, `'h40`, `'h44`. 값은 `apb_gpio.sv`의 `REG_*` 바이트 주소다
- 레지스터 `size` 32, address block `width` 32, `access`, 레지스터 이름은 유지한다
- 빈 필드를 레지스터마다 하나 둔다. `name` `DATA`, `bitOffset` `0`, `bitWidth` `32`. RTL이 `PWDATA` 32비트를 레지스터에 쓴다. `PADCFG`의 6비트 패드 필드는 이번 로그를 닫는 데 넣지 않는다

## 문서

GPIO를 가리키는 문장만 고친다. timer, event unit, mux `slv`, `dec_r`, `core`, `ahb_bus:1.0`, `gpio:1.0` 서술은 유지한다.

- [doc/IP-XACT-Convert-Rule/library/component/apb_gpio.md](doc/IP-XACT-Convert-Rule/library/component/apb_gpio.md) — `rst`는 `asicland:if_reset:ahb_bus:hw`, `decode`는 `dec_r_0`, `apb` 대신 `paddr` / `penable` / `pwrite` / `pwdata`, `irq`는 `asicland:if_intr:gpio:gpio0`. 메모리맵 오프셋·`size` 32·`addressUnitBits` 8을 한 줄 적는다
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md) — GPIO의 `core` 서술을 신호별 absDef로 바꾸고, GPIO `decode`를 `dec_r_0`로 적는다. `dec_r_0` 정의 행은 이미 있다
- [doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/intr.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/intr.md) — `gpio:gpio0` 행. `gpio:1.0`은 네 핀 required로 남긴다
- [doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md](doc/IP-XACT-Convert-Rule/overview/04-bus-catalog.md), [doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md](doc/IP-XACT-Convert-Rule/overview/05-component-catalog.md), [doc/IP-XACT-Convert-Rule/overview/08-asicland-if-bus.md](doc/IP-XACT-Convert-Rule/overview/08-asicland-if-bus.md)
- [doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)의 `gpio.decode` absDef만 `dec_r_0`. ad-hoc `PADDR` 행은 유지한다

## 범위 밖

`apb_timer`, `apb_event_unit`, `apb_mux`의 `slv`, `rst_ctrl_unit`은 고치지 않는다. design XML의 interconnection 이름은 바꾸지 않는다. `clk`는 이번 로그에 없다.
