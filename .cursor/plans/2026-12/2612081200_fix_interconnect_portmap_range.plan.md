---
name: Fix interconnect portMap range
overview: aignacio:ip:ahb3lite_interconnect:1.0의 AHB 배열 portMap에 wire vector용 physical range를 넣어 Design/GlobalLib의 physical left/right 검증 오류를 없앤다.
todos:
  - id: add-portmap-ranges
    content: ahb3lite_interconnect.1.0.xml의 mst*/slv* AHB portMap partSelect에 wire vector range 추가
    status: completed
  - id: verify-globallib
    content: range+indices 스팟 체크 및 GlobalLib physical left/right 오류 해소 확인 포인트 정리
    status: completed
isProject: false
---

# ahb3lite_interconnect portMap physical range 수정

- **Created**: 2026-12-08 12:00
- **Last Modified**: 2026-12-08 12:00

## Summary

`Design/GlobalLib ERROR`의 `Invalid value given for physical left/right`는 `aignacio:ip:ahb3lite_interconnect:1.0`의 배열 portMap `partSelect`에 **indices만 있고 range(left/right)가 없기** 때문에 발생한다. 각 physical portMap에 해당 포트 wire vector 전체 range를 추가한다.

## 원인

대상 파일: [rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml)

현재 형태 (mst0 `HSEL` 예):

```xml
<ipxact:physicalPort>
  <ipxact:name>mst_HSEL</ipxact:name>
  <ipxact:partSelect>
    <ipxact:indices>
      <ipxact:index>0</ipxact:index>
    </ipxact:indices>
  </ipxact:partSelect>
</ipxact:physicalPort>
```

포트 자체는 unpacked array + vector다 (`mst_HSEL` array `2:0`, vector `0:0` 등). `indices`는 배열 칸만 고르고, AWorldMagic `PortMapValidator::findErrorsInPhysicalPort`는 `partSelect`가 있으면 physical **left/right**도 유효한 식이어야 한다고 검사한다 ([PortMapValidator.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/Validators/Component/PortMapValidator.cpp) ~984–1018).

영향 버스: `mst0`–`mst2` (slave), `slv0`–`slv5` (master). 신호 13종 × 인터페이스 9개 ≈ 117 portMap. 로그의 오류 목록과 일치한다.

## 수정 방법 (고정)

각 AHB portMap의 `partSelect`에 **기존 `indices`를 유지한 채** wire vector 전체 `range`를 넣는다.

```xml
<ipxact:partSelect>
  <ipxact:range>
    <ipxact:left>31</ipxact:left>
    <ipxact:right>0</ipxact:right>
  </ipxact:range>
  <ipxact:indices>
    <ipxact:index>0</ipxact:index>
  </ipxact:indices>
</ipxact:partSelect>
```

포트별 left/right (컴포넌트 wire vector와 동일, 리터럴):

| physical port | left | right |
|---|---|---|
| `mst_*`/`slv_*` `HSEL`, `HWRITE`, `HMASTLOCK`, `HREADY`, `HREADYOUT`, `HRESP` | 0 | 0 |
| `HTRANS` | 1 | 0 |
| `HSIZE`, `HBURST` | 2 | 0 |
| `HPROT` | 3 | 0 |
| `HADDR`, `HWDATA`, `HRDATA` | 31 | 0 |

클록/리셋 busInterface(`HCLK`, `HRESETn`)는 partSelect가 없으므로 변경하지 않는다.

스크립트 또는 일괄 치환으로 XML만 고친다. AWorldMagic 앱/validator 코드는 이번 범위 밖이다.

## 검증

- 프로젝트 재오픈 또는 Global Library reload 후 `aignacio:ip:ahb3lite_interconnect:1.0`에 동일 physical left/right 오류가 사라지는지 확인
- `mst0`–`mst2`, `slv0`–`slv5` portMap에 `range`+`indices`가 함께 있는지 XML 스팟 체크
- design 연결·Verilator Make TestBench는 회귀 스모크만 (이번 변경은 component portMap 메타데이터)

## 비목표

- `apb_mux` 등 다른 배열 컴포넌트 (동일 증상이면 후속)
- AWorldMagic `PortMapValidator`의 indices-only 허용 여부 수정
- RTL / design interconnection 변경
