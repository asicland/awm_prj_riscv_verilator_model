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
| absDef | `asicland:if_ahb:ahb3lite_rtl:no_hmastlock` |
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

`ahb3lite_absdef`의 logical presence는 전부 `illegal`이다. `ahb3lite_rtl:all`과 logical 하나짜리 `ahb3lite_rtl:*`는 `ahb3lite_absdef`를 extend한다. `all`은 모든 logical이 `required`다. version이 logical 소문자인 absDef는 그 logical만 `required`이고 나머지는 상속된 `illegal`이다. `ahb_dummy`와 `ahb3lite_sram1rw`의 `ahb`는 `ahb3lite_rtl:no_hmastlock`이다. 나머지 AHB 인터페이스는 `ahb3lite_rtl:all`을 쓴다.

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

`ahb_dummy`와 `ahb3lite_sram1rw`에는 `HMASTLOCK` 포트가 없다. 그 `ahb`는 `asicland:if_ahb:ahb3lite_rtl:no_hmastlock`이다. `HMASTLOCK`은 illegal이다.

## APB4

신호, 클록·리셋으로 빼는 포트, portMap은 [library/ipxact-bus/apb4.md](library/ipxact-bus/apb4.md)다. 신호 출처는 `ips/utils/apb4_if.sv`다.

| 종류 | VLNV |
|---|---|
| busDef | `aignacio:if_apb:apb4:1.0` |
| absDef | `asicland:if_apb:apb4_absdef:1.0` |
| absDef | `asicland:if_apb:apb4_absdef:0` |
| absDef | `asicland:if_apb:apb4_absdef:1` |
| absDef | `asicland:if_apb:apb4_absdef:2` |
| absDef | `asicland:if_apb:apb4_absdef:3` |
| absDef | `asicland:if_apb:apb4_absdef:4` |
| absDef | `asicland:if_apb:apb4_absdef:5` |
| absDef | `asicland:if_apb:apb4_absdef:6` |
| absDef | `asicland:if_apb:apb4_absdef:7` |
| absDef | `asicland:if_apb:apb4_absdef:8` |
| absDef | `asicland:if_apb:apb4_absdef:9` |
| absDef | `asicland:if_apb:apb4_absdef:last` |
| absDef | `asicland:if_apb:apb4_rtl:all` |
| absDef | `asicland:if_apb:apb4_rtl:psel` |
| absDef | `asicland:if_apb:apb4_rtl:penable` |
| absDef | `asicland:if_apb:apb4_rtl:pprot` |
| absDef | `asicland:if_apb:apb4_rtl:pwrite` |
| absDef | `asicland:if_apb:apb4_rtl:pstrb` |
| absDef | `asicland:if_apb:apb4_rtl:paddr` |
| absDef | `asicland:if_apb:apb4_rtl:pwdata` |
| absDef | `asicland:if_apb:apb4_rtl:prdata` |
| absDef | `asicland:if_apb:apb4_rtl:pready` |
| absDef | `asicland:if_apb:apb4_rtl:pslverr` |
| absDef | `asicland:if_apb:apb4_rtl:core` |

`asicland:if_apb:apb4_absdef:1.0`의 logical presence는 전부 `illegal`이다. 아래 표는 그 접미사 없는 이름이다. `asicland:if_apb:apb4_absdef:0`부터 `asicland:if_apb:apb4_absdef:9`는 같은 신호를 `이름_번호`로 둔다. presence는 `illegal`이다. `:1`은 `:0`을 extend하고 `:9`까지 직전 번호를 extend한다. `asicland:if_apb:apb4_absdef:last`는 `:9`를 extend하고 `PSLVERR_9`를 illegal로 한 번 적는다. `apb4_rtl:*`는 `last`를 extend한다. `all`은 `PSEL_0`부터 `PSLVERR_9`가 `required`다. version이 logical 소문자인 absDef는 그 신호의 `_0`부터 `_9`만 `required`이고 나머지는 상속된 `illegal`이다. `core`는 `PPROT_n`과 `PSTRB_n`을 `illegal`로 둔다.

| logical | 폭 | master 방향 | `:1.0` presence | `required` (`_0`–`_9`) |
|---|---|---|---|---|
| `PSEL` | 1 | out | `illegal` | `all`, `psel`, `core` |
| `PENABLE` | 1 | out | `illegal` | `all`, `penable`, `core` |
| `PPROT` | 3 | out | `illegal` | `all`, `pprot` |
| `PWRITE` | 1 | out | `illegal` | `all`, `pwrite`, `core` |
| `PSTRB` | 4 | out | `illegal` | `all`, `pstrb` |
| `PADDR` | 32 | out | `illegal` | `all`, `paddr`, `core` |
| `PWDATA` | 32 | out | `illegal` | `all`, `pwdata`, `core` |
| `PRDATA` | 32 | in | `illegal` | `all`, `prdata`, `core` |
| `PREADY` | 1 | in | `illegal` | `all`, `pready`, `core` |
| `PSLVERR` | 1 | in | `illegal` | `all`, `pslverr`, `core` |

