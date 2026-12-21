# busDef와 absDef 목록

공통 `asicland:if_*` 버스는 [08-asicland-if-bus.md](08-asicland-if-bus.md)에 있다. 그 버스는 `rvm_awm/library/asicland/`에 이미 있으므로 이 문서에서 정의하지 않는다. 클록, 리셋, 단방향 와이어의 interconnection은 그 버스를 쓴다.

이 문서는 이 SoC가 쓰는 버스 중 08에 없는 것을 적는다. AHB3-Lite와 APB3는 `rvm_awm/library/asicland/`에 이미 있다. IRQ, event의 vendor는 `asicland`다. DMI, RI5CY, APU, 프로젝트 absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`의 vendor는 `aignacio`다. 이 표와 08에 없는 버스는 만들지 않는다. absDef의 `ipxact:name`에는 `.absDef`를 붙이지 않는다.

방향은 initiator를 master로 본다. `onMaster` 방향을 적고, `onSlave`는 그 반대다. 폭은 `config_soc.v` 기본값이다.

## AHB3-Lite

신호, `ahb_dummy`에서 빼는 클록·리셋, portMap, extend는 [library/ipxact-bus/asicland/ahb3lite.md](../library/ipxact-bus/asicland/ahb3lite.md)다. 이 버스는 `rvm_awm/library/asicland/if_ahb/`에 이미 있으므로 다시 만들지 않는다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_ahb:ahb:1.0` |
| absDef | `asicland:if_ahb:absdef_ip:0` |
| absDef | `asicland:if_ahb:absdef_ip:1` |
| absDef | `asicland:if_ahb:absdef_ip:2` |
| absDef | `asicland:if_ahb:absdef_last:1.0` |
| absDef | `asicland:if_ahb:ahb3lite:a0` |
| absDef | `asicland:if_ahb:ahb3lite:HSEL0` |
| absDef | `asicland:if_ahb:ahb3lite:HADDR0` |
| absDef | `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` |

