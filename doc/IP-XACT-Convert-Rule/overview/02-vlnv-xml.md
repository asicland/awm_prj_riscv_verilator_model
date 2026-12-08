# VLNV, 폴더, XML 골격

IP-XACT 스키마는 **IEEE 1685-2014**이다. 루트 네임스페이스는 `http://www.accellera.org/XMLSchema/IPXACT/1685-2014`이다.

VLNV는 `vendor:library:name:version`이다. 이 프로젝트에서 새로 만드는 객체의 vendor는 `aignacio`, version은 `1.0`이다. 클록, 리셋, 단방향 와이어는 새로 만들지 않고 `rvm_awm/library/asicland/`의 `asicland:if_*`를 참조한다.

## 폴더

`vendor/library/name/version/` 아래에 파일 하나를 둔다.

```
rvm_awm/library/asicland/if_ahb/ahb3lite/1.0/ahb3lite.1.0.xml
rvm_awm/library/asicland/if_ahb/ahb3lite_absdef/1.0/ahb3lite_absdef.absDef.1.0.xml
rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/all/ahb3lite_rtl.absDef.all.xml
rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/haddr/ahb3lite_rtl.absDef.haddr.xml
rvm_awm/library/aignacio/ip/ahb_dummy/1.0/ahb_dummy.1.0.xml
rvm_awm/designs/aignacio/platform/riscv_soc/1.0/riscv_soc.1.0.xml
rvm_awm/designs/aignacio/platform/riscv_soc/1.0/riscv_soc.design.1.0.xml
rvm_awm/designs/aignacio/platform/riscv_soc/1.0/riscv_soc.designcfg.1.0.xml
```

| 객체 | library | 파일 이름 | `ipxact:name` |
|---|---|---|---|
| busDef | 이미 있는 `asicland:if_clock`, `asicland:if_reset`, `asicland:if_wire`는 [08-asicland-if-bus.md](08-asicland-if-bus.md). AHB3-Lite는 `asicland:if_ahb:ahb3lite:1.0`이다. 그 밖 새 버스의 vendor는 `aignacio`이고 library는 `if_apb`, `if_apu`, 그리고 `if_wire`의 DMI·RI5CY 이름 | `{name}.{version}.xml` | `{name}` |
| absDef | busDef와 같은 library. 폴더는 absDef 자신의 name | `{name}.absDef.{version}.xml` | `{name}` (`.absDef`를 붙이지 않음) |
| leaf component | `ip` | `{name}.{version}.xml` | RTL 모듈 이름 |
| 계층 component | `platform` | `{name}.{version}.xml` | `riscv_soc` |
| design | `platform` | `{name}.design.{version}.xml` | `riscv_soc.design` |
| designConfig | `platform` | `{name}.designcfg.{version}.xml` | `riscv_soc.designcfg` |

absDef는 busDef와 다른 name이므로 다른 버전 폴더에 둔다. ROA도 absDef VLNV 폴더를 쓴다.

component `name`은 RTL `module` 이름과 같게 한다. 인스턴스 이름은 `riscv_soc.sv`의 인스턴스 이름을 그대로 쓴다.

## busDef에 적는 값

| 버스 | `directConnection` | `isAddressable` |
|---|---|---|
| DMI, RI5CY mem, `intr`, `event` | `true` | `false` |
| `ahb3lite`, `apb4` | `true` | `true` |

## absDef

