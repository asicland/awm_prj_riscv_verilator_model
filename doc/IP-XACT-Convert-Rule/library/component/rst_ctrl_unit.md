# `rst_ctrl_unit`

flat component. VLNV `aignacio:ip:rst_ctrl_unit:1.0`. `chip` `riscv_soc` 인스턴스 `rst_ctrl`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `PADDR_SIZE` | 32 | `` `APB_PADDR_SIZE `` |
| `PDATA_SIZE` | 32 | `` `APB_PDATA_SIZE `` |
| `DEFAULT_BOOT_ADDR` | `32'h1A00_0000` | `32'h1A00_0000` |
| `IP_ID` | 0 | 0. `parameterId` `IP_ID`, `resolve` `user`, `type` `longint` |

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `PCLK` | in | 1 |
| `RESETn` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PADDR` | in | `PADDR_SIZE` |
| `PWDATA` | in | `PDATA_SIZE` |
| `PWRITE` | in | 1 |
| `PRDATA` | out | `PDATA_SIZE` |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `rst_addr_o` | out | 32 |

## IP-XACT 버스

클록과 리셋은 slave다. APB는 busDef `asicland:if_apb:apb:1.0`이다. `if_apb_w`는 `absDef aignacio:riscv_soc:ahb_to_apb:if_apb_w` slave이고 `PWRITE`/`PWDATA`/`PENABLE`/`PADDR`를 `apb3_00_PWRITE`/`apb3_00_PWDATA`/`apb3_00_PENABLE`/`apb3_00_PADDR`에 매핑한다. `if_apb_r`는 `absDef aignacio:riscv_soc:apb_bus:if_apb_r` slave이고 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`를 `apb3_00_PSEL`/`apb3_00_PRDATA`/`apb3_00_PREADY`/`apb3_00_PSLVERR`에 매핑한다. `IP_ID == n` 다중 매핑은 쓰지 않는다. `PPROT`와 `PSTRB`는 이 인터페이스에 없다. `PADDR` 물리 폭은 32이고 logical 폭은 32다. `memoryMapRef` `mem`은 `if_apb_w`에 둔다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `PCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `RESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PADDR` |
| `PWDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWDATA` |
| `PWRITE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWRITE` |
| `PSEL` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL` |
| `PENABLE` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PENABLE` |
| `PRDATA` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PRDATA` |
| `PREADY` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PREADY` |
| `PSLVERR` | `asicland:if_apb:apb:1.0` / `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSLVERR` |

`RESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다. `rst_addr_o`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/rst_ctrl_unit.sv` | 이 모듈 |