`apb_gpio`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_0`다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`이고 `isPresent`는 `IP_ID == n`이다. `apb_timer`, `apb_event_unit`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r`다. logical은 슬롯 번호의 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`이다. `apb_timer`는 `n=2`, `apb_event_unit`는 `n=3`이다. `PADDR`, `PENABLE`, `PWDATA`, `PWRITE`는 `asicland:if_apb:apb4_rtl:core`다. portMap logical은 `이름_0`부터 `이름_9`이고 `isPresent`는 `IP_ID == n`이다. `PPROT_n`과 `PSTRB_n`은 `illegal`이라 portMap에 넣지 않는다. `apb_uart_sv`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_1`다. logical은 `PSEL_1`, `PRDATA_1`, `PREADY_1`, `PSLVERR_1`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`이고 `isPresent`는 `IP_ID == n`이다. `rst_ctrl_unit`의 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_4`다. logical은 `PSEL_4`, `PRDATA_4`, `PREADY_4`, `PSLVERR_4`다. `PADDR_n`은 이 absDef에 없다. `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `asicland:if_apb:apb4_rtl:paddr`, `penable`, `pwrite`, `pwdata`의 `이름_0`부터 `이름_9`이고 `isPresent`는 `IP_ID == n`이다. `aignacio:ip:ahb3lite_apb_bridge:1.0`의 `apb`는 `asicland:if_apb:apb4_rtl:all`이다. `PADDR_0`부터 `PADDR_9`는 `isPresent` 없이 항상 연다. 그 인터페이스의 나머지 `이름_n`은 `IP_ID == n`이다.

슬레이브 물리 `PADDR`는 16비트(`APB_ADDR_WIDTH`)다. portMap의 physical port 폭은 16이고, logical은 32다. 상위 비트를 임의로 자르거나 이어 붙이는 표현을 추가하지 않는다. 폭 차이는 포트 벡터에 드러나게 둔다.

`apb_mux`의 `mst`는 `asicland:if_apb:apb4_rtl:dec_r_0` slave다. logical은 `PSEL_0`, `PRDATA_0`, `PREADY_0`, `PSLVERR_0`다. `slv`는 `asicland:if_apb:apb4_rtl:dec_r` master 하나다. logical `n`은 `PSEL_n`, `PRDATA_n`, `PREADY_n`, `PSLVERR_n`이다. 이 SoC의 `n`은 0부터 4다. `n=0`은 `gpio`, `n=1`은 `apb_uart`, `n=2`는 `apb_timer`, `n=3`은 `apb_event_unit`, `n=4`는 `rst_ctrl`이다. 두 absDef에 `PADDR`는 없다. `MST_PADDR`, `slv_addr`, `slv_mask`는 ad-hoc이다.

브리지 `decode`는 `asicland:if_apb:apb4_rtl:dec_r_0` master이고 `apb_bus.mst`와 interconnection `apb_decode_mst`다. `gpio`, `apb_uart`, `apb_timer`, `apb_event_unit`의 `PADDR`/`PENABLE`/`PWRITE`/`PWDATA`는 mux가 아니라 브리지의 `apb4_rtl` master에 ad-hoc으로 연결한다. `rst_ctrl`의 `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 포트별 interconnection이다. 목록은 [06-design-connections.md](06-design-connections.md)다.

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
| absDef | `asicland:if_intr:gpio:gpio0` |
| absDef | `asicland:if_intr:uart:1.0` |
| absDef | `asicland:if_intr:uart:uart0` |
| absDef | `asicland:if_intr:timer_4irq:1.0` |

`n`은 0부터 3이다. `absdef_ip1`은 `absdef_ip0`을 extend하고, 그 다음도 직전 absDef를 extend한다. `gpio`, `uart`, `timer_4irq`는 `absdef_ip3`를 extend한다.

| logical | 폭 | master 방향 | `absdef_ip*` presence | 사용 absDef에서 |
|---|---|---|---|---|
| `gpio{n}` | 1 | out | `illegal` | `gpio`에서 `required` |
| `uart{n}` | 1 | out | `illegal` | `uart`에서 `required` |
| `timer{n}_0`–`timer{n}_3` | 1 | out | `illegal` | `timer_4irq`에서 `required` |

이 SoC 물리 포트는 `gpio0` ← `interrupt`, `uart0` ← `event_o`, `timer0_0`–`timer0_3` ← `irq_o[3:0]`이다. `apb_gpio`의 `irq`는 `asicland:if_intr:gpio:gpio0`이고 required는 `gpio0`뿐이다. `apb_uart_sv`의 `irq`는 `asicland:if_intr:uart:uart0`이고 required는 `uart0`뿐이다. 핀이 없는 `required` logical은 portMap에 넣지 않는다.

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
| absDef | `aignacio:if_wire:ri5cy_mem_master:read` |
| absDef | `aignacio:if_wire:ri5cy_mem_slave:1.0` |

`ri5cy_mem_master`는 requester가 master다. `riscv_core_i`의 `instr`은 `aignacio:if_wire:ri5cy_mem_master:read`다. `i_dm_top`의 master 포트와 `debug_unit_ahb_master`, `riscv_core_i`의 `data`, `instr_ahb`, `data_ahb`는 `aignacio:if_wire:ri5cy_mem_master:1.0`이다.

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
