# `dmi_jtag`

flat component. VLNV `aignacio:ip:dmi_jtag:1.0`. `chip` `riscv_soc` 인스턴스 `i_dmi_jtag`.

파라미터 `IdcodeValue` 기본값 `32'h00000001`. design이 넘기는 값은 `` `JTAG_DECODE_ID ``다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk_i` | in | 1 |
| `rst_ni` | in | 1 |
| `testmode_i` | in | 1 |
| `dmi_rst_no` | out | 1 |
| `dmi_req_o` | out | `dm::dmi_req_t`, 41 |
| `dmi_req_valid_o` | out | 1 |
| `dmi_req_ready_i` | in | 1 |
| `dmi_resp_i` | in | `dm::dmi_resp_t`, 34 |
| `dmi_resp_ready_o` | out | 1 |
| `dmi_resp_valid_i` | in | 1 |
| `tck_i` | in | 1 |
| `tms_i` | in | 1 |
| `trst_ni` | in | 1 |
| `td_i` | in | 1 |
| `td_o` | out | 1 |
| `tdo_oe_o` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. `jtag_in`은 `wire_mosi_bit32` slave다. `tdo`는 `wire_mosi_bit1`의 `bit0` master다. `dmi`는 `dmi_link` master다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk_i` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `rst_ni` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `tck_i` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit0` |
| `tms_i` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit1` |
| `td_i` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit2` |
| `trst_ni` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit32:1.0` | `bit3` |
| `td_o` | `asicland:if_wire:wire_mosi:1.0` / `asicland:if_wire:wire_mosi_bit1:1.0` | `bit0` |
| `dmi_req_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req` |
| `dmi_req_valid_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req_valid` |
| `dmi_req_ready_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `req_ready` |
| `dmi_resp_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp` |
| `dmi_resp_valid_i` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp_valid` |
| `dmi_resp_ready_o` | `aignacio:if_wire:dmi:1.0` / `aignacio:if_wire:dmi_link:1.0` | `resp_ready` |

`rst_ni`는 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `wire_mosi_bit32`의 `bit4`부터 `bit31`도 핀이 없으므로 portMap에서 뺀다. `testmode_i`, `dmi_rst_no`, `tdo_oe_o`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/riscv-dbg/src/dmi_jtag.sv` | 이 모듈 |
| `ips/riscv-dbg/src/dmi_jtag_tap.sv` | `i_dmi_jtag_tap` |
| `ips/riscv-dbg/src/dmi_cdc.sv` | `i_dmi_cdc` |
| `ips/riscv-dbg/src/dm_pkg.sv` | include. `dm::dmi_req_t`, `dm::dmi_resp_t` |
