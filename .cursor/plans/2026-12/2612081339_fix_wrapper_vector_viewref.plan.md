---
name: Fix wrapper vector viewRef
overview: ri5cy_ahb_wrapper의 제로폭 포트 vector left(PARAM-1→음수)를 App이 허용하는 비음수 범위로 바꾸고, designcfg의 빈 viewRef를 자식 컴포넌트 rtl view로 채운다.
todos:
  - id: fix-vector-bounds
    content: ri5cy_ahb_wrapper·riscv_core의 ext_perf_counters_i/apu_master_type_o vector를 0:0으로 변경
    status: completed
  - id: fix-designcfg-viewref
    content: ri5cy_ahb_wrapper.designcfg 다섯 viewConfiguration에 viewRef=rtl 설정
    status: completed
isProject: false
---

# ri5cy_ahb_wrapper vector / designcfg viewRef 수정

- **Created**: 2026-12-08 13:39
- **Last Modified**: 2026-12-08 13:39

## Summary

두 종류 오류를 RVM IP-XACT만 고친다.

1. `N_EXT_PERF_COUNTERS-1` / `WAPUTYPE-1` → 기본값 0일 때 left=-1 → PortValidator가 거부
2. `ri5cy_ahb_wrapper.designcfg`의 `viewRef=""` → Invalid view reference

## 원인

### 1. vector left

[PortValidator.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/Validators/Component/PortValidator.cpp) `portBoundIsValid`는 파싱 결과가 **>= 0** 이어야 한다. 파라미터 기본값이 0이면 `0-1 = -1`이라 실패한다.

대상: [ri5cy_ahb_wrapper.1.0.xml](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.1.0.xml)

- `ext_perf_counters_i`: left `N_EXT_PERF_COUNTERS-1`
- `apu_master_type_o`: left `WAPUTYPE-1`

문서/RTL은 폭 0 포트(`[N-1:0]`)를 유지한다. App IP-XACT 검증은 음수 left를 허용하지 않으므로, **IP-XACT 메타데이터만** left/right를 `0`/`0`으로 둔다. 업스트림 RTL [`rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv`](rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv)와 파라미터 기본값 0은 변경하지 않는다.

같은 식이 [riscv_core.1.0.xml](rvm_awm/library/aignacio/ip/riscv_core/1.0/riscv_core.1.0.xml)에도 있으므로, 같은 두 포트도 함께 `0`/`0`으로 맞춘다 (다음에 같은 ERROR가 나지 않게).

### 2. empty viewRef

[ri5cy_ahb_wrapper.designcfg.1.0.xml](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.designcfg.1.0.xml)의 다섯 `viewConfiguration`이 모두 `viewRef=""`이다. 자식 컴포넌트 view 이름은 모두 `rtl`이다.

| instance | component | view |
|---|---|---|
| `riscv_core_i` | `aignacio:ip:riscv_core:1.0` | `rtl` |
| `instr_ahb`, `data_ahb` | `aignacio:ip:ri5cy_to_ahb:1.0` | `rtl` |
| `ahb_instr_filter`, `ahb_data_filter` | `aignacio:ip:filter_oor:1.0` | `rtl` |

## 수정 (고정)

1. **`ri5cy_ahb_wrapper.1.0.xml`**  
   - `ext_perf_counters_i`, `apu_master_type_o`의 vector left/right → `0` / `0`  
   - 포트·portMap·파라미터는 유지

2. **`riscv_core.1.0.xml`**  
   - 동일 두 포트 vector left/right → `0` / `0`

3. **`ri5cy_ahb_wrapper.designcfg.1.0.xml`**  
   - 다섯 곳 모두 `<ipxact:view viewRef="rtl"/>`

## 비목표

- `rvm_design` RTL/`riscv_soc.sv` 변경 없음
- `riscv_soc.designcfg`의 빈 viewRef (이번 로그에 없음)
- AWorldMagic PortValidator 변경 없음

## 검증

- Project Design 재검증 시 위 7개 ERROR 소멸
- `viewRef="rtl"` 다섯 인스턴스, 두 포트 left/right가 `0`인지 XML 확인
