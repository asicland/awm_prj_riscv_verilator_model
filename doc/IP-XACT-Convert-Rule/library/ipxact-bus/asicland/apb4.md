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

방향이 있는 logical 포트는 absDef `asicland:if_apb:apb4_absdef:1.0`에 둔다. `busType`은 위 busDef다. 파일은 `rvm_awm/library/asicland/if_apb/apb4_absdef/1.0/apb4_absdef.absDef.1.0.xml`이다. `ipxact:name`은 `apb4_absdef`다.

initiator가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. presence는 `onMaster`와 `onSlave` 모두 `illegal`이다. 폭은 `apb4_if`와 `config_soc.v`의 32비트 데이터다. `PSTRB` 폭은 데이터 바이트 수 4다.

## `apb_gpio`에서 이 버스에 넣지 않는 포트

| 물리 포트 | 방향 | 폭 | 연결 |
|---|---|---|---|
| `HCLK` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:ahb_bus:1.0`의 `ahb_bus_hclk` |
| `HRESETn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:ahb_bus:1.0`의 `ahb_bus_hresetn_hw`. active-low는 description에 적는다 |

`PCLK`, `PRESETn`, `RESETn`도 이 버스에 넣지 않는다. 같은 클록·리셋 absDef다. `ahb_bus_hresetn_sw`는 required이지만 핀이 없으므로 portMap에 넣지 않는다.

## logical 포트

`apb4_if`에 있는 `PPROT`와 `PSTRB`를 포함한다. `apb_gpio`에는 그 핀이 없다. 이 표는 `asicland:if_apb:apb4_absdef:1.0`이다. presence는 전부 `illegal`이다.

| logical | 폭 | master 방향 | `apb_gpio` 물리 포트 | slave 방향 | presence |
|---|---|---|---|---|---|
| `PSEL` | 1 | out | `PSEL` | in | `illegal` |
| `PENABLE` | 1 | out | `PENABLE` | in | `illegal` |
| `PPROT` | 3 | out | 없음 | in | `illegal` |
| `PWRITE` | 1 | out | `PWRITE` | in | `illegal` |
| `PSTRB` | 4 | out | 없음 | in | `illegal` |
| `PADDR` | 32 | out | `PADDR` | in | `illegal` |
| `PWDATA` | 32 | out | `PWDATA` | in | `illegal` |
| `PRDATA` | 32 | in | `PRDATA` | out | `illegal` |
| `PREADY` | 1 | in | `PREADY` | out | `illegal` |
| `PSLVERR` | 1 | in | `PSLVERR` | out | `illegal` |

## 번호 absDef

`asicland:if_apb:apb4_absdef:0`부터 `asicland:if_apb:apb4_absdef:9`의 logical 구성, 폭, 방향은 `asicland:if_apb:apb4_absdef:1.0`과 같다. 이름은 `이름_번호`다. `asicland:if_apb:apb4_absdef:0`의 주소는 `PADDR_0`이고, `asicland:if_apb:apb4_absdef:1`의 주소는 `PADDR_1`이다.

`busType`은 `asicland:if_apb:apb4:1.0`이다. `ipxact:name`은 `apb4_absdef`다. `asicland:if_apb:apb4_absdef:0`은 `asicland:if_apb:apb4_absdef:1.0`을 extend하지 않는다. 자기 파일에 적는 logical은 그 번호뿐이다.

`asicland:if_apb:apb4_absdef:1`은 `asicland:if_apb:apb4_absdef:0`을 extend한다. `asicland:if_apb:apb4_absdef:2`는 `asicland:if_apb:apb4_absdef:1`을 extend한다. `9`까지 직전 번호를 extend한다. presence는 `onMaster`와 `onSlave` 모두 `illegal`이다.

`n`은 0부터 9다.

| logical | 폭 | master 방향 | slave 방향 | presence |
|---|---|---|---|---|
| `PSEL_n` | 1 | out | in | `illegal` |
| `PENABLE_n` | 1 | out | in | `illegal` |
| `PPROT_n` | 3 | out | in | `illegal` |
| `PWRITE_n` | 1 | out | in | `illegal` |
| `PSTRB_n` | 4 | out | in | `illegal` |
| `PADDR_n` | 32 | out | in | `illegal` |
| `PWDATA_n` | 32 | out | in | `illegal` |
| `PRDATA_n` | 32 | in | out | `illegal` |
| `PREADY_n` | 1 | in | out | `illegal` |
| `PSLVERR_n` | 1 | in | out | `illegal` |

| absDef | extend | 자기 logical |
|---|---|---|
| `asicland:if_apb:apb4_absdef:0` | 없음 | `PSEL_0`, `PENABLE_0`, `PPROT_0`, `PWRITE_0`, `PSTRB_0`, `PADDR_0`, `PWDATA_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| `asicland:if_apb:apb4_absdef:1` | `asicland:if_apb:apb4_absdef:0` | 위 10개 신호의 `_1` |
| `asicland:if_apb:apb4_absdef:2` | `asicland:if_apb:apb4_absdef:1` | `_2` |
| `asicland:if_apb:apb4_absdef:3` | `asicland:if_apb:apb4_absdef:2` | `_3` |
| `asicland:if_apb:apb4_absdef:4` | `asicland:if_apb:apb4_absdef:3` | `_4` |
| `asicland:if_apb:apb4_absdef:5` | `asicland:if_apb:apb4_absdef:4` | `_5` |
| `asicland:if_apb:apb4_absdef:6` | `asicland:if_apb:apb4_absdef:5` | `_6` |
| `asicland:if_apb:apb4_absdef:7` | `asicland:if_apb:apb4_absdef:6` | `_7` |
| `asicland:if_apb:apb4_absdef:8` | `asicland:if_apb:apb4_absdef:7` | `_8` |
| `asicland:if_apb:apb4_absdef:9` | `asicland:if_apb:apb4_absdef:8` | `_9` |
| `asicland:if_apb:apb4_absdef:last` | `asicland:if_apb:apb4_absdef:9` | `PSLVERR_9` illegal |

