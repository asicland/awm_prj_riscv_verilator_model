# busDef와 absDef 목록

공통 `asicland:if_*` 버스는 [08-asicland-if-bus.md](08-asicland-if-bus.md)에 있다. 그 버스는 `rvm_awm/library/asicland/`에 이미 있으므로 이 문서에서 정의하지 않는다. 클록, 리셋, 단방향 와이어의 interconnection은 그 버스를 쓴다.

이 문서는 그 공통 버스에 없는 버스만 적는다. AHB3-Lite, APB4 absDef, APB 디코드, IRQ, event의 vendor는 `asicland`다. DMI, RI5CY, APU, 그리고 busDef `aignacio:if_apb:apb4:1.0`의 vendor는 `aignacio`다. 이 표와 08에 없는 버스는 만들지 않는다. absDef의 `ipxact:name`에는 `.absDef`를 붙이지 않는다.

방향은 initiator를 master로 본다. `onMaster` 방향을 적고, `onSlave`는 그 반대다. 폭은 `config_soc.v` 기본값이다.

## AHB3-Lite

이 버스만 vendor가 `asicland`다. 신호, `ahb_dummy`에서 빼는 클록·리셋, portMap, extend는 [library/ipxact-bus/ahb3lite.md](library/ipxact-bus/ahb3lite.md)다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_ahb:ahb3lite:1.0` |
| absDef | `asicland:if_ahb:ahb3lite_absdef:1.0` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:all` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:haddr` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hwdata` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hrdata` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hwrite` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hsize` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hburst` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hprot` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:htrans` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hmastlock` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hready` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hreadyout` |
| absDef | `asicland:if_ahb:ahb3lite_rtl:hresp` |

`ahb3lite_absdef`의 logical presence는 전부 `illegal`이다. `ahb3lite_rtl:all`과 logical 하나짜리 `ahb3lite_rtl:*`는 `ahb3lite_absdef`를 extend한다. `all`은 모든 logical이 `required`다. version이 logical 소문자인 absDef는 그 logical만 `required`이고 나머지는 상속된 `illegal`이다. 이 SoC의 AHB 인터페이스는 `ahb3lite_rtl:all`을 쓴다.

| logical | 폭 | master 방향 | `ahb3lite_absdef` presence | `required` |
|---|---|---|---|---|
| `HSEL` | 1 | out | `illegal` | `all`, `hsel` |
| `HADDR` | 32 | out | `illegal` | `all`, `haddr` |
| `HWDATA` | 32 | out | `illegal` | `all`, `hwdata` |
| `HRDATA` | 32 | in | `illegal` | `all`, `hrdata` |
| `HWRITE` | 1 | out | `illegal` | `all`, `hwrite` |
| `HSIZE` | 3 | out | `illegal` | `all`, `hsize` |
| `HBURST` | 3 | out | `illegal` | `all`, `hburst` |
| `HPROT` | 4 | out | `illegal` | `all`, `hprot` |
| `HTRANS` | 2 | out | `illegal` | `all`, `htrans` |
| `HMASTLOCK` | 1 | out | `illegal` | `all`, `hmastlock` |
| `HREADY` | 1 | out | `illegal` | `all`, `hready` |
| `HREADYOUT` | 1 | in | `illegal` | `all`, `hreadyout` |
| `HRESP` | 1 | in | `illegal` | `all`, `hresp` |

`ahb_dummy`와 `ahb3lite_sram1rw`에는 `HMASTLOCK` 포트가 없다. 그 component의 portMap에서는 이 logical만 생략한다. 인터페이스 absDef는 `asicland:if_ahb:ahb3lite_rtl:all`이고, 그 presence는 required로 둔다. 없는 물리 포트는 연결하지 않는다.

## APB4

신호, 클록·리셋으로 빼는 포트, portMap은 [library/ipxact-bus/apb4.md](library/ipxact-bus/apb4.md)다. 신호 출처는 `ips/utils/apb4_if.sv`다.

| 종류 | VLNV |
|---|---|
| busDef | `aignacio:if_apb:apb4:1.0` |
| absDef | `asicland:if_apb:apb4_rtl:1.0` |

| logical | 폭 | master 방향 | presence |
|---|---|---|---|
| `PSEL` | 1 | out | required |
| `PENABLE` | 1 | out | required |
| `PPROT` | 3 | out | optional |
| `PWRITE` | 1 | out | required |
| `PSTRB` | 4 | out | optional |
| `PADDR` | 32 | out | required |
| `PWDATA` | 32 | out | required |
| `PRDATA` | 32 | in | required |
| `PREADY` | 1 | in | required |
| `PSLVERR` | 1 | in | required |

슬레이브 물리 `PADDR`는 16비트(`APB_ADDR_WIDTH`)다. portMap의 physical port 폭은 16이고, logical은 32다. 상위 비트를 임의로 자르거나 이어 붙이는 표현을 추가하지 않는다. 폭 차이는 포트 벡터에 드러나게 둔다.

`apb_mux`는 주소 전체가 아니라 `MST_PSEL`, `MST_PADDR`, `MST_PRDATA`, `MST_PREADY`, `MST_PSLVERR`와 슬레이브 쪽 `SLV_*`만 있다. mux에는 APB 인터페이스 대신, 아래 디코드 버스를 쓴다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_apb:apb4_decode:1.0` |
| absDef | `asicland:if_apb:apb4_decode_rtl:1.0` |

