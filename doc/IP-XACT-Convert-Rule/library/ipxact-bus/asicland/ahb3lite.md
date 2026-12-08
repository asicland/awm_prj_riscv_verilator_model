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

방향이 있는 logical 포트는 absDef `asicland:if_ahb:ahb3lite_absdef:1.0`에 둔다. `busType`은 위 busDef다. 파일은 `rvm_awm/library/asicland/if_ahb/ahb3lite_absdef/1.0/ahb3lite_absdef.absDef.1.0.xml`이다. `ipxact:name`은 `ahb3lite_absdef`다.

initiator가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. presence는 `onMaster`와 `onSlave` 모두 `illegal`이다. 폭은 `ahb_dummy` 파라미터 기본값과 `config_soc.v`의 32비트다.

## `ahb_dummy`에서 이 버스에 넣지 않는 포트

| 물리 포트 | 방향 | 폭 | 연결 |
|---|---|---|---|
| `HCLK` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0`의 `clk`. `clk_en` 핀은 없다 |
| `HRESETn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw`의 `reset_hw`. active-low는 description에 적는다 |

## logical 포트

`ahb3lite_if`에 있는 `HMASTLOCK`을 포함한다. `ahb_dummy`에는 그 핀이 없다. 이 표는 `asicland:if_ahb:ahb3lite_absdef:1.0`이다. presence는 전부 `illegal`이다.

| logical | 폭 | master 방향 | `ahb_dummy` 물리 포트 | slave 방향 | presence |
|---|---|---|---|---|---|
| `HSEL` | 1 | out | `HSEL` | in | `illegal` |
| `HADDR` | 32 | out | `HADDR` | in | `illegal` |
| `HWDATA` | 32 | out | `HWDATA` | in | `illegal` |
| `HRDATA` | 32 | in | `HRDATA` | out | `illegal` |
| `HWRITE` | 1 | out | `HWRITE` | in | `illegal` |
| `HSIZE` | 3 | out | `HSIZE` | in | `illegal` |
| `HBURST` | 3 | out | `HBURST` | in | `illegal` |
| `HPROT` | 4 | out | `HPROT` | in | `illegal` |
| `HTRANS` | 2 | out | `HTRANS` | in | `illegal` |
| `HMASTLOCK` | 1 | out | 없음 | in | `illegal` |
| `HREADY` | 1 | out | `HREADY` | in | `illegal` |
| `HREADYOUT` | 1 | in | `HREADYOUT` | out | `illegal` |
| `HRESP` | 1 | in | `HRESP` | out | `illegal` |

## extend

이 SoC의 component는 `asicland:if_ahb:ahb3lite_absdef:1.0`을 직접 쓰지 않는다. 아래 absDef가 그 absDef를 extend한다. `busType`은 `asicland:if_ahb:ahb3lite:1.0`이다. name은 `ahb3lite_rtl`이고 version이 다르다. `ipxact:name`은 `ahb3lite_rtl`이다. 부모에 없는 logical을 추가하지 않는다.

`asicland:if_ahb:ahb3lite_rtl:all`은 부모의 모든 logical을 `required`로 바꾼다.

logical 하나짜리 absDef는 그 logical만 `required`다. 나머지 logical은 상속된 `illegal`이다. version은 그 logical 이름의 소문자다. `HADDR`만 `required`인 absDef는 `asicland:if_ahb:ahb3lite_rtl:haddr`다.

| absDef | extend | `required` |
|---|---|---|
| `asicland:if_ahb:ahb3lite_rtl:all` | `ahb3lite_absdef` | 모든 logical |
| `asicland:if_ahb:ahb3lite_rtl:hsel` | `ahb3lite_absdef` | `HSEL` |
| `asicland:if_ahb:ahb3lite_rtl:haddr` | `ahb3lite_absdef` | `HADDR` |
| `asicland:if_ahb:ahb3lite_rtl:hwdata` | `ahb3lite_absdef` | `HWDATA` |
| `asicland:if_ahb:ahb3lite_rtl:hrdata` | `ahb3lite_absdef` | `HRDATA` |
| `asicland:if_ahb:ahb3lite_rtl:hwrite` | `ahb3lite_absdef` | `HWRITE` |
| `asicland:if_ahb:ahb3lite_rtl:hsize` | `ahb3lite_absdef` | `HSIZE` |
| `asicland:if_ahb:ahb3lite_rtl:hburst` | `ahb3lite_absdef` | `HBURST` |
| `asicland:if_ahb:ahb3lite_rtl:hprot` | `ahb3lite_absdef` | `HPROT` |
| `asicland:if_ahb:ahb3lite_rtl:htrans` | `ahb3lite_absdef` | `HTRANS` |
| `asicland:if_ahb:ahb3lite_rtl:hmastlock` | `ahb3lite_absdef` | `HMASTLOCK` |
| `asicland:if_ahb:ahb3lite_rtl:hready` | `ahb3lite_absdef` | `HREADY` |
| `asicland:if_ahb:ahb3lite_rtl:hreadyout` | `ahb3lite_absdef` | `HREADYOUT` |
| `asicland:if_ahb:ahb3lite_rtl:hresp` | `ahb3lite_absdef` | `HRESP` |
| `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` | `ahb3lite_absdef` | `HSEL`을 뺀 모든 logical |

`aignacio:if_ahb:ahb3lite_rtl:intr_ahb`의 vendor는 `aignacio`다. `busType`은 `asicland:if_ahb:ahb3lite:1.0`이다. `asicland:if_ahb:ahb3lite_absdef:1.0`을 extend한다. `HSEL`만 빠진다. `HSEL`의 presence는 상속된 `illegal`이다. 나머지 logical은 `required`다. `ipxact:name`은 `ahb3lite_rtl`이다.

파일은 각 absDef의 VLNV 폴더다. `{name}.absDef.{version}.xml`이다.

| absDef | 파일 |
|---|---|
| `asicland:if_ahb:ahb3lite_rtl:all` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/all/ahb3lite_rtl.absDef.all.xml` |
| `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/no_hmastlock/ahb3lite_rtl.absDef.no_hmastlock.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hsel` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hsel/ahb3lite_rtl.absDef.hsel.xml` |
| `asicland:if_ahb:ahb3lite_rtl:haddr` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/haddr/ahb3lite_rtl.absDef.haddr.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hwdata` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hwdata/ahb3lite_rtl.absDef.hwdata.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hrdata` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hrdata/ahb3lite_rtl.absDef.hrdata.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hwrite` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hwrite/ahb3lite_rtl.absDef.hwrite.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hsize` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hsize/ahb3lite_rtl.absDef.hsize.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hburst` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hburst/ahb3lite_rtl.absDef.hburst.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hprot` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hprot/ahb3lite_rtl.absDef.hprot.xml` |
| `asicland:if_ahb:ahb3lite_rtl:htrans` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/htrans/ahb3lite_rtl.absDef.htrans.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hmastlock` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hmastlock/ahb3lite_rtl.absDef.hmastlock.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hready` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hready/ahb3lite_rtl.absDef.hready.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hreadyout` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hreadyout/ahb3lite_rtl.absDef.hreadyout.xml` |
| `asicland:if_ahb:ahb3lite_rtl:hresp` | `rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/hresp/ahb3lite_rtl.absDef.hresp.xml` |
| `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` | `rvm_awm/library/aignacio/if_ahb/ahb3lite_rtl/intr_ahb/ahb3lite_rtl.absDef.intr_ahb.xml` |

## `ahb_dummy` portMap

component `aignacio:ip:ahb_dummy:1.0`의 AHB 인터페이스는 slave다. `busType`은 `asicland:if_ahb:ahb3lite:1.0`, abstraction은 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`이다.

물리 이름과 logical 이름은 같다. `HMASTLOCK`은 illegal이다. 없는 물리 포트를 만들어 연결하지 않는다. `ahb3lite_sram1rw`도 같다.
