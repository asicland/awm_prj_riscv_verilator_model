---
name: interconnect range reset
overview: aignacio:ip:ahb3lite_interconnect:1.0의 리셋 required 미매핑과, 다중 비트 AHB portMap의 logical/physical range 크기 불일치를 컴포넌트 XML에서 고친다.
todos:
  - id: retarget-rst
    content: ahb3lite_interconnect rst abstractionRef를 asicland:if_reset:ahb_bus:hw로 바꾸고 description을 고친다
    status: completed
  - id: add-logical-ranges
    content: mst0-2·slv0-5의 HADDR/HWDATA/HRDATA/HSIZE/HBURST/HPROT/HTRANS logical range를 physical range와 같게 넣는다
    status: completed
  - id: update-docs
    content: ahb3lite_interconnect.md의 리셋 absDef와 다중 비트 range 설명을 갱신한다
    status: completed
isProject: false
---

# ahb3lite_interconnect portMap range·리셋 수정

- **Created**: 2026-12-08 14:07
- **Last Modified**: 2026-12-08 14:07

## Summary

`[Design/ProjectLib]` 로그 64건은 모두 `aignacio:ip:ahb3lite_interconnect:1.0`이다. 리셋 1건은 `asicland:if_reset:ahb_bus:1.0`의 required `ahb_bus_hresetn_sw`가 매핑되지 않은 것이고, 나머지 63건은 다중 비트 AHB `partSelect`에 physical range만 있어 logical range 크기와 어긋난 것이다.

## 원인

대상: [rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml)

- `rst`는 `asicland:if_reset:ahb_bus:1.0`을 쓰고 `ahb_bus_hresetn_hw` ← `HRESETn`만 있다. 그 absDef에서 `ahb_bus_hresetn_sw`는 slave required다. `AbstractionTypeValidator`는 required logical이 portMap에 없으면 오류를 낸다.
- 오늘 physical `range`를 넣은 뒤, `PortMapValidator::connectedPortsHaveSameRange`는 logical `range`가 없으면 크기를 1로 본다. physical `31:0`은 32, `2:0`은 3, `3:0`은 4, `1:0`은 2라서 불일치다. `0:0`인 `HSEL`, `HWRITE`, `HMASTLOCK`, `HREADY`, `HREADYOUT`, `HRESP`는 크기 1이라 로그에 없다.
- HDL 파서는 logical range가 없으면 physical 폭을 logical bounds로 쓴다. logical에 같은 `31:0` 등을 적어도 생성 Verilog의 전체 벡터 연결은 그대로다.

## 리셋

`rst`의 `abstractionRef` version을 `1.0`에서 `hw`로 바꾼다. VLNV는 `asicland:if_reset:ahb_bus:hw`. `busType` `asicland:if_reset:reset:1.0`과 `ahb_bus_hresetn_hw` ← `HRESETn`은 유지한다.

`asicland:if_reset:ahb_bus:hw`는 `ahb_bus_hresetn_hw`만 required다. `ahb_bus_hresetn_sw`는 부모의 illegal이라 portMap과 `logicalTieOff`에 넣지 않는다. `aignacio:ip:apb_uart_sv:1.0`의 `rst`와 같다. design `reset_n` 연결은 바꾸지 않는다.

`rst` description에서 sw가 required인데 매핑하지 않는다는 문장을, hw absDef를 쓰고 sw는 illegal이라 매핑하지 않는다는 문장으로 바꾼다.

## AHB logical range

`mst0`–`mst2`, `slv0`–`slv5`에서 아래 logical에, 이미 있는 physical `range`와 같은 `left`/`right`를 넣는다. physical `range`와 `indices`는 유지한다.

- `HADDR`, `HWDATA`, `HRDATA`: left `31`, right `0`
- `HSIZE`, `HBURST`: left `2`, right `0`
- `HPROT`: left `3`, right `0`
- `HTRANS`: left `1`, right `0`

예 (`mst0`의 `HADDR`):

```xml
<ipxact:logicalPort>
  <ipxact:name>HADDR</ipxact:name>
  <ipxact:range>
    <ipxact:left>31</ipxact:left>
    <ipxact:right>0</ipxact:right>
  </ipxact:range>
</ipxact:logicalPort>
```

7신호 × 9인터페이스 = 63곳. 1비트 portMap은 고치지 않는다. absDef `asicland:if_ahb:ahb3lite_rtl:all`의 폭(32, 3, 4, 2) 안에 들어가는 range다.

## 문서

[doc/IP-XACT-Convert-Rule/library/component/ahb3lite_interconnect.md](doc/IP-XACT-Convert-Rule/library/component/ahb3lite_interconnect.md)의 `HRESETn` 행을 `asicland:if_reset:ahb_bus:hw`로 고친다. `ahb_bus_hresetn_sw`는 required가 아니라 illegal이고 portMap에 없다는 한 줄을 맞춘다. 다중 비트 portMap은 logical range와 physical range가 같다는 한 줄을 추가한다.

## 범위 밖

다른 컴포넌트의 `asicland:if_reset:ahb_bus:1.0`, design interconnection, RTL, AWorldMagic validator, 1비트 `0:0` portMap, physical range 삭제는 하지 않는다.
