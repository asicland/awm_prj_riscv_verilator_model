# `rstgen`

flat component. VLNV `aignacio:ip:rstgen:1.0`. `chip` `riscv_soc` 인스턴스 `i_rstgen_main`.

파라미터는 없다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk_i` | in | 1 |
| `rst_ni` | in | 1 |
| `test_mode_i` | in | 1 |
| `rst_no` | out | 1 |
| `init_no` | out | 1 |

## IP-XACT 버스

클록과 리셋만 버스다. 둘 다 slave다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk_i` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:system:sync_clk0` | `system_00_sync_clk` |
| `rst_ni` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |

`rst_ni`는 active-low다. polarity는 리셋 인터페이스 description에 적는다. `rst`는 `asicland:if_reset:ahb_bus:hw`다. `ahb_bus_hresetn_sw`는 illegal이고 portMap에 없다. `test_mode_i`, `rst_no`, `init_no`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `ips/fpnew` 아래 사본은 넣지 않는다.

| 파일 | 역할 |
|---|---|
| `ips/common_cells/src/rstgen.sv` | 이 모듈 |
| `ips/common_cells/src/rstgen_bypass.sv` | `i_rstgen_bypass` |
