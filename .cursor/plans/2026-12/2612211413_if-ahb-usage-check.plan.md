---
name: if_ahb 사용처 점검
overview: if_ahb 라이브러리는 매뉴얼과 이미 일치하므로 유지하고, 컴포넌트·design의 AHB 사용처에서 빠진 debug HSEL 연결과 중복된 wrapper HSEL interconnection을 고친다.
todos:
  - id: keep-if-ahb-lib
    content: rvm_awm/library/asicland/if_ahb 133개 VLNV는 매뉴얼과 일치하므로 XML을 변경하지 않는다
    status: completed
  - id: connect-debug-hsel
    content: design aignacio:chip:riscv_soc.design:1.0 interconnection ahb_m2에 debug_unit_ahb_master.hsel을 추가한다
    status: completed
  - id: remove-dup-wrapper-hsel
    content: design aignacio:platform:ri5cy_ahb_wrapper.design:1.0에서 hsel_o 중복 interconnection과 route를 삭제한다
    status: completed
  - id: sync-ahb-docs
    content: Convert-Rule 문서의 debug HSEL을 ahb_m2 연결에 맞춘다
    status: completed
  - id: verify-ahb-usage
    content: AHB interconnection·portMap·XML well-formed를 다시 확인한다
    status: completed
isProject: false
---

# if_ahb 사용처 점검

- **Created**: 2026-12-21 14:13
- **Last Modified**: 2026-12-21 14:13

## Summary

[`if-ahb/overview.html`](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if-ahb\overview.html)와 하위 페이지를 [`rvm_awm/library/asicland/if_ahb`](rvm_awm/library/asicland/if_ahb)에 대조한 결과, busDef `asicland:if_ahb:ahb:1.0`, 상속 사슬, ahb3lite 56개·ahb5 72개 블록 absDef까지 133개 VLNV가 이미 맞다. 라이브러리 XML은 다시 쓰지 않는다.

사용처 21개 AHB busInterface는 busDef·absDef·논리 이름 `ahb3lite_00_*`가 맞다. `ahb_dummy`와 `ahb3lite_sram1rw`는 매뉴얼대로 `ahb3lite:a0`에서 `HMASTLOCK` portMap만 생략한다. SRAM `HADDR` 물리 폭 15는 RTL 폭이며 유지한다.

고칠 연결은 두 가지다.

- [`design aignacio:chip:riscv_soc.design:1.0`](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml)에서 `debug_unit_ahb_master.hsel`이 빠져 있다. RTL [`riscv_soc.sv`](rvm_design/tb/wrappers/riscv_soc.sv)는 `.hsel_o(ahb_master[2].HSEL)`이다.
- [`design aignacio:platform:ri5cy_ahb_wrapper.design:1.0`](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.design.1.0.xml)에서 `hsel_o`가 `ahb_instr_bus`/`ahb_data_bus`와 별도 interconnection에 중복되어 있다.

매뉴얼 근거: 같은 busDef이면 absDef가 달라도 interconnection할 수 있고, 이름이 같은 논리 포트끼리 이어진다. 일반 AHB3-Lite 연결은 `ahb3lite:a0`, 단일 신호는 `ahb3lite:HSEL0`을 쓴다.

```mermaid
flowchart LR
  dbgAhb["debug_unit_ahb_master.ahb<br/>intr_ahb"]
  dbgHsel["debug_unit_ahb_master.hsel<br/>ahb3lite:HSEL0"]
  mst2["ahb_interconnect.mst2<br/>ahb3lite:a0"]
  dbgAhb --> icM2["interconnection ahb_m2"]
  dbgHsel --> icM2
  icM2 --> mst2
```

## 구현

### 1. 라이브러리 유지

[`rvm_awm/library/asicland/if_ahb`](rvm_awm/library/asicland/if_ahb) XML은 변경하지 않는다. 프로젝트 absDef [`aignacio:if_ahb:ahb3lite_rtl:intr_ahb`](rvm_awm/library/aignacio/if_ahb/ahb3lite_rtl/intr_ahb/ahb3lite_rtl.absDef.intr_ahb.xml)도 유지한다. `busType`은 `asicland:if_ahb:ahb:1.0`, 부모는 `asicland:if_ahb:absdef_last:1.0`, `HSEL` 제외 12신호가 `required`다.

### 2. debug HSEL을 ahb_m2에 연결

[`riscv_soc.design.1.0.xml`](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.design.1.0.xml) interconnection `ahb_m2`에 `debug_unit_ahb_master.hsel`을 추가한다. 기존 `debug_unit_ahb_master.ahb`와 `ahb_interconnect.mst2`는 유지한다.

- `ahb`: `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` — `HSEL` 없음
- `hsel`: `asicland:if_ahb:ahb3lite:HSEL0` / `ahb3lite_00_HSEL`
- `mst2`: `asicland:if_ahb:ahb3lite:a0` — `ahb3lite_00_HSEL` 포함

같은 인스턴스의 `ahb`와 `hsel`을 한 interconnection에 넣는 방식은 wrapper `ahb_instr_bus`와 같다. `ahb_m2` route는 유지한다. 필요하면 `debug_unit_ahb_master`에 `hsel` portPosition을 넣는다.

### 3. wrapper 중복 HSEL interconnection 제거

[`ri5cy_ahb_wrapper.design.1.0.xml`](rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.design.1.0.xml)에서 아래를 삭제한다. `hsel_o`는 이미 `ahb_instr_bus`/`ahb_data_bus`에 있다.

- interconnection `ahb_instr_filter_hsel_o_to_ahb_instr`와 그 `kactus2:route`
- interconnection `ahb_data_filter_hsel_o_to_ahb_data`와 그 `kactus2:route`

`instr_hsel`/`data_hsel`은 변환기 `hsel`과 필터 `hsel_i` 연결이므로 유지한다.

### 4. Convert-Rule 문서

현재 문서는 debug `hsel`이 `ahb_m2`에 없다고 적혀 있다. 이번 연결에 맞춘다.

- [`doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md`](doc/IP-XACT-Convert-Rule/design/chip/riscv_soc.md)
- [`doc/IP-XACT-Convert-Rule/overview/06-design-connections.md`](doc/IP-XACT-Convert-Rule/overview/06-design-connections.md)
- wrapper 문서는 이미 `ahb_instr_bus`에 `hsel_o`가 있다고 하므로, 중복 interconnection이 문서에 없으면 그대로 둔다.

## 검증

- `ahb_m2`에 `debug_unit_ahb_master.ahb`, `debug_unit_ahb_master.hsel`, `ahb_interconnect.mst2`가 있는지 확인한다.
- wrapper에서 `hsel_o`가 `ahb_instr_bus`/`ahb_data_bus`에만 있는지 확인한다.
- AHB busInterface의 busDef/absDef/논리 이름이 유지되는지 다시 본다.
- XML well-formed를 확인한다. AWorldMagic GUI/Verilog generate는 이 환경에서 실행하지 못하면 그 사실만 남긴다.

## 범위 밖

- `rvm_awm/library/asicland/if_ahb` 재생성
- SRAM `HADDR` 물리 폭 변경
- APB/IRQ 중복 interconnection
- RTL / User Manual HTML 수정
- git commit