| logical | 폭 | master 방향 |
|---|---|---|
| `PSEL` | 1 | out |
| `PADDR` | 32 | out |
| `PRDATA` | 32 | in |
| `PREADY` | 1 | in |
| `PSLVERR` | 1 | in |

브리지에서 mux로 가는 쪽은 master 1개다. mux에서 슬레이브로 가는 `PSEL`/`PRDATA`/`PREADY`/`PSLVERR`는 슬레이브 수만큼의 master 인터페이스다. 슬레이브의 `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`는 mux가 아니라 브리지의 `apb4_rtl` master에 연결한다. 한 마스터에 슬레이브가 여러 개 붙는 구조이므로, 그 네 신호는 interconnection 하나로 묶지 말고 [06-design-connections.md](06-design-connections.md)의 ad-hoc 목록을 따른다.

## IRQ

신호와 portMap은 [library/ipxact-bus/intr.md](library/ipxact-bus/intr.md)다. 번호는 IP 인스턴스 번호다. `absdef_ip0`부터 `absdef_ip3`의 logical presence는 `illegal`이다. 이 SoC는 `gpio`, `uart`, `timer_4irq`를 portMap한다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_intr:intr:1.0` |
| absDef | `asicland:if_intr:absdef_ip0:1.0` |
| absDef | `asicland:if_intr:absdef_ip1:1.0` |
| absDef | `asicland:if_intr:absdef_ip2:1.0` |
| absDef | `asicland:if_intr:absdef_ip3:1.0` |
| absDef | `asicland:if_intr:gpio:1.0` |
| absDef | `asicland:if_intr:uart:1.0` |
| absDef | `asicland:if_intr:timer_4irq:1.0` |

`n`은 0부터 3이다. `absdef_ip1`은 `absdef_ip0`을 extend하고, 그 다음도 직전 absDef를 extend한다. `gpio`, `uart`, `timer_4irq`는 `absdef_ip3`를 extend한다.

| logical | 폭 | master 방향 | `absdef_ip*` presence | 사용 absDef에서 |
|---|---|---|---|---|
| `gpio{n}` | 1 | out | `illegal` | `gpio`에서 `required` |
| `uart{n}` | 1 | out | `illegal` | `uart`에서 `required` |
| `timer{n}_0`–`timer{n}_3` | 1 | out | `illegal` | `timer_4irq`에서 `required` |

이 SoC 물리 포트는 `gpio0` ← `interrupt`, `uart0` ← `event_o`, `timer0_0`–`timer0_3` ← `irq_o[3:0]`이다. 핀이 없는 `required` logical은 portMap에 넣지 않는다.

## event

`apb_event_unit`의 `irq_i`와 `irq_o`다. 신호와 portMap은 [library/ipxact-bus/event.md](library/ipxact-bus/event.md)다. 번호와 extend는 IRQ와 같다. 이 SoC는 `absdef_ip0`만 portMap한다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_event:event:1.0` |
| absDef | `asicland:if_event:absdef_ip0:1.0` |
| absDef | `asicland:if_event:absdef_ip1:1.0` |
| absDef | `asicland:if_event:absdef_ip2:1.0` |
| absDef | `asicland:if_event:absdef_ip3:1.0` |

