---
name: fix apb_mux portmap
overview: aignacio:ip:apb_mux:1.0의 ProjectLib 오류는 리셋 absDef 선택, 슬레이브 인덱스 0–9 required, 배열 partSelect에 range가 없는 세 가지에서 납니다. absDef를 핀에 맞게 바꾸고, 매핑된 배열 원소에 비트 range를 넣습니다.
todos:
  - id: rst-hw-absdef
    content: apb_mux rst abstractionRef를 asicland:if_reset:ahb_bus:hw로 바꾸고 description을 고친다
    status: completed
  - id: absdef-dec-r-0-4
    content: asicland:if_apb:apb4_rtl:dec_r_0_4를 추가하고 slv가 이것을 참조하게 바꾼다
    status: completed
  - id: slv-partselect-range
    content: slv 인덱스 0-4 portMap에 논리/physical range와 indices를 함께 넣는다
    status: completed
isProject: false
---

# aignacio:ip:apb_mux:1.0 portMap 오류 수정

- **Created**: 2026-12-08 14:05
- **Last Modified**: 2026-12-08 14:05

## Summary

로그의 오류는 모두 [rvm_awm/library/aignacio/ip/apb_mux/1.0/apb_mux.1.0.xml](rvm_awm/library/aignacio/ip/apb_mux/1.0/apb_mux.1.0.xml)의 bus interface `rst`와 `slv`에서 난다. RTL 핀은 그대로 두고, absDef 참조와 portMap만 고친다. design XML은 바꾸지 않는다. `slv` 버스 이름과 `PSEL_0`–`PSLVERR_4` 논리 이름은 유지한다.

## 원인

```mermaid
flowchart TD
  rst["bus rst slave"] --> absHw["asicland:if_reset:ahb_bus:1.0"]
  absHw --> swReq["ahb_bus_hresetn_sw required, portMap 없음"]
  slv["bus slv master"] --> absDec["asicland:if_apb:apb4_rtl:dec_r"]
  absDec --> idx59["PSEL_5 .. PSLVERR_9 required, 배열은 4:0"]
  slv --> part["partSelect에 index만 있음"]
  part --> emptyRange["reader가 left/right를 빈 문자열로 읽음"]
  emptyRange --> invalid["Invalid value given for physical left/right"]
```

1. **리셋.** `rst`가 `asicland:if_reset:ahb_bus:1.0`을 쓴다. 이 문서가 `ahb_bus_hresetn_sw`를 required로 선언한다. 컴포넌트 핀은 `PRESETn`뿐이라 portMap에 없다. AWorldMagic required 검사는 그 absDef 문서에 적힌 포트만 본다 (`AbstractionTypeValidator::findErrorsInRequiredPortAbstractions`).
2. **슬레이브 5–9.** `slv`가 `asicland:if_apb:apb4_rtl:dec_r`을 쓴다. 이 문서는 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`을 n=0..9 모두 required로 둔다. 물리 포트 `SLV_*` 배열은 `[4:0]`이고 파라미터 `SLAVES`는 5다. 인덱스 5–9는 핀이 없다.
3. **physical left/right.** `slv`의 portMap은 `partSelect/indices/index`만 있다. [BusInterfaceReader.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/IPXACTModels/Component/BusInterfaceReader.cpp)는 `ipxact:range`가 없어도 `PartSelect`를 만들고 left/right를 빈 문자열로 넣는다. `bothRangeValuesExist("", "")`는 true라서 파서로 넘어가고, 빈 식은 `Invalid value given for physical left/right`가 된다. 포트 4개 × 인덱스 5개 × left/right가 로그의 40줄과 같다.

## 수정

### 1. `rst`를 하드웨어 리셋 absDef로 바꾼다

`aignacio:ip:apb_uart_sv:1.0`과 같이 `abstractionRef`를 `asicland:if_reset:ahb_bus:hw`로 바꾼다. `ahb_bus_hresetn_hw` → `PRESETn` 매핑은 유지한다. `ahb_bus_hresetn_sw`는 hw 문서에 required로 없으므로 portMap에 넣지 않는다. tie-off도 넣지 않는다. `rst` description을 uart와 같이 hw absDef를 가리키게 고친다.

### 2. 인덱스 0–4만 required인 absDef를 추가한다

기존 `dec_r_0` … `dec_r_4`는 인덱스 하나뿐이다. `dec_r_3`은 없고, `dec_r`은 0–9가 모두 required다. 배열 `[4:0]`에 맞는 문서를 새로 만든다.

- VLNV: `asicland:if_apb:apb4_rtl:dec_r_0_4`
- 경로: [rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_0_4/apb4_rtl.absDef.dec_r_0_4.xml](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_0_4/apb4_rtl.absDef.dec_r_0_4.xml)
- `busType`은 `asicland:if_apb:apb4:1.0`. `extends`는 `asicland:if_apb:apb4_absdef:last`.
- [apb4_rtl.absDef.dec_r.xml](rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r/apb4_rtl.absDef.dec_r.xml)에서 인덱스 0–4의 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR` 20개만 복사한다. presence, width, direction은 그대로 required다.
- 인덱스 5–9와 `PADDR`은 이 문서에 넣지 않는다. `apb4_absdef:last` 상속 presence는 illegal로 남는다.
- description: 인덱스 0–4의 네 신호가 required이고, 5–9와 `PADDR`은 illegal.