`asicland:if_apb:apb4_absdef:last`는 `asicland:if_apb:apb4_absdef:9`를 extend하고 `PSLVERR_9`를 illegal로 한 번 적는다. 다른 logical은 추가하지 않는다. 상속된 presence는 `illegal`이다.

파일은 `{name}.absDef.{version}.xml`이다.

| absDef | 파일 |
|---|---|
| `asicland:if_apb:apb4_absdef:0` | `rvm_awm/library/asicland/if_apb/apb4_absdef/0/apb4_absdef.absDef.0.xml` |
| `asicland:if_apb:apb4_absdef:1` | `rvm_awm/library/asicland/if_apb/apb4_absdef/1/apb4_absdef.absDef.1.xml` |
| `asicland:if_apb:apb4_absdef:2` | `rvm_awm/library/asicland/if_apb/apb4_absdef/2/apb4_absdef.absDef.2.xml` |
| `asicland:if_apb:apb4_absdef:3` | `rvm_awm/library/asicland/if_apb/apb4_absdef/3/apb4_absdef.absDef.3.xml` |
| `asicland:if_apb:apb4_absdef:4` | `rvm_awm/library/asicland/if_apb/apb4_absdef/4/apb4_absdef.absDef.4.xml` |
| `asicland:if_apb:apb4_absdef:5` | `rvm_awm/library/asicland/if_apb/apb4_absdef/5/apb4_absdef.absDef.5.xml` |
| `asicland:if_apb:apb4_absdef:6` | `rvm_awm/library/asicland/if_apb/apb4_absdef/6/apb4_absdef.absDef.6.xml` |
| `asicland:if_apb:apb4_absdef:7` | `rvm_awm/library/asicland/if_apb/apb4_absdef/7/apb4_absdef.absDef.7.xml` |
| `asicland:if_apb:apb4_absdef:8` | `rvm_awm/library/asicland/if_apb/apb4_absdef/8/apb4_absdef.absDef.8.xml` |
| `asicland:if_apb:apb4_absdef:9` | `rvm_awm/library/asicland/if_apb/apb4_absdef/9/apb4_absdef.absDef.9.xml` |
| `asicland:if_apb:apb4_absdef:last` | `rvm_awm/library/asicland/if_apb/apb4_absdef/last/apb4_absdef.absDef.last.xml` |

