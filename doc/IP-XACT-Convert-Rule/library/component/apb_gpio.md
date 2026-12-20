# `apb_gpio`

flat component. VLNV `aignacio:ip:apb_gpio:1.0`. `chip` `riscv_soc` 인스턴스 `gpio`.

파라미터 `APB_ADDR_WIDTH` 기본값 12. design 값은 `` `APB_ADDR_WIDTH ``, 16이다. 파라미터 `IP_ID`는 `parameterId` `IP_ID`, `resolve` `user`, `type` `longint`, 값 `0`이다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HCLK` | in | 1 |
| `HRESETn` | in | 1 |
| `dft_cg_enable_i` | in | 1 |
| `PADDR` | in | `APB_ADDR_WIDTH` |
| `PWDATA` | in | 32 |
| `PWRITE` | in | 1 |
| `PSEL` | in | 1 |
| `PENABLE` | in | 1 |
| `PRDATA` | out | 32 |
| `PREADY` | out | 1 |
| `PSLVERR` | out | 1 |
| `gpio_in` | in | 32 |
| `gpio_in_sync` | out | 32 |
| `gpio_out` | out | 32 |
| `gpio_dir` | out | 32 |
| `gpio_padcfg` | out | 32 × 6 |
| `interrupt` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. `decode`는 `asicland:if_apb:apb4_rtl:dec_r_0` slave이고 `PSEL`, `PRDATA`, `PREADY`, `PSLVERR`다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`다. `IP_ID`를 쓰지 않는다. 나머지 인덱스는 이 absDef에서 illegal이라 portMap에 넣지 않는다. `paddr`, `penable`, `pwrite`, `pwdata`는 포트별 `apb4_rtl` slave다. 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `PPROT`와 `PSTRB`는 이 인터페이스에 없다. `irq`는 `busDef asicland:if_irq:irq:1.0` / `absDef asicland:if_irq:gpio:a0`의 `gpio_00` master다. `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다. `memoryMapRef` `mem`은 `paddr`에 둔다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `PADDR` | `asicland:if_apb:apb4_rtl:paddr` | `PADDR_0`–`PADDR_9` |
| `PWDATA` | `asicland:if_apb:apb4_rtl:pwdata` | `PWDATA_0`–`PWDATA_9` |
| `PWRITE` | `asicland:if_apb:apb4_rtl:pwrite` | `PWRITE_0`–`PWRITE_9` |
| `PSEL` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_0` | `PSEL_0` |
| `PENABLE` | `asicland:if_apb:apb4_rtl:penable` | `PENABLE_0`–`PENABLE_9` |
| `PRDATA` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_0` | `PRDATA_0` |
| `PREADY` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_0` | `PREADY_0` |
| `PSLVERR` | `asicland:if_apb:apb4:1.0` / `asicland:if_apb:apb4_rtl:dec_r_0` | `PSLVERR_0` |
| `interrupt` | `asicland:if_irq:irq:1.0` / `asicland:if_irq:gpio:a0` | `gpio_00` |

`HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 `asicland:if_reset:ahb_bus:hw`에서 illegal이라 portMap에 넣지 않는다. `irq` portMap은 `gpio_00`만이다. 나머지 상속 포트는 `absDef asicland:if_irq:gpio:a0`에서 illegal이라 portMap에 넣지 않는다. `dft_cg_enable_i`, `gpio_in`, `gpio_in_sync`, `gpio_out`, `gpio_dir`, `gpio_padcfg`는 ad-hoc이다.

memory map `mem`의 address block `regs` range는 `'h10000`이고 `addressUnitBits`는 8이다. 레지스터 오프셋은 `'h00`부터 `'h44`까지 4바이트 간격이고 `size`는 32이다. 필드는 `DATA`, `bitOffset` 0, `bitWidth` 32이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/apb_gpio/rtl/apb_gpio.sv` | 이 모듈 |
