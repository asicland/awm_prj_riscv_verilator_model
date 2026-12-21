# `ahb_ri5cy_rom`

flat component. VLNV `aignacio:ip:ahb_ri5cy_rom:1.0`. `chip` `riscv_soc` 인스턴스 `ahb_riscv_rom`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `AHB_ADDR_WIDTH` | 32 | `` `AHB_HADDR_SIZE `` |
| `AHB_DATA_WIDTH` | 32 | `` `AHB_HDATA_SIZE `` |
| `JTAG_BOOT` | 0 | `` `JTAG_BOOT ``, Makefile 기본 0 |

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk` | in | 1 |
| `rstn` | in | 1 |
| `hsel_i` | in | 1 |
| `haddr_i` | in | `AHB_ADDR_WIDTH` |
| `hwdata_i` | in | `AHB_DATA_WIDTH` |
| `hwrite_i` | in | 1 |
| `hsize_i` | in | 3 |
| `hburst_i` | in | 3 |
| `hprot_i` | in | 4 |
| `htrans_i` | in | 2 |
| `hmastlock_i` | in | 1 |
| `hready_i` | in | 1 |
| `hrdata_o` | out | `AHB_DATA_WIDTH` |
| `hreadyout_o` | out | 1 |
| `hresp_o` | out | 1 |

## IP-XACT 버스

클록과 리셋은 slave다. AHB 인터페이스 이름은 `ahb`이고 role은 slave다. abstraction은 `asicland:if_ahb:ahb3lite:a0`이다. `onSlave` 방향이 물리 방향과 같다. 그 logical presence는 required다. `HADDR`와 `HWDATA`/`HRDATA`의 logical 폭은 32다. 물리 폭은 `AHB_ADDR_WIDTH`, `AHB_DATA_WIDTH`다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:ahb_bus_hclk0` | `cpu_00_ahb_bus_hclk` |
| `rstn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `hsel_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSEL` |
| `haddr_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HADDR` |
| `hwdata_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWDATA` |
| `hrdata_o` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRDATA` |
| `hwrite_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWRITE` |
| `hsize_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSIZE` |
| `hburst_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HBURST` |
| `hprot_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HPROT` |
| `htrans_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HTRANS` |
| `hmastlock_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HMASTLOCK` |
| `hready_i` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADY` |
| `hreadyout_o` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADYOUT` |
| `hresp_o` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRESP` |

`rstn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `rst`는 `asicland:if_reset:ahb_bus:hw`다. `ahb_bus_hresetn_sw`는 illegal이고 portMap에 없다. `HMASTLOCK`은 `asicland:if_ahb:ahb3lite:a0`에 있다. memory map `mem`의 address block `window` range는 `'h10000`이다. `addressUnitBits`는 8이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/ahb_ri5cy_rom.sv` | 이 모듈 |
