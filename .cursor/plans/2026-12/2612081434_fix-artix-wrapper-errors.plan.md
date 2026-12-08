---
name: Fix artix wrapper errors
overview: aignacio:system:artix_wrapper:1.0의 clk_sys를 clk만 있는 absDef로 바꾸고, designcfg의 riscv view 참조를 AWorldMagic이 읽는 viewRef 형식으로 고친다.
todos:
  - id: fix-clk-sys-abs
    content: artix_wrapper clk_sys abstraction을 asicland:if_clock:wire_1ch:clk로 바꾸고 description을 갱신
    status: completed
  - id: fix-designcfg-viewref
    content: designcfg riscv view를 viewRef=hierarchy로 두고 USE_SAME_CLOCK_CORE_PERIPH=0을 view 안으로 옮김
    status: completed
  - id: update-convert-rule
    content: artix_wrapper.md의 clk_sys 버스와 clk_en 설명을 wire_1ch:clk에 맞춤
    status: completed
isProject: false
---

# artix_wrapper clk_en / viewRef 수정

- **Created**: 2026-12-08 14:34
- **Last Modified**: 2026-12-08 14:34

## Summary

로그 3줄은 원인 2개다.

1. `clk_sys`가 `asicland:if_clock:wire_1ch:1.0`을 쓰는데 logical `clk_en`(presence required)이 portMap에 없다. Validator와 ProjectDesign이 같은 조건을 각각 보고한다.
2. `aignacio:system:artix_wrapper.designcfg:1.0`의 `riscv` view 참조가 빈 문자열이다. 자식 `aignacio:chip:riscv_soc:1.0`의 view 이름은 `hierarchy`인데, 리더가 읽는 속성이 비어 있다.

## 원인

### clk_en

[artix_wrapper.1.0.xml](rvm_awm/designs/aignacio/system/artix_wrapper/1.0/artix_wrapper.1.0.xml)의 `clk_sys`는 slave이고 `clk`만 `clk_sys` 핀에 매핑한다. `clk_en`은 MMCM 입력에 해당하는 핀이 없다.

`asicland:if_clock:wire_1ch:1.0`의 slave `clk_en` presence는 required다. [AbstractionTypeValidator.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/Validators/Component/AbstractionTypeValidator.cpp)는 required logical이 portMap에 없으면 이번 ERROR를 낸다.

클록만 있는 인터페이스용 absDef가 이미 있다. `asicland:if_clock:wire_1ch:clk`는 `wire_1ch:1.0`을 extend하고 `clk_en` presence를 illegal로 둔다. `aignacio:ip:riscv_core:1.0`의 `clk`가 이 absDef를 쓴다. `clk_sys`는 design interconnection이 아니다. `mmcm`은 component가 아니라서 클록은 계층 버스로 내려가지 않는다.

`logicalTieOff`로 `1'h1`을 넣는 방식은 쓰지 않는다. RTL 이 핀에 enable이 없고, illegal absDef가 그 경우를 위해 있다.

### view reference ''

[artix_wrapper.designcfg.1.0.xml](rvm_awm/designs/aignacio/system/artix_wrapper/1.0/artix_wrapper.designcfg.1.0.xml)은 다음처럼 되어 있다.

```xml
<ipxact:instanceName>riscv</ipxact:instanceName>
<ipxact:viewName>hierarchy</ipxact:viewName>
<ipxact:configurableElementValues>...</ipxact:configurableElementValues>
```

[DesignConfigurationReader.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/IPXACTModels/designConfiguration/DesignConfigurationReader.cpp)는 `ipxact:view`의 `viewRef` 속성만 view 참조로 읽는다. `ipxact:viewName`은 무시되므로 `getViewReference()`가 빈 문자열이고, [ViewConfigurationValidator.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/Validators/designConfiguration/ViewConfigurationValidator.cpp)가 `Invalid view reference ''`를 낸다.

configurable 값도 `ipxact:view`의 자식일 때만 읽힌다. 지금은 형제이므로 `USE_SAME_CLOCK_CORE_PERIPH=0`도 로드되지 않는다. 인스턴스 `riscv`의 component는 `aignacio:chip:riscv_soc:1.0`이고, 그 view 이름은 `hierarchy`다.

이미 맞는 예: [ri5cy_ahb_wrapper.designcfg.1.0.xml](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.designcfg.1.0.xml), [riscv_soc.designcfg.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.designcfg.1.0.xml).

## 수정

1. [artix_wrapper.1.0.xml](rvm_awm/designs/aignacio/system/artix_wrapper/1.0/artix_wrapper.1.0.xml)
   - `clk_sys`의 `abstractionRef` version을 `1.0`에서 `clk`로 변경 (`asicland:if_clock:wire_1ch:clk`)
   - `busType` `asicland:if_clock:clock:1.0`과 `clk` → `clk_sys` portMap은 유지
   - description을 `clk_en`이 illegal인 absDef를 쓴다는 내용으로 바꿈

2. [artix_wrapper.designcfg.1.0.xml](rvm_awm/designs/aignacio/system/artix_wrapper/1.0/artix_wrapper.designcfg.1.0.xml)의 `riscv` viewConfiguration을 다음 형태로 바꿈

```xml
<ipxact:instanceName>riscv</ipxact:instanceName>
<ipxact:view viewRef="hierarchy">
    <ipxact:configurableElementValues>
        <ipxact:configurableElementValue referenceId="USE_SAME_CLOCK_CORE_PERIPH">0</ipxact:configurableElementValue>
    </ipxact:configurableElementValues>
</ipxact:view>
```

3. [artix_wrapper.md](doc/IP-XACT-Convert-Rule/design/system/artix_wrapper.md)
   - `clk_sys` 버스 칸을 `asicland:if_clock:wire_1ch:clk`로 고침
   - "`clk_en`은 required지만 portMap에서 뺀다" 문장을, enable 핀이 없어 `wire_1ch:clk`를 쓰고 `clk_en`은 illegal이라는 문장으로 바꿈

## 비목표

- `asicland:if_clock:wire_1ch:1.0` absDef 자체는 변경하지 않음
- `rvm_design` RTL, `mmcm` component화, design interconnection 추가 없음
- `aignacio:chip:riscv_soc:1.0`의 `core_clk`/`periph_clk` tie-off는 유지
- AWorldMagic 리더/검증기 수정 없음

## 검증

- `clk_sys` abstraction version이 `clk`이고 portMap은 `clk` 하나인지 확인
- designcfg에 `viewRef="hierarchy"`가 있고, `USE_SAME_CLOCK_CORE_PERIPH`가 `ipxact:view` 안에 있는지 확인
- AWorldMagic에서 `aignacio:system:artix_wrapper:1.0` Project Design을 다시 검증하면 위 3개 ERROR가 사라져야 함