`absdef_ip:{n}`의 logical presence는 전부 `illegal`이다. 블록 absDef는 `absdef_last:1.0`을 extend하고 해당 logical만 `required`다. 전체 AHB 인터페이스는 `asicland:if_ahb:ahb3lite:a0`이다. `filter_oor.haddr`는 `HADDR0`, `filter_oor.hsel_*`와 `ri5cy_to_ahb.hsel`는 `HSEL0`이다. `ri5cy_to_ahb.ahb`는 프로젝트 absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`다.

| logical | 폭 | master 방향 | `absdef_ip*` presence | `a0` presence |
|---|---|---|---|---|
| `ahb3lite_00_HSEL` | 1 | out | `illegal` | `required` |
| `ahb3lite_00_HADDR` | 32 | out | `illegal` | `required` |
| `ahb3lite_00_HWDATA` | 32 | out | `illegal` | `required` |
| `ahb3lite_00_HRDATA` | 32 | in | `illegal` | `required` |
| `ahb3lite_00_HWRITE` | 1 | out | `illegal` | `required` |
| `ahb3lite_00_HSIZE` | 3 | out | `illegal` | `required` |
| `ahb3lite_00_HBURST` | 3 | out | `illegal` | `required` |
| `ahb3lite_00_HPROT` | 4 | out | `illegal` | `required` |
| `ahb3lite_00_HTRANS` | 2 | out | `illegal` | `required` |
| `ahb3lite_00_HMASTLOCK` | 1 | out | `illegal` | `required` |
| `ahb3lite_00_HREADY` | 1 | out | `illegal` | `required` |
| `ahb3lite_00_HREADYOUT` | 1 | in | `illegal` | `required` |
| `ahb3lite_00_HRESP` | 1 | in | `illegal` | `required` |

`ahb_dummy`와 `ahb3lite_sram1rw`에는 `HMASTLOCK` 포트가 없다. 그 `ahb`는 `asicland:if_ahb:ahb3lite:a0`이고, `HMASTLOCK` portMap만 생략한다.

## APB3

신호, 클록·리셋으로 빼는 포트, portMap은 [library/ipxact-bus/asicland/apb3.md](../library/ipxact-bus/asicland/apb3.md)다. 이 SoC APB fabric은 전부 apb3다. 이 버스는 `rvm_awm/library/asicland/if_apb/`에 이미 있으므로 다시 만들지 않는다.

| 종류 | VLNV |
|---|---|
| busDef | `asicland:if_apb:apb:1.0` |
| absDef | `asicland:if_apb:absdef_ip:0` |
| absDef | `asicland:if_apb:absdef_ip:1` |
| absDef | `asicland:if_apb:absdef_ip:2` |
| absDef | `asicland:if_apb:absdef_last:1.0` |
| absDef | `asicland:if_apb:apb3:a0` |
| absDef | `asicland:if_apb:apb3:PSEL0` |
| absDef | `asicland:if_apb:apb3:PENABLE0` |
| absDef | `asicland:if_apb:apb3:PWRITE0` |
| absDef | `asicland:if_apb:apb3:PADDR0` |
| absDef | `asicland:if_apb:apb3:PWDATA0` |
| absDef | `asicland:if_apb:apb3:PRDATA0` |
| absDef | `asicland:if_apb:apb3:PREADY0` |
| absDef | `asicland:if_apb:apb3:PSLVERR0` |
| absDef | `aignacio:riscv_soc:ahb_to_apb:if_apb_w` |
| absDef | `aignacio:riscv_soc:ahb_to_apb:if_apb_r` |
| absDef | `aignacio:riscv_soc:apb_bus:if_apb_r` |

`absdef_ip:{n}`의 logical presence는 전부 `illegal`이다. 블록 absDef는 `absdef_last:1.0`을 extend하고 해당 logical만 `required`다. 한 busInterface는 absDef 하나만 참조한다. 이 SoC의 broadcast는 `if_apb_w`, decode/응답은 `if_apb_r`다. mux `MST_PADDR`만 `asicland:if_apb:apb3:PADDR0`다.

| logical | 폭 | master 방향 | `absdef_ip*` presence | `a0` presence |
|---|---|---|---|---|
| `apb3_00_PSEL` | 1 | out | `illegal` | `required` |
| `apb3_00_PENABLE` | 1 | out | `illegal` | `required` |
| `apb3_00_PWRITE` | 1 | out | `illegal` | `required` |
| `apb3_00_PADDR` | 32 | out | `illegal` | `required` |
| `apb3_00_PWDATA` | 32 | out | `illegal` | `required` |
| `apb3_00_PRDATA` | 32 | in | `illegal` | `required` |
| `apb3_00_PREADY` | 1 | in | `illegal` | `required` |
| `apb3_00_PSLVERR` | 1 | in | `illegal` | `required` |

APB 슬레이브의 `if_apb_w`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_w`다. `if_apb_r`는 `aignacio:riscv_soc:apb_bus:if_apb_r`다. `IP_ID == n` 다중 매핑은 쓰지 않는다.

gpio/uart/timer/event 물리 `PADDR`는 16비트(`APB_ADDR_WIDTH`)다. portMap의 physical port 폭은 16이고, logical은 32다. 상위 비트를 임의로 자르거나 이어 붙이는 표현을 추가하지 않는다. 폭 차이는 포트 벡터에 드러나게 둔다.

`apb_mux` slave `if_apb_r`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_r`다. `paddr`는 `asicland:if_apb:apb3:PADDR0`이고 물리는 `MST_PADDR`다. master는 `slv0_if_apb_r`부터 `slv4_if_apb_r`다. `n=0`은 `gpio`, `n=1`은 `apb_uart`, `n=2`는 `apb_timer`, `n=3`은 `apb_event_unit`, `n=4`는 `rst_ctrl`이다. `slv_addr`, `slv_mask`는 ad-hoc이다.

브리지 `apb`는 `asicland:if_apb:apb3:a0` master다. `PPROT`와 `PSTRB`는 portMap에 넣지 않는다. 브리지 `if_apb_w`/`if_apb_r`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_w`/`if_apb_r` master다. 목록은 [06-design-connections.md](06-design-connections.md)다.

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
