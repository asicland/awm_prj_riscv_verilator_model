---
name: fix soc mask tied
overview: aignacio:chip:riscv_soc.design:1.0의 주소 마스크 tied value 11개를, 32비트 패턴은 같고 AdHocConnectionValidator의 signed 32-bit toInt()를 통과하는 식으로 바꿉니다.
todos:
  - id: replace-mask-tied
    content: riscv_soc.design.1.0.xml의 마스크 tiedValue 11개를 32'h0-32'h10000 / 32'h0-32'h100000으로 바꾼다
    status: completed
  - id: verify-tied-xml
    content: 11개 대상만 바뀌었고 베이스·priority tied value는 유지됐는지 확인한다
    status: completed
isProject: false
---

# riscv_soc.design 마스크 tied value 수정

- **Created**: 2026-12-08 13:45
- **Last Modified**: 2026-12-08 13:45

## Summary

`aignacio:chip:riscv_soc.design:1.0`의 ad hoc 마스크 11개만 고친다. AWorldMagic 검증기는 바꾸지 않는다.

## 원인

[AdHocConnectionValidator.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/Validators/Design/AdHocConnectionValidator.cpp) `hasValidTiedValue`는 `parseExpression()` 결과를 `QString::toInt()`(signed 32-bit, 최대 2147483647)로 본다. `default` / `open`만 예외다.

[SystemVerilogExpressionParser.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_qt/KactusAPI/SystemVerilogExpressionParser.cpp) `parseConstant`는 `32'hFFFF0000`을 64-bit로 풀어 `"4294901760"`을 만든다. 이 십진값은 `toInt()`에 들어가지 않는다.

실패하는 값만 MSB가 1이다.

- `32'hFFFF0000` = 4294901760 — `slv_addr_mask_0` `slv_addr_mask_1` `slv_addr_mask_2`, `apb_slv_mask_0`..`apb_slv_mask_4`
- `32'hFFF00000` = 4293918720 — `slv_addr_mask_3` `slv_addr_mask_4` `slv_addr_mask_5`

같은 파일의 `32'h1A000000`, `32'h40000000` 같은 베이스는 2147483647 이하라 통과한다. `mst_priority`의 `1`도 통과한다.

RTL 마스크는 [config_soc.v](rvm_design/tb/inc/config_soc.v) 구간의 `~(end-base)`와 같다. 64KB 창은 `32'hFFFF0000`, 1MB 창은 `32'hFFF00000`. 포트는 [ahb3lite_interconnect.1.0.xml](rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml) `slv_addr_mask`와 [apb_mux.1.0.xml](rvm_awm/library/aignacio/ip/apb_mux/1.0/apb_mux.1.0.xml) `slv_mask` 모두 `[31:0]`이다.

`32'shFFFF0000`은 파서가 `s`를 버리고 같은 양수 십진으로 풀므로 통과하지 않는다.

## 수정 (고정)

대상은 [riscv_soc.design.1.0.xml](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)의 `ipxact:tiedValue`뿐이다. 연결 이름, `partSelect` index, 다른 tied value는 유지한다.

정렬된 2의 거듭제곱 창에서 `mask = -size`이고, 32비트 감산 `32'h0-size`의 비트는 기존 마스크와 같다. 파서의 뺄셈 결과는 `-65536` / `-1048576`이라 `toInt()`를 통과한다. HDL 생성은 tied value 원문을 그대로 쓰므로, 생성 assign도 같은 32비트 감산이다.

- `32'hFFFF0000` 8곳 → `32'h0-32'h10000` (`slv_addr_mask_0`..`2`, `apb_slv_mask_0`..`4`)
- `32'hFFF00000` 3곳 → `32'h0-32'h100000` (`slv_addr_mask_3`..`5`)

## 비목표

- AWorldMagic `AdHocConnectionValidator` 변경 없음
- `rvm_design` RTL / `config_soc.v` 변경 없음
- 베이스 주소, `mst_priority`, `0`/`1` tied value 변경 없음

## 검증

- 위 11개 `tiedValue`만 바뀌었는지 XML 확인
- Project Design 재검증 시 해당 11개 ERROR 소멸