## extend

이 SoC의 component는 `asicland:if_apb:apb4_absdef:1.0`과 `asicland:if_apb:apb4_absdef:0`부터 `asicland:if_apb:apb4_absdef:last`를 직접 쓰지 않는다. `asicland:if_apb:apb4_rtl:*`가 `asicland:if_apb:apb4_absdef:last`를 extend한다. `busType`은 `asicland:if_apb:apb4:1.0`이다. name은 `apb4_rtl`이고 version이 다르다. `ipxact:name`은 `apb4_rtl`이다. 부모에 없는 logical을 추가하지 않는다.

`required`로 바꾸는 신호 종류는 기존과 같다. 그 신호는 `_0`부터 `_9`까지 `required`다. 나머지 logical은 상속된 `illegal`이다.

`asicland:if_apb:apb4_rtl:all`은 부모의 모든 logical을 `required`로 바꾼다. `PSEL_0`부터 `PSLVERR_9`까지다.

logical 하나짜리 absDef는 그 신호의 `_0`부터 `_9`만 `required`다. `asicland:if_apb:apb4_rtl:paddr`의 `required`는 `PADDR_0`, `PADDR_1`, `PADDR_2`, `PADDR_3`, `PADDR_4`, `PADDR_5`, `PADDR_6`, `PADDR_7`, `PADDR_8`, `PADDR_9`다.

`asicland:if_apb:apb4_rtl:core`는 `PSEL`, `PENABLE`, `PWRITE`, `PADDR`, `PWDATA`, `PRDATA`, `PREADY`, `PSLVERR`의 `_0`부터 `_9`를 `required`로 바꾼다. `PPROT_n`과 `PSTRB_n`은 `illegal`이다.

`asicland:if_apb:apb4_rtl:dec_r_0`의 `required`는 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`뿐이다. `PADDR_0`을 포함한 나머지 logical은 상속된 `illegal`이다.

`asicland:if_apb:apb4_rtl:dec_r_1`의 `required`는 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1`뿐이다. `PADDR_1`을 포함한 나머지 logical은 상속된 `illegal`이다.

`asicland:if_apb:apb4_rtl:dec_r_2`의 `required`는 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2`뿐이다. `PADDR_2`를 포함한 나머지 logical은 상속된 `illegal`이다.

`asicland:if_apb:apb4_rtl:dec_r_4`의 `required`는 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4`뿐이다. `PADDR_4`를 포함한 나머지 logical은 상속된 `illegal`이다.