- `ipxact:busType`에 refBusDef VLNV를 적는다. 카탈로그에 없는 busType을 만들지 않는다.
- logical port마다 `onMaster`와 `onSlave`의 `presence`, `width`, `direction`을 적는다.
- 클록 `clk`와 리셋 `reset_hw`는 master가 출력, slave가 입력이다. `clk_en`은 그 반대다. VLNV는 [08-asicland-if-bus.md](08-asicland-if-bus.md)다.
- AHB/APB에서 initiator가 master, target이 slave다. interconnect의 "master port"는 전기적으로 slave 인터페이스다. 방향은 [06-design-connections.md](06-design-connections.md)를 따른다.
- AHB3-Lite의 부모 absDef `asicland:if_ahb:ahb3lite_absdef:1.0`은 logical presence가 전부 `illegal`이다. 그것을 extend하는 `asicland:if_ahb:ahb3lite_rtl:all`은 모든 logical이 `required`다. `asicland:if_ahb:ahb3lite_rtl:haddr`처럼 version이 logical 소문자인 absDef는 그 logical만 `required`다. 나머지 logical은 상속된 `illegal`이다. 표는 [ahb3lite.md](../library/ipxact-bus/ahb3lite.md)다.
- APB4의 `asicland:if_apb:apb4_absdef:1.0`은 접미사 없는 logical이고 presence가 전부 `illegal`이다. `asicland:if_apb:apb4_absdef:0`부터 `asicland:if_apb:apb4_absdef:9`는 그 신호를 `이름_번호`로 두고 presence가 `illegal`이다. `:1`은 `:0`을 extend하고 `:9`까지 직전 번호를 extend한다. `asicland:if_apb:apb4_absdef:last`는 `:9`를 extend하고 `PSLVERR_9`를 illegal로 한 번 적는다. `asicland:if_apb:apb4_rtl:*`는 `last`를 extend한다. `all`은 `PSEL_0`부터 `PSLVERR_9`가 `required`다. `paddr`처럼 version이 logical 소문자인 absDef는 그 신호의 `_0`부터 `_9`만 `required`다. 나머지는 상속된 `illegal`이다. `core`의 `PPROT_n`, `PSTRB_n`은 portMap에서 뺀다. `aignacio:ip:ahb3lite_apb_bridge:1.0`의 `PADDR_0`부터 `PADDR_9`는 `isPresent` 없이 항상 연다. 표는 [apb4.md](../library/ipxact-bus/apb4.md)다.

## component

leaf component에 둘 요소:

1. `busInterfaces`. 각 인터페이스는 busType, abstractionRef, portMap, 그리고 `master` 또는 `slave`다. 주소 슬레이브는 `memoryMapRef`를 가진다.
2. `model`. view `rtl`, instantiation 이름 `rtl`, fileSet 이름 `rtlSource`, RTL 포트 목록.
3. `fileSets/rtlSource`. 그 모듈을 정교화하는 파일만. 벤치, 문서, VHDL UART는 넣지 않는다.

포트 벡터는 MSB가 `left`, LSB가 `right`다. 1비트 포트도 `left=0`, `right=0`으로 적는다.

계층 component `riscv_soc`는 fileSet 대신 design instantiation을 둔다.

```xml
<ipxact:view>
  <ipxact:name>hierarchy</ipxact:name>
  <ipxact:designInstantiationRef>design</ipxact:designInstantiationRef>
</ipxact:view>
<ipxact:designInstantiation>
  <ipxact:name>design</ipxact:name>
  <ipxact:designRef vendor="aignacio" library="platform" name="riscv_soc.design" version="1.0"/>
</ipxact:designInstantiation>
```

designConfig는 그 design을 가리키고, 인스턴스 `riscv_cpu`의 view를 `rtl`, 나머지 leaf도 `rtl`로 둔다. 계층 인스턴스가 하나뿐이므로 view 이름은 모두 `rtl`과 `hierarchy` 두 개다.

## design

- `componentInstances`의 `instanceName`은 RTL 인스턴스 이름이다.
- `componentRef`는 카탈로그의 VLNV다.
- 파라미터 기본값은 `configurableElementValues`에 **parameter 이름**으로 적는다. UUID referenceId를 만들지 않는다.
- 버스 연결은 `interconnection`이다. `activeInterface` 둘, 또는 한쪽이 최상위 포트이면 `hierInterface`다.
- 버스에 없는 단일 신호만 `adHocConnection`이다.
- Kactus2 좌표는 넣지 않는다.

## fileSet에 넣지 않는 파일

- `ips/riscv/tb/**`
- `ips/riscv/rtl/register_file_test_wrap.sv`
- `ips/apb_uart/**` (VHDL)
- `ips/apb_uart_sv/apb_uart_sv.sv` (모듈 이름이 `apb_uart.sv`와 같다. Makefile은 `apb_uart.sv`를 지정한다)
- 각 IP의 `docs/`, `bench/`, `tb/`

`ips/utils/filter_oor.sv`는 `aignacio:ip:filter_oor:1.0`의 fileSet이다. `ri5cy_ahb_wrapper`와 `riscv_soc`의 fileSet에는 넣지 않는다.

`isIncludeFile`은 `*.svh`, `*.vh`, `` `include `` 되는 패키지와 define 파일에만 `true`다.

## 주소 맵

시스템 주소는 [03-soc-inventory.md](03-soc-inventory.md)의 창이다. 슬레이브 component의 memoryMap 기준 주소는 0이고, range는 그 슬레이브 창 크기다. 시스템 베이스는 design의 디코드 값(`slv_addr_base`)에만 적는다.

레지스터 오프셋은 해당 RTL의 `` `define `` 또는 주소 디코드에 나온 것만 적는다. 비트 필드는 첫 생성에서 만들지 않는다.
