---
name: apb_timer ipxact fix
overview: aignacio:ip:apb_timer:1.0의 AWorldMagic 오류는 required인데 매핑되지 않은 logical과, 비어 있거나 0x로 적힌 메모리 맵 때문이다. 인덱스 전용 absDef로 바꾸고, 통과한 UART 메모리 맵 형식으로 레지스터를 채운다.
todos:
  - id: absdef-dec-r-2
    content: asicland:if_apb:apb4_rtl:dec_r_2 생성 후 apb_timer decode가 이것을 쓰게 한다
    status: completed
  - id: split-apb-if
    content: apb(core) 인터페이스를 paddr/penable/pwrite/pwdata로 나누고 memoryMapRef를 paddr에 둔다
    status: completed
  - id: absdef-timer0
    content: asicland:if_intr:timer_4irq:timer0 생성 후 irq가 이것을 쓰게 한다
    status: completed
  - id: fix-memmap
    content: mem에 addressUnitBits 8, range 'h10000, 십진 offset, TIMER/TIMER_CTRL/CMP 필드를 채운다
    status: completed
  - id: update-docs
    content: apb_timer.md, apb4.md, intr.md에 바뀐 absDef와 인터페이스 분할을 적는다
    status: completed
isProject: false
---

# aignacio:ip:apb_timer:1.0 ProjectLib 오류 수정

- **Created**: 2026-12-08 14:02
- **Last Modified**: 2026-12-08 14:02

## Summary

로그의 오류는 모두 component `aignacio:ip:apb_timer:1.0`이다. RTL과 design 연결은 바꾸지 않는다.

AWorldMagic은 absDef에서 `required`인 logical이 portMap에 없으면 오류를 낸다. `isPresent`로 빠져 있는 항목은 이 로그에 없다. 지금 컴포넌트는 인덱스 2와 `timer0_*`만 매핑하고, 나머지 required logical은 비워 두었다.

## 원인

`decode`는 [apb_timer.1.0.xml](rvm_awm/library/aignacio/ip/apb_timer/1.0/apb_timer.1.0.xml)에서 `asicland:if_apb:apb4_rtl:dec_r`를 쓴다. 이 absDef는 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`을 n=0..9 전부 `required`로 둔다. portMap에는 `_2`만 있다. 로그의 decode 오류가 `_2`를 빼고 나머지 인덱스만 말하는 이유다.

`apb`는 `asicland:if_apb:apb4_rtl:core`다. core는 `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`뿐 아니라 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`의 `_0`..`_9`도 `required`다. 컴포넌트는 앞의 네 신호만 매핑한다. 로그의 `apb` 오류는 그 네 응답·선택 신호다.

`irq`는 `asicland:if_intr:timer_4irq:1.0`이다. `timer0_0`..`timer0_3`과 `timer1_*`..`timer3_*`가 모두 `required`다. portMap은 `irq_o[3:0]` → `timer0_*`만이다.

메모리 맵 `mem`은 `addressUnitBits`가 없고, `range`가 `0x10000`, offset이 `0x00`/`0x04`/`0x08`이며, 세 레지스터의 field `name`/`bitOffset`/`bitWidth`가 빈 문자열이다. 통과한 `aignacio:ip:apb_uart_sv:1.0`은 `addressUnitBits` 8, range `'h10000`, offset은 십진수, field 이름과 폭이 채워져 있다.

`aignacio:chip:riscv_soc:1.0` design은 이 인스턴스의 `clk`, `rst`, `decode`만 버스로 연결한다. `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`는 ad-hoc이다. `busRef="apb"`와 `busRef="irq"`는 없다.

## 수정

UART(`dec_r_1`, `uart:uart0`, `paddr`/`penable`/`pwrite`/`pwdata`)와 `aignacio:ip:rst_ctrl_unit:1.0`(`dec_r_4`)과 같은 방식이다. 기존 `dec_r`, `core`, `timer_4irq:1.0`의 presence는 그대로 둔다. `aignacio:ip:apb_mux:1.0`의 `slv`가 `dec_r`를 쓴다.

### 1. absDef `asicland:if_apb:apb4_rtl:dec_r_2`

[dec_r_1](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_1/apb4_rtl.absDef.dec_r_1.xml)을 복사해 인덱스만 2로 바꾼다.