`asicland:if_apb:apb4_rtl:dec_r`의 `required`는 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`이다. `n`은 0부터 9다. `PADDR_n`을 포함한 나머지 logical은 상속된 `illegal`이다.

| absDef | extend | `required` |
|---|---|---|
| `asicland:if_apb:apb4_rtl:all` | `asicland:if_apb:apb4_absdef:last` | 모든 logical |
| `asicland:if_apb:apb4_rtl:psel` | `asicland:if_apb:apb4_absdef:last` | `PSEL_0`–`PSEL_9` |
| `asicland:if_apb:apb4_rtl:penable` | `asicland:if_apb:apb4_absdef:last` | `PENABLE_0`–`PENABLE_9` |
| `asicland:if_apb:apb4_rtl:pprot` | `asicland:if_apb:apb4_absdef:last` | `PPROT_0`–`PPROT_9` |
| `asicland:if_apb:apb4_rtl:pwrite` | `asicland:if_apb:apb4_absdef:last` | `PWRITE_0`–`PWRITE_9` |
| `asicland:if_apb:apb4_rtl:pstrb` | `asicland:if_apb:apb4_absdef:last` | `PSTRB_0`–`PSTRB_9` |
| `asicland:if_apb:apb4_rtl:paddr` | `asicland:if_apb:apb4_absdef:last` | `PADDR_0`–`PADDR_9` |
| `asicland:if_apb:apb4_rtl:pwdata` | `asicland:if_apb:apb4_absdef:last` | `PWDATA_0`–`PWDATA_9` |
| `asicland:if_apb:apb4_rtl:prdata` | `asicland:if_apb:apb4_absdef:last` | `PRDATA_0`–`PRDATA_9` |
| `asicland:if_apb:apb4_rtl:pready` | `asicland:if_apb:apb4_absdef:last` | `PREADY_0`–`PREADY_9` |
| `asicland:if_apb:apb4_rtl:pslverr` | `asicland:if_apb:apb4_absdef:last` | `PSLVERR_0`–`PSLVERR_9` |
| `asicland:if_apb:apb4_rtl:core` | `asicland:if_apb:apb4_absdef:last` | `PSEL`, `PENABLE`, `PWRITE`, `PADDR`, `PWDATA`, `PRDATA`, `PREADY`, `PSLVERR`의 `_0`–`_9` |
| `asicland:if_apb:apb4_rtl:dec_r_0` | `asicland:if_apb:apb4_absdef:last` | `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0` |
| `asicland:if_apb:apb4_rtl:dec_r_1` | `asicland:if_apb:apb4_absdef:last` | `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1` |
| `asicland:if_apb:apb4_rtl:dec_r_2` | `asicland:if_apb:apb4_absdef:last` | `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2` |
| `asicland:if_apb:apb4_rtl:dec_r_4` | `asicland:if_apb:apb4_absdef:last` | `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4` |
| `asicland:if_apb:apb4_rtl:dec_r` | `asicland:if_apb:apb4_absdef:last` | `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`. `n`은 0부터 9. `PADDR_n`은 없다 |

파일은 각 absDef의 VLNV 폴더다. `{name}.absDef.{version}.xml`이다.

| absDef | 파일 |
|---|---|
| `asicland:if_apb:apb4_rtl:all` | `rvm_awm/library/asicland/if_apb/apb4_rtl/all/apb4_rtl.absDef.all.xml` |
| `asicland:if_apb:apb4_rtl:psel` | `rvm_awm/library/asicland/if_apb/apb4_rtl/psel/apb4_rtl.absDef.psel.xml` |
| `asicland:if_apb:apb4_rtl:penable` | `rvm_awm/library/asicland/if_apb/apb4_rtl/penable/apb4_rtl.absDef.penable.xml` |
| `asicland:if_apb:apb4_rtl:pprot` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pprot/apb4_rtl.absDef.pprot.xml` |
| `asicland:if_apb:apb4_rtl:pwrite` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pwrite/apb4_rtl.absDef.pwrite.xml` |
| `asicland:if_apb:apb4_rtl:pstrb` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pstrb/apb4_rtl.absDef.pstrb.xml` |
| `asicland:if_apb:apb4_rtl:paddr` | `rvm_awm/library/asicland/if_apb/apb4_rtl/paddr/apb4_rtl.absDef.paddr.xml` |
| `asicland:if_apb:apb4_rtl:pwdata` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pwdata/apb4_rtl.absDef.pwdata.xml` |
| `asicland:if_apb:apb4_rtl:prdata` | `rvm_awm/library/asicland/if_apb/apb4_rtl/prdata/apb4_rtl.absDef.prdata.xml` |
| `asicland:if_apb:apb4_rtl:pready` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pready/apb4_rtl.absDef.pready.xml` |
| `asicland:if_apb:apb4_rtl:pslverr` | `rvm_awm/library/asicland/if_apb/apb4_rtl/pslverr/apb4_rtl.absDef.pslverr.xml` |
| `asicland:if_apb:apb4_rtl:core` | `rvm_awm/library/asicland/if_apb/apb4_rtl/core/apb4_rtl.core.xml` |
| `asicland:if_apb:apb4_rtl:dec_r_0` | `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_0/apb4_rtl.absDef.dec_r_0.xml` |
| `asicland:if_apb:apb4_rtl:dec_r_1` | `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_1/apb4_rtl.absDef.dec_r_1.xml` |
| `asicland:if_apb:apb4_rtl:dec_r_2` | `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_2/apb4_rtl.absDef.dec_r_2.xml` |
| `asicland:if_apb:apb4_rtl:dec_r_4` | `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r_4/apb4_rtl.absDef.dec_r_4.xml` |
| `asicland:if_apb:apb4_rtl:dec_r` | `rvm_awm/library/asicland/if_apb/apb4_rtl/dec_r/apb4_rtl.absDef.dec_r.xml` |

