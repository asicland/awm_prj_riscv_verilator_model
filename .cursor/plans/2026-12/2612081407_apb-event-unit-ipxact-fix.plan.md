---
name: fix apb event unit
overview: aignacio:ip:apb_event_unit:1.0의 REQUIRED 논리 포트 미매핑과 memory map 형식 오류를, 이미 통과하는 APB 슬레이브와 같은 bus interface 구성으로 고친다.
todos:
  - id: absdef-dec-r-3
    content: asicland:if_apb:apb4_rtl:dec_r_3 absDef를 dec_r_2 복제로 생성
    status: completed
  - id: rst-tieoff
    content: rst에 ahb_bus_hresetn_sw logicalTieOff 1'h1 추가
    status: completed
  - id: decode-ref
    content: decode abstractionRef를 dec_r_3으로 변경
    status: completed
  - id: split-apb
    content: apb를 paddr/penable/pwrite/pwdata로 분리하고 memoryMapRef를 paddr로 옮김
    status: completed
  - id: memmap
    content: mem range를 'h10000으로 하고 addressUnitBits 8 추가
    status: completed
isProject: false
---

# apb_event_unit ProjectLib 오류 수정

- **Created**: 2026-12-08 14:07
- **Last Modified**: 2026-12-08 14:07

## Summary

AWorldMagic ProjectLib 오류는 모두 [rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml](rvm_awm/library/aignacio/ip/apb_event_unit/1.0/apb_event_unit.1.0.xml) (`aignacio:ip:apb_event_unit:1.0`) 한 컴포넌트에서 난다. 디자인 `aignacio:chip:riscv_soc.design:1.0`는 `busRef="apb"`를 쓰지 않고 PADDR/PENABLE/PWRITE/PWDATA는 ad-hoc이라 디자인 XML은 그대로 둔다. `IP_ID`는 이미 3이다.

비교 기준은 통과한 `aignacio:ip:apb_timer:1.0`, `aignacio:ip:rst_ctrl_unit:1.0`이다.

```mermaid
flowchart LR
  subgraph now [현재]
    rstNow["rst / ahb_bus:1.0"]
    decNow["decode / apb4_rtl:dec_r"]
    apbNow["apb / apb4_rtl:core"]
  end
  subgraph next [수정 후]
    rstNext["rst + hresetn_sw tie 1"]
    decNext["decode / apb4_rtl:dec_r_3"]
    paddr["paddr"]
    penable["penable"]
    pwrite["pwrite"]
    pwdata["pwdata"]
  end
  rstNow --> rstNext
  decNow --> decNext
  apbNow --> paddr
  apbNow --> penable
  apbNow --> pwrite
  apbNow --> pwdata
```

## 1. rst: `ahb_bus_hresetn_sw` tie-off

`asicland:if_reset:ahb_bus:1.0`는 `ahb_bus_hresetn_sw`가 required다. 물리 핀은 `HRESETn` 하나뿐이라 `aignacio:ip:apb_timer:1.0`과 같이 logicalTieOff를 넣는다.

```xml
<ipxact:portMap>
  <ipxact:logicalPort>
    <ipxact:name>ahb_bus_hresetn_sw</ipxact:name>
  </ipxact:logicalPort>
  <ipxact:logicalTieOff>1'h1</ipxact:logicalTieOff>
</ipxact:portMap>
```

description은 tie-off라고 고친다. `ahb_bus_hresetn_hw` → `HRESETn` 매핑은 유지한다.

## 2. decode: `asicland:if_apb:apb4_rtl:dec_r_3`

`decode`는 index 3 (`PSEL_3`, `PRDATA_3`, `PREADY_3`, `PSLVERR_3`)만 물리 포트에 연결한다. 그런데 absDef가 `asicland:if_apb:apb4_rtl:dec_r`라서 index 0–9가 전부 required다. 로그에 `_3`이 없는 이유가 이것이다.

index별 absDef는 `dec_r_0`, `dec_r_1`, `dec_r_2`, `dec_r_4`만 있다. `dec_r_3`이 없다. [apb4_rtl.absDef.dec_r_2.xml](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_2/apb4_rtl.absDef.dec_r_2.xml)을 복제해 아래 VLNV로 만든다.

- absDef `asicland:if_apb:apb4_rtl:dec_r_3`
- 경로 `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_3/apb4_rtl.absDef.dec_r_3.xml`
- busType `asicland:if_apb:apb4:1.0`, extends `asicland:if_apb:apb4_absdef:last`
- required 논리 포트는 `PSEL_3`, `PRDATA_3`, `PREADY_3`, `PSLVERR_3`만. 폭은 1, 32, 1, 1.

`decode`의 abstractionRef version을 `dec_r_3`으로 바꾸고 description을 `aignacio:ip:rst_ctrl_unit:1.0`의 `dec_r_4` 문장과 같은 꼴로 고친다. portMap 4개는 그대로다.

## 3. `apb`를 네 bus interface로 나눈다

`apb`가 `asicland:if_apb:apb4_rtl:core`를 쓴다. 이 absDef는 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR` `_0`–`_9`를 required로 두고, 그 포트는 `decode`에만 있다. `core` 설명대로 PADDR/PENABLE/PWRITE/PWDATA도 같이 required라서 한 인터페이스에 둘 수 없다.

이미 있는 `isPresent IP_ID == n` portMap을 인터페이스 네 개로 옮긴다. 이름과 absDef는 타이머와 같다.

- `paddr` → `asicland:if_apb:apb4_rtl:paddr`. `memoryMapRef` `mem`은 여기 slave에 둔다.
- `penable` → `asicland:if_apb:apb4_rtl:penable`
- `pwrite` → `asicland:if_apb:apb4_rtl:pwrite`
- `pwdata` → `asicland:if_apb:apb4_rtl:pwdata`

기존 `apb` bus interface는 제거한다. 디자인에 `busRef="apb"`가 없다.

## 4. memory map `mem`

두 오류는 형식이다. `0x10000`은 IP-XACT range가 아니고, `addressUnitBits`가 없다. 레지스터는 넣지 않는다. 컴포넌트 description대로 `defines_event_unit.sv`는 바이트 오프셋이 아니라 인덱스 define이라 window만 둔다. `aignacio:ip:rst_ctrl_unit:1.0`의 window와 같게 한다.

- `range`를 `'h10000`으로
- `addressBlock` 다음에 `addressUnitBits` 8
- `baseAddress` 0, `width` 32, 이름 `window` 유지

## 범위 밖

- `aignacio:ip:apb_gpio:1.0`도 `dec_r` + `core` + `0x10000`이라 같은 종류의 오류가 날 수 있다. 이번 로그에는 없으므로 고치지 않는다.
- `rvm_design/` RTL, `riscv_soc` design/designcfg, 다른 absDef version은 변경하지 않는다.
