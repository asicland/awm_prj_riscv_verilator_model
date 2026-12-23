# `ahb3lite_interconnect`

flat component. VLNV `aignacio:ip:ahb3lite_interconnect:1.0`. `chip` `riscv_soc` 인스턴스 `ahb_interconnect`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `HADDR_SIZE` | 32 | `` `AHB_HADDR_SIZE `` |
| `HDATA_SIZE` | 32 | `` `AHB_HDATA_SIZE `` |
| `MASTERS` | 3 | `` `AHB_MASTERS_NUM ``, 3 |
| `SLAVES` | 8 | `` `AHB_SLAVES_NUM ``, 6 |
| `SLAVE_MASK` | 전 비트 1 | RTL이 넘기지 않는다. 기본값 |

배열 포트의 칸 수는 `MASTERS` 또는 `SLAVES`다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HRESETn` | in | 1 |
| `HCLK` | in | 1 |
| `mst_priority` | in | `$clog2(MASTERS-1)+1` × `MASTERS` |
| `mst_HSEL` | in | 1 × `MASTERS` |
| `mst_HADDR` | in | `HADDR_SIZE` × `MASTERS` |
| `mst_HWDATA` | in | `HDATA_SIZE` × `MASTERS` |
| `mst_HRDATA` | out | `HDATA_SIZE` × `MASTERS` |
| `mst_HWRITE` | in | 1 × `MASTERS` |
| `mst_HSIZE` | in | 3 × `MASTERS` |
| `mst_HBURST` | in | 3 × `MASTERS` |
| `mst_HPROT` | in | 4 × `MASTERS` |
| `mst_HTRANS` | in | 2 × `MASTERS` |
| `mst_HMASTLOCK` | in | 1 × `MASTERS` |
| `mst_HREADYOUT` | out | 1 × `MASTERS` |
| `mst_HREADY` | in | 1 × `MASTERS` |
| `mst_HRESP` | out | 1 × `MASTERS` |
| `slv_addr_mask` | in | `HADDR_SIZE` × `SLAVES` |
| `slv_addr_base` | in | `HADDR_SIZE` × `SLAVES` |
| `slv_HSEL` | out | 1 × `SLAVES` |
| `slv_HADDR` | out | `HADDR_SIZE` × `SLAVES` |
| `slv_HWDATA` | out | `HDATA_SIZE` × `SLAVES` |
| `slv_HRDATA` | in | `HDATA_SIZE` × `SLAVES` |
| `slv_HWRITE` | out | 1 × `SLAVES` |
| `slv_HSIZE` | out | 3 × `SLAVES` |
| `slv_HBURST` | out | 3 × `SLAVES` |
| `slv_HPROT` | out | 4 × `SLAVES` |
| `slv_HTRANS` | out | 2 × `SLAVES` |
| `slv_HMASTLOCK` | out | 1 × `SLAVES` |
| `slv_HREADYOUT` | out | 1 × `SLAVES` |
| `slv_HREADY` | in | 1 × `SLAVES` |
| `slv_HRESP` | in | 1 × `SLAVES` |

`mst_*`는 AHB slave 인터페이스, `slv_*`는 AHB master 인터페이스다.

## IP-XACT 버스

클록과 리셋은 slave다. `mst0`, `mst1`, `mst2`는 AHB slave다. `slv0`부터 `slv5`는 AHB master다. 배열 칸 `n`의 물리 포트가 그 인터페이스의 portMap이다. abstraction은 `asicland:if_ahb:ahb3lite:a0`이다. 그 logical presence는 required다. `HADDR`와 데이터 logical 폭은 32다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:ahb_bus_hclk0` | `cpu_00_ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `mst_HSEL[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSEL` |
| `mst_HADDR[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HADDR` |
| `mst_HWDATA[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWDATA` |
| `mst_HRDATA[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRDATA` |
| `mst_HWRITE[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWRITE` |
| `mst_HSIZE[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSIZE` |
| `mst_HBURST[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HBURST` |
| `mst_HPROT[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HPROT` |
| `mst_HTRANS[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HTRANS` |
| `mst_HMASTLOCK[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HMASTLOCK` |
| `mst_HREADYOUT[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADYOUT` |
| `mst_HREADY[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADY` |
| `mst_HRESP[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRESP` |
| `slv_HSEL[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSEL` |
| `slv_HADDR[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HADDR` |
| `slv_HWDATA[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWDATA` |
| `slv_HRDATA[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRDATA` |
| `slv_HWRITE[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWRITE` |
| `slv_HSIZE[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSIZE` |
| `slv_HBURST[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HBURST` |
| `slv_HPROT[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HPROT` |
| `slv_HTRANS[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HTRANS` |
| `slv_HMASTLOCK[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HMASTLOCK` |
| `slv_HREADYOUT[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADYOUT` |
| `slv_HREADY[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADY` |
| `slv_HRESP[n]` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRESP` |

`mst_*`의 `n`은 0, 1, 2다. `slv_*`의 `n`은 0부터 5다. `HRESETn`은 active-low다. polarity는 리셋 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 `asicland:if_reset:ahb_bus:hw`에서 illegal이고 portMap에 넣지 않는다. `HADDR`, `HWDATA`, `HRDATA`, `HSIZE`, `HBURST`, `HPROT`, `HTRANS`의 logical range와 physical range는 같다. 1비트 신호는 physical `0:0`만 둔다. `mst_priority`, `slv_addr_base`, `slv_addr_mask`는 ad-hoc이다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. `bench/`는 넣지 않는다.

| 파일 | 역할 |
|---|---|
| `ips/ahb3lite_interconnect/rtl/verilog/ahb3lite_interconnect.sv` | 이 모듈 |
| `ips/ahb3lite_interconnect/rtl/verilog/ahb3lite_interconnect_master_port.sv` | master port |
| `ips/ahb3lite_interconnect/rtl/verilog/ahb3lite_interconnect_slave_port.sv` | slave port |
| `ips/ahb3lite_pkg/rtl/verilog/ahb3lite_pkg.sv` | import `ahb3lite_pkg` |