## `apb_gpio` portMap

component `aignacio:ip:apb_gpio:1.0`의 `decode`는 slave `asicland:if_apb:apb4_rtl:dec_r_0`다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`다. `busType`은 `asicland:if_apb:apb4:1.0`이다.

`paddr`, `penable`, `pwrite`, `pwdata`의 물리 포트 하나마다 logical은 `이름_0`부터 `이름_9`다. `이름_n`의 portMap `isPresent`는 `IP_ID == n`이다. `n`은 0부터 9다. `decode`는 인덱스 0만 두고 `IP_ID`를 쓰지 않는다. 파라미터 `IP_ID`는 component에 둔다. `parameterId`는 `IP_ID`, `resolve`는 `user`, `type`은 `longint`, 값은 `0`이다.

`PPROT`와 `PSTRB`는 `apb_gpio`의 신호별 absDef에 없다. `apb_event_unit`의 `PPROT_n`과 `PSTRB_n`은 `apb4_rtl:core`에서 `illegal`이라 portMap에 넣지 않는다. `apb_timer`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_2`다. logical은 `PSEL_2`, `PRDATA_2`, `PREADY_2`, `PSLVERR_2`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`다. `apb_uart_sv`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_1`다. logical은 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`다. `aignacio:ip:ahb3lite_apb_bridge:1.0`의 `apb`는 `asicland:if_apb:apb4_rtl:all`이다. `PPROT_n`과 `PSTRB_n`을 포함한다. `PADDR_0`부터 `PADDR_9`는 `isPresent` 없이 항상 연다. 그 인터페이스의 나머지 `이름_n`은 `IP_ID == n`이다. `rst_ctrl_unit`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_4`다. logical은 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`다. `asicland:if_apb:apb4_decode:1.0`은 이 번호 logical과 `IP_ID`를 쓰지 않는다.

`PADDR` 물리 폭은 design에서 16(`APB_ADDR_WIDTH`)이고 logical 폭은 32다. portMap의 physical port 폭은 16이고, logical은 32다. 상위 비트를 임의로 자르거나 이어 붙이는 표현을 추가하지 않는다. `rst_ctrl_unit`과 `ahb3lite_apb_bridge`의 design `PADDR_SIZE`는 32라 logical과 같다.

`aignacio:ip:ahb3lite_apb_bridge:1.0`의 `apb`는 `asicland:if_apb:apb4_rtl:all`의 master다. `PPROT_n`과 `PSTRB_n`을 portMap에 넣는다. `PADDR_0`부터 `PADDR_9`는 `isPresent` 없이 항상 연다. 나머지 `이름_n`의 `isPresent`는 `IP_ID == n`이다. 같은 모듈의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_0` master다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`이다. `PADDR`는 `decode`에 없다.

`aignacio:ip:apb_mux:1.0`의 `mst`는 `asicland:if_apb:apb4_rtl:dec_r_0` slave다. `MST_PSEL`은 `PSEL_0`, `MST_PRDATA`는 `PRDATA_0`, `MST_PREADY`는 `PREADY_0`, `MST_PSLVERR`은 `PSLVERR_0`이다. `MST_PADDR`는 portMap에 넣지 않는다. `slv`는 `asicland:if_apb:apb4_rtl:dec_r` master 하나다. `SLV_PSEL[n]`은 `PSEL_n`, `SLV_PRDATA[n]`은 `PRDATA_n`, `SLV_PREADY[n]`은 `PREADY_n`, `SLV_PSLVERR[n]`은 `PSLVERR_n`이다. 이 SoC의 `n`은 0부터 4다. `n=0`은 `gpio`, `n=1`은 `apb_uart`, `n=2`는 `apb_timer`, `n=3`은 `apb_event_unit`, `n=4`는 `rst_ctrl`이다. `slv_addr`와 `slv_mask`는 portMap에 넣지 않는다.