| logical | 폭 | master 방향 | 이 SoC `n=0` 물리 포트 |
|---|---|---|---|
| `event{n}_irq_ik` | 1 | out | `irq_i[k]`, `k`는 0부터 31 |
| `event{n}_irq_ok` | 1 | out | `irq_o[k]` |

`irq_in`은 `event0_irq_ik`만, `irq_out`은 `event0_irq_ok`만 portMap한다. `event_i`와 CPU `irq_id` 인코더는 이 버스가 아니다.

## DMI

`ips/riscv-dbg/src/dm_pkg.sv`의 packed struct 폭이다.

| 종류 | VLNV |
|---|---|
| busDef | `aignacio:if_wire:dmi:1.0` |
| absDef | `aignacio:if_wire:dmi_link:1.0` |

| logical | 폭 | `i_dmi_jtag`가 master일 때 방향 |
|---|---|---|
| `req` | 41 | out |
| `req_valid` | 1 | out |
| `req_ready` | 1 | in |
| `resp` | 34 | in |
| `resp_valid` | 1 | in |
| `resp_ready` | 1 | out |

## RI5CY 메모리 포트

debug 모듈과 AHB 변환기 사이다. AHB가 아니다.

| 종류 | VLNV |
|---|---|
| busDef | `aignacio:if_wire:ri5cy_mem:1.0` |
| absDef | `aignacio:if_wire:ri5cy_mem_master:1.0` |
| absDef | `aignacio:if_wire:ri5cy_mem_slave:1.0` |

`ri5cy_mem_master`는 requester가 master다. `i_dm_top`의 master 포트와 `debug_unit_ahb_master`, 그리고 `riscv_core_i`의 `instr`·`data`와 `instr_ahb`·`data_ahb`가 이 absDef다.

| logical | 폭 | master 방향 |
|---|---|---|
| `req` | 1 | out |
| `we` | 1 | out |
| `be` | 4 | out |
| `addr` | 32 | out |
| `wdata` | 32 | out |
| `gnt` | 1 | in |
| `rvalid` | 1 | in |
| `rdata` | 32 | in |

`ri5cy_mem_slave`는 `ahb_to_ri5cy`와 `i_dm_top` slave 포트 사이다. `dm_top` slave에는 `gnt`와 `rvalid`가 없다.

| logical | 폭 | `ahb_to_ri5cy`가 master일 때 |
|---|---|---|
| `req` | 1 | out |
| `we` | 1 | out |
| `be` | 4 | out |
| `addr` | 32 | out |
| `wdata` | 32 | out |
| `rdata` | 32 | in |

`dm_gnt`와 `dm_rvalid` 플롭은 이 버스에 넣지 않는다.

## APU

RI5CY `apu_master_*`다. logical, 폭, extend는 [library/ipxact-bus/aignacio/apu_master.md](../library/ipxact-bus/aignacio/apu_master.md)다.

| 종류 | VLNV |
|---|---|
| busDef | `aignacio:if_apu:apu_master:1.0` |
| absDef | `aignacio:if_apu:apu_master_absdef:1.0` |
| absDef | `aignacio:if_apu:apu_master_rtl:all` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_req_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_ready_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_gnt_i` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_operands_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_op_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_type_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_flags_o` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_valid_i` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_result_i` |
| absDef | `aignacio:if_apu:apu_master_rtl:apu_master_flags_i` |

`apu_master_absdef`의 logical presence는 전부 `illegal`이다. `apu_master_rtl:all`과 logical 이름 version은 그 absDef를 extend한다. `all`은 모든 logical이 `required`다. version이 logical 이름인 absDef는 그 logical만 `required`이고 나머지는 상속된 `illegal`이다. `riscv_core`와 `ri5cy_ahb_wrapper`의 `apu`는 `apu_master_rtl:all` master다. `fregfile_disable_i`는 이 버스가 아니다.