- 경로: `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_2/apb4_rtl.absDef.dec_r_2.xml`
- `ipxact:name`은 `apb4_rtl`, version은 `dec_r_2`
- extend는 `asicland:if_apb:apb4_absdef:last`
- `required`는 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2`만. 나머지 logical은 상속된 `illegal`

`decode`의 abstractionRef version을 `dec_r`에서 `dec_r_2`로 바꾼다. portMap 4개는 유지한다.

### 2. `apb` 인터페이스를 신호별 버스로 나눔

`asicland:if_apb:apb4_rtl:core`인 `apb` 인터페이스를 제거한다. [rst_ctrl_unit.1.0.xml](rvm_awm/library/aignacio/ip/rst_ctrl_unit/1.0/rst_ctrl_unit.1.0.xml)처럼 slave 네 개로 둔다.

- `paddr` → `asicland:if_apb:apb4_rtl:paddr`, `PADDR_0`..`PADDR_9`, `isPresent`는 `IP_ID == n`
- `penable` → `asicland:if_apb:apb4_rtl:penable`
- `pwrite` → `asicland:if_apb:apb4_rtl:pwrite`
- `pwdata` → `asicland:if_apb:apb4_rtl:pwdata`

물리 포트는 지금의 `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`다. `memoryMapRef` `mem`은 `paddr`의 slave에 둔다. `PPROT_n`/`PSTRB_n`은 이 absDef에 없으므로 portMap에 넣지 않는다. design의 ad-hoc 넷은 포트 이름이 같으므로 수정하지 않는다.

### 3. absDef `asicland:if_intr:timer_4irq:timer0`

[uart.absDef.uart0.xml](rvm_awm/library/asicland/if_intr/uart/uart0/uart.absDef.uart0.xml)과 같다.

- 경로: `rvm_awm/library/asicland/if_intr/timer_4irq/timer0/timer_4irq.absDef.timer0.xml`
- `ipxact:name`은 `timer_4irq`, version은 `timer0`
- extend는 `asicland:if_intr:absdef_ip3:1.0`
- `required`는 `timer0_0`, `timer0_1`, `timer0_2`, `timer0_3`. `timer1_*`..`timer3_*`는 상속된 `illegal`

`irq` abstractionRef version을 `1.0`에서 `timer0`으로 바꾼다. `irq_o[3:0]` partSelect는 유지한다.

### 4. 메모리 맵 `mem`

[apb_uart_sv.1.0.xml](rvm_awm/library/aignacio/ip/apb_uart_sv/1.0/apb_uart_sv.1.0.xml)의 숫자 형식을 따른다. 값은 [timer.sv](rvm_design/ips/utils/apb_timer/timer.sv)의 `` `REG_TIMER ``=0, `` `REG_TIMER_CTRL ``=1, `` `REG_CMP ``=2, `` `ENABLE_BIT ``=0, `` `PRESCALER_STARTBIT ``=3, `` `PRESCALER_STOPBIT ``=5다. 바이트 주소는 워드 인덱스×4다.

- `addressUnitBits`: `8`
- address block `regs`: `baseAddress` `0`, `range` `'h10000`, `width` `32`
- `TIMER`: offset `0`, size `32`, access `read-write`, field `VALUE` bitOffset `0` bitWidth `32`
- `TIMER_CTRL`: offset `4`, size `32`, access `read-write`
  - field `ENABLE` bitOffset `0` bitWidth `1`
  - field `PRESCALER` bitOffset `3` bitWidth `3`
- `CMP`: offset `8`, size `32`, access `read-write`, field `VALUE` bitOffset `0` bitWidth `32`

`TIMER_CNT` 2의 두 번째 타이머 복사본은 이번 맵에 넣지 않는다. 주소 비트는 컴포넌트 description에 이미 있다.

## 문서

같은 내용을 반영한다.

- [apb_timer.md](doc/IP-XACT-Convert-Rule/library/component/apb_timer.md): `decode`는 `dec_r_2`, `apb` 한 개 대신 `paddr`/`penable`/`pwrite`/`pwdata`, `irq`는 `timer_4irq:timer0`
- [apb4.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/apb4.md): `dec_r_2` 행 추가
- [intr.md](doc/IP-XACT-Convert-Rule/library/ipxact-bus/asicland/intr.md): `timer_4irq:timer0` 행과 portMap 행 수정

## 범위 밖

- `rvm_design/` RTL, `aignacio:chip:riscv_soc:1.0` design
- `asicland:if_apb:apb4_rtl:dec_r`, `asicland:if_apb:apb4_rtl:core`, `asicland:if_intr:timer_4irq:1.0`의 presence
- `aignacio:ip:apb_gpio:1.0`과 `aignacio:ip:apb_event_unit:1.0`은 같은 `dec_r`/`core` 패턴이라 같은 종류의 오류가 날 수 있다. 이번 로그에는 없으므로 고치지 않는다
