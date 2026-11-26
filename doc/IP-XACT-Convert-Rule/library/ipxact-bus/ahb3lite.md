# `asicland:if_ahb:ahb3lite:1.0`

`ahb_dummy` 물리 포트에서 이 버스에 넣을 신호다. 출처는 [ahb_dummy.md](../component/ahb_dummy.md)와 `rvm_design/ips/utils/ahb3lite_if.sv`다. ARM `amba.com` XML을 복사하지 않는다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_ahb` |
| name | `ahb3lite` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_ahb/ahb3lite/1.0/ahb3lite.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `true` |

방향이 있는 logical 포트는 absDef `asicland:if_ahb:ahb3lite_rtl:1.0`에 둔다. `busType`은 위 busDef다. 파일은 `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/1.0/ahb3lite_rtl.absDef.1.0.xml`이다. `ipxact:name`은 `ahb3lite_rtl`이다.

initiator가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. presence는 모두 required다. 폭은 `ahb_dummy` 파라미터 기본값과 `config_soc.v`의 32비트다.

## `ahb_dummy`에서 이 버스에 넣지 않는 포트

| 물리 포트 | 방향 | 폭 | 연결 |
|---|---|---|---|
| `HCLK` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0`의 `clk`. `clk_en` 핀은 없다 |
| `HRESETn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw`의 `reset_hw`. active-low는 description에 적는다 |

## logical 포트

`ahb3lite_if`에 있는 `HMASTLOCK`을 포함한다. `ahb_dummy`에는 그 핀이 없다.

| logical | 폭 | master 방향 | `ahb_dummy` 물리 포트 | slave 방향 |
|---|---|---|---|---|
| `HSEL` | 1 | out | `HSEL` | in |
| `HADDR` | 32 | out | `HADDR` | in |
| `HWDATA` | 32 | out | `HWDATA` | in |
| `HRDATA` | 32 | in | `HRDATA` | out |
| `HWRITE` | 1 | out | `HWRITE` | in |
| `HSIZE` | 3 | out | `HSIZE` | in |
| `HBURST` | 3 | out | `HBURST` | in |
| `HPROT` | 4 | out | `HPROT` | in |
| `HTRANS` | 2 | out | `HTRANS` | in |
| `HMASTLOCK` | 1 | out | 없음 | in |
| `HREADY` | 1 | out | `HREADY` | in |
| `HREADYOUT` | 1 | in | `HREADYOUT` | out |
| `HRESP` | 1 | in | `HRESP` | out |

## `ahb_dummy` portMap

component `aignacio:ip:ahb_dummy:1.0`의 AHB 인터페이스는 slave다. `busType`은 `asicland:if_ahb:ahb3lite:1.0`, abstraction은 `asicland:if_ahb:ahb3lite_rtl:1.0`이다.

물리 이름과 logical 이름은 같다. `HMASTLOCK`은 portMap에서 뺀다. absDef의 presence는 required로 둔다. 없는 물리 포트를 만들어 연결하지 않는다. `ahb3lite_sram1rw`도 같다.
