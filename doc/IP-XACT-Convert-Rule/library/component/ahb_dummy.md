# `ahb_dummy`

flat component. VLNV `aignacio:ip:ahb_dummy:1.0`. `chip` `riscv_soc` 인스턴스 `printf_verilator`.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `HADDR_SIZE` | 32 | `` `AHB_HADDR_SIZE `` |
| `HDATA_SIZE` | 32 | `` `AHB_HDATA_SIZE `` |

`HMASTLOCK` 포트는 없다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `HRESETn` | in | 1 |
| `HCLK` | in | 1 |
| `HSEL` | in | 1 |
| `HADDR` | in | `HADDR_SIZE` |
| `HWDATA` | in | `HDATA_SIZE` |
| `HRDATA` | out | `HDATA_SIZE` |
| `HWRITE` | in | 1 |
| `HSIZE` | in | 3 |
| `HBURST` | in | 3 |
| `HPROT` | in | 4 |
| `HTRANS` | in | 2 |
| `HREADYOUT` | out | 1 |
| `HREADY` | in | 1 |
| `HRESP` | out | 1 |

## IP-XACT 버스

이 포트는 버스 세 개로 나눈다. AHB 신호의 busDef는 `asicland:if_ahb:ahb:1.0`이다. 부모 absDef `asicland:if_ahb:absdef_ip:0` 등의 logical presence는 `illegal`이다. 이 인터페이스의 abstraction은 `asicland:if_ahb:absdef_last:1.0`을 extend한 `asicland:if_ahb:ahb3lite:a0`이다. `busType`은 위 busDef다. ARM `amba.com` 버스를 참조하지 않는다.

인터페이스 이름은 `ahb`이고 role은 slave다. `onSlave` 방향이 아래 물리 방향과 같다. `onMaster`는 그 반대다. logical 이름은 `ahb3lite_00_*`다. `ahb3lite:a0`의 나열된 logical presence는 required다. `HMASTLOCK` 핀이 없으므로 portMap에서 뺀다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:cpu:ahb_bus_hclk0` | `cpu_00_ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:hw` | `ahb_bus_hresetn_hw` |
| `HSEL` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSEL` |
| `HADDR` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HADDR` |
| `HWDATA` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWDATA` |
| `HRDATA` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRDATA` |
| `HWRITE` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HWRITE` |
| `HSIZE` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HSIZE` |
| `HBURST` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HBURST` |
| `HPROT` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HPROT` |
| `HTRANS` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HTRANS` |
| `HREADYOUT` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADYOUT` |
| `HREADY` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HREADY` |
| `HRESP` | `asicland:if_ahb:ahb:1.0` / `asicland:if_ahb:ahb3lite:a0` | `ahb3lite_00_HRESP` |

`HCLK`는 `asicland:if_clock:cpu:ahb_bus_hclk0`의 `cpu_00_ahb_bus_hclk`에 연결한다. 이 absDef의 required logical은 그 포트뿐이다. `HRESETn`은 `asicland:if_reset:ahb_bus:hw`의 `ahb_bus_hresetn_hw`에 연결한다. active-low는 이 인터페이스 description에 적는다. `ahb_bus_hresetn_sw`는 illegal이고 portMap에 없다. memory map `mem`의 address block `window` range는 `'h10000`이다. `addressUnitBits`는 8이다.

`HADDR`의 물리 폭은 `HADDR_SIZE`, `HWDATA`와 `HRDATA`의 물리 폭은 `HDATA_SIZE`다. 기본값은 32다. absDef logical 폭도 32다.

`ahb`는 `asicland:if_ahb:ahb3lite:a0`이다. `HMASTLOCK` 핀이 없으므로 portMap에서 뺀다. 핀을 추가하지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/ahb_dummy.sv` | 이 모듈 |