`slv`의 `abstractionRef` version을 `dec_r`에서 `dec_r_0_4`로 바꾼다. 인덱스 0–4 portMap은 유지한다. description의 absDef VLNV도 `asicland:if_apb:apb4_rtl:dec_r_0_4`로 고친다.

### 3. 배열 partSelect에 비트 range를 넣는다

[ahb3lite_interconnect.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml)의 `mst_HADDR`처럼 `range`와 `indices`를 같이 쓴다. 논리 range도 같이 두어 폭이 1로 잡히지 않게 한다. `PortMapValidator::connectedPortsHaveSameRange`는 논리 range가 없으면 폭을 1로 계산한다. 물리 range만 `31:0`이면 `PRDATA`에서 range size 오류가 난다.

인덱스 n = 0..4, 각 portMap:

- `PSEL_n`, `PREADY_n`, `PSLVERR_n`: 논리 `range` left/right `0`/`0`. 물리 `SLV_PSEL` / `SLV_PREADY` / `SLV_PSLVERR`의 `range`도 `0`/`0`, `index`는 n.
- `PRDATA_n`: 논리와 물리 `SLV_PRDATA` 모두 `range` left/right `31`/`0`, `index`는 n.

예:

```xml
<ipxact:logicalPort>
	<ipxact:name>PRDATA_0</ipxact:name>
	<ipxact:range>
		<ipxact:left>31</ipxact:left>
		<ipxact:right>0</ipxact:right>
	</ipxact:range>
</ipxact:logicalPort>
<ipxact:physicalPort>
	<ipxact:name>SLV_PRDATA</ipxact:name>
	<ipxact:partSelect>
		<ipxact:range>
			<ipxact:left>31</ipxact:left>
			<ipxact:right>0</ipxact:right>
		</ipxact:range>
		<ipxact:indices>
			<ipxact:index>0</ipxact:index>
		</ipxact:indices>
	</ipxact:partSelect>
</ipxact:physicalPort>
```

1비트 포트도 같은 형태로 left/right를 `0`으로 둔다.

## 범위 밖

- [riscv_soc.design.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)의 `apb_bus`/`slv` 연결은 버스 이름과 논리 포트 이름이 같으므로 수정하지 않는다.
- `aignacio:ip:apb_gpio:1.0`과 `aignacio:ip:apb_event_unit:1.0`도 `asicland:if_reset:ahb_bus:1.0`과 `asicland:if_apb:apb4_rtl:dec_r`을 쓰며 인덱스 하나만 매핑한다. 이번 로그에는 없으므로 이번 수정에 넣지 않는다.
- RTL, 파라미터 `SLAVES`, 물리 포트 배열 경계는 바꾸지 않는다.
