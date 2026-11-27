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

이 포트는 버스 세 개로 나눈다. AHB 신호의 busDef는 `asicland:if_ahb:ahb3lite:1.0`이다. vendor `asicland`, library `if_ahb`, name `ahb3lite`, version `1.0`. 방향이 있는 logical 포트는 absDef `asicland:if_ahb:ahb3lite_absdef:1.0`에 있고 presence는 `illegal`이다. 이 인터페이스의 abstraction은 그것을 extend한 `asicland:if_ahb:ahb3lite_rtl:all`이다. `busType`은 위 busDef다. ARM `amba.com` 버스를 참조하지 않는다.

인터페이스 이름은 `ahb`이고 role은 slave다. `onSlave` 방향이 아래 물리 방향과 같다. `onMaster`는 그 반대다. logical 이름과 물리 이름은 같다. `ahb3lite_rtl:all`의 presence는 required다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `HCLK` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0` | `ahb_bus_hclk` |
| `HRESETn` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0` | `ahb_bus_hresetn_hw` |
| `HSEL` | `asicland:if_ahb:ahb3lite_rtl:all` | `HSEL` |
| `HADDR` | `asicland:if_ahb:ahb3lite_rtl:all` | `HADDR` |
| `HWDATA` | `asicland:if_ahb:ahb3lite_rtl:all` | `HWDATA` |
| `HRDATA` | `asicland:if_ahb:ahb3lite_rtl:all` | `HRDATA` |
| `HWRITE` | `asicland:if_ahb:ahb3lite_rtl:all` | `HWRITE` |
| `HSIZE` | `asicland:if_ahb:ahb3lite_rtl:all` | `HSIZE` |
| `HBURST` | `asicland:if_ahb:ahb3lite_rtl:all` | `HBURST` |
| `HPROT` | `asicland:if_ahb:ahb3lite_rtl:all` | `HPROT` |
| `HTRANS` | `asicland:if_ahb:ahb3lite_rtl:all` | `HTRANS` |
| `HREADYOUT` | `asicland:if_ahb:ahb3lite_rtl:all` | `HREADYOUT` |
| `HREADY` | `asicland:if_ahb:ahb3lite_rtl:all` | `HREADY` |
| `HRESP` | `asicland:if_ahb:ahb3lite_rtl:all` | `HRESP` |

`HCLK`는 `asicland:if_clock:ahb_bus:1.0`의 `ahb_bus_hclk`에 연결한다. 이 absDef의 required logical은 그 포트뿐이다. `HRESETn`은 `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_hw`에 연결한다. active-low는 이 인터페이스 description에 적는다. 같은 absDef의 `ahb_bus_hresetn_sw`는 required이지만 이 모듈에 핀이 없으므로 portMap에 넣지 않는다.

`HADDR`의 물리 폭은 `HADDR_SIZE`, `HWDATA`와 `HRDATA`의 물리 폭은 `HDATA_SIZE`다. 기본값은 32다. absDef logical 폭도 32다.

`ahb3lite_rtl:all`에는 `HMASTLOCK`이 required로 있다. 이 모듈에는 그 핀이 없으므로 portMap에서만 뺀다. 핀을 추가하지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/ahb_dummy.sv` | 이 모듈 |
