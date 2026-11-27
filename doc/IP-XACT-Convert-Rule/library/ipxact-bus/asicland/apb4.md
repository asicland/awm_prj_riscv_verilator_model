# `asicland:if_apb:apb4:1.0`

`apb_gpio` 물리 포트에서 이 버스에 넣을 신호다. 출처는 [apb_gpio.md](../component/apb_gpio.md)와 `rvm_design/ips/utils/apb4_if.sv`다. ARM `amba.com` XML을 복사하지 않는다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_apb` |
| name | `apb4` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_apb/apb4/1.0/apb4.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `true` |

방향이 있는 logical 포트는 absDef `asicland:if_apb:apb4_rtl:1.0`에 둔다. `busType`은 위 busDef다. 파일은 `rvm_awm/library/asicland/if_apb/apb4_rtl/1.0/apb4_rtl.absDef.1.0.xml`이다. `ipxact:name`은 `apb4_rtl`이다.

initiator가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. `PPROT`와 `PSTRB`의 presence는 optional이다. 나머지 presence는 required다. 폭은 `apb4_if`와 `config_soc.v`의 32비트 데이터다. `PSTRB` 폭은 데이터 바이트 수 4다.

## `apb_gpio`에서 이 버스에 넣지 않는 포트

| 물리 포트 | 방향 | 폭 | 연결 |
|---|---|---|---|
| `HCLK` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0`의 `ahb_bus_hclk` |
| `HRESETn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_hw`. active-low는 description에 적는다 |

`PCLK`, `PRESETn`, `RESETn`도 이 버스에 넣지 않는다. 같은 클록·리셋 absDef다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다.

## logical 포트

`apb4_if`에 있는 `PPROT`와 `PSTRB`를 포함한다. `apb_gpio`에는 그 핀이 없다. `ahb3lite_apb_bridge` master에는 둘 다 있다.

| logical | 폭 | master 방향 | `apb_gpio` 물리 포트 | slave 방향 | presence |
|---|---|---|---|---|---|
| `PSEL` | 1 | out | `PSEL` | in | required |
| `PENABLE` | 1 | out | `PENABLE` | in | required |
| `PPROT` | 3 | out | 없음 | in | optional |
| `PWRITE` | 1 | out | `PWRITE` | in | required |
| `PSTRB` | 4 | out | 없음 | in | optional |
| `PADDR` | 32 | out | `PADDR` | in | required |
| `PWDATA` | 32 | out | `PWDATA` | in | required |
| `PRDATA` | 32 | in | `PRDATA` | out | required |
| `PREADY` | 1 | in | `PREADY` | out | required |
| `PSLVERR` | 1 | in | `PSLVERR` | out | required |

## `apb_gpio` portMap

component `aignacio:ip:apb_gpio:1.0`의 APB 인터페이스는 slave다. `busType`은 `asicland:if_apb:apb4:1.0`, abstraction은 `asicland:if_apb:apb4_rtl:1.0`이다.

물리 이름과 logical 이름은 같다. `PPROT`와 `PSTRB`는 portMap에서 뺀다. absDef의 presence는 optional로 둔다. 없는 물리 포트를 만들어 연결하지 않는다. `apb_uart_sv`, `apb_timer`, `apb_event_unit`, `rst_ctrl_unit`도 같다.

`PADDR` 물리 폭은 design에서 16(`APB_ADDR_WIDTH`)이고 logical 폭은 32다. portMap의 physical port 폭은 16이고, logical은 32다. 상위 비트를 임의로 자르거나 이어 붙이는 표현을 추가하지 않는다. `rst_ctrl_unit`과 `ahb3lite_apb_bridge`의 design `PADDR_SIZE`는 32라 logical과 같다.

`ahb3lite_apb_bridge`의 `apb`는 이 absDef의 master다. `PPROT`와 `PSTRB`를 portMap에 넣는다. 같은 모듈의 `PSEL`, `PADDR`, `PRDATA`, `PREADY`, `PSLVERR`를 디코드하는 쪽은 이 버스가 아니다. 그 인터페이스는 `asicland:if_apb:apb4_decode:1.0` / `asicland:if_apb:apb4_decode_rtl:1.0`이다.
