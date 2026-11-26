# 2026-11-26 작업 기록

## 20:17 — RI5CY AHB platform을 계층 design으로 전환

- 커밋: `18dd604b9c11` — 2026-11-26 20:17 — Add a hierarchical design for the RI5CY AHB platform
- `aignacio:platform:ri5cy_ahb_wrapper:1.0`을 hierarchy view로 바꾸고 design과 designConfig를 추가했다. `aignacio:ip:riscv_core:1.0`과 `aignacio:ip:filter_oor:1.0`을 만들고, 클록·리셋·RI5CY 메모리는 interconnection으로, AHB `HSEL`은 `filter_oor`를 거치는 ad-hoc로 연결했다.
- `aignacio:chip:riscv_soc.designcfg:1.0`의 `riscv_cpu` view를 `hierarchy`로 바꿨다. 변환 규칙 문서도 같은 구조로 맞췄다. upstream `rvm_design` RTL은 바꾸지 않았다.
