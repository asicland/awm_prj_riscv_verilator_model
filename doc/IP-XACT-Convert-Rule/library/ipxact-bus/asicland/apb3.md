# `asicland:if_apb:apb:1.0`

AWorldMagic User Manual의 Asicland Bus Model `if_apb`를 따른다. 이 SoC의 APB fabric은 전부 **apb3**다. `apb3_*`와 `apb4_*` logical 이름은 서로 다르므로 한 interconnection에 섞지 않는다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_apb` |
| name | `apb` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_apb/apb/1.0/apb.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `true` |

initiator/bridge가 master, target peripheral이 slave다. 클록과 리셋은 이 버스에 없다.

## 상속

```
absDef asicland:if_apb:absdef_ip:0
  -> absDef asicland:if_apb:absdef_ip:1
  -> absDef asicland:if_apb:absdef_ip:2
  -> absDef asicland:if_apb:absdef_last:1.0
  -> apb3 / apb4 / apb5 블록 absDef
```

`absdef_ip:{n}`의 logical presence는 전부 `illegal`이다. 인스턴스 번호는 `00`, `01`, `02`다. `absdef_last:1.0`은 `absdef_ip:2`를 extend하고 validator용으로 마지막 포트 하나를 `illegal`로 다시 적는다. 블록 absDef는 `absdef_last:1.0`을 extend하고 해당 logical만 `required`다.

파일 이름은 `{name}.absDef.{version}.xml`이다. 폴더는 absDef 자신의 VLNV다.

| absDef | 파일 |
|---|---|
| `asicland:if_apb:absdef_ip:0` | `rvm_awm/library/asicland/if_apb/absdef_ip/0/absdef_ip.absDef.0.xml` |
| `asicland:if_apb:absdef_ip:1` | `rvm_awm/library/asicland/if_apb/absdef_ip/1/absdef_ip.absDef.1.xml` |
| `asicland:if_apb:absdef_ip:2` | `rvm_awm/library/asicland/if_apb/absdef_ip/2/absdef_ip.absDef.2.xml` |
| `asicland:if_apb:absdef_last:1.0` | `rvm_awm/library/asicland/if_apb/absdef_last/1.0/absdef_last.absDef.1.0.xml` |
| `asicland:if_apb:apb3:a0` | `rvm_awm/library/asicland/if_apb/apb3/a0/apb3.absDef.a0.xml` |
| `asicland:if_apb:apb3:PSEL0` | `rvm_awm/library/asicland/if_apb/apb3/PSEL0/apb3.absDef.PSEL0.xml` |
| `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_w/ahb_to_apb.absDef.if_apb_w.xml` |
| `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `rvm_awm/library/aignacio/riscv_soc/ahb_to_apb/if_apb_r/ahb_to_apb.absDef.if_apb_r.xml` |
| `aignacio:riscv_soc:apb_bus:if_apb_r` | `rvm_awm/library/aignacio/riscv_soc/apb_bus/if_apb_r/apb_bus.absDef.if_apb_r.xml` |

블록 absDef는 매뉴얼 VLNV 표 전부다. apb3 36개, apb4 44개, apb5 52개.

## apb3 logical

`n`은 `00`이다. 이 SoC의 한 busInterface는 인스턴스 `00` 절단을 쓴다.

| logical | 폭 | master 방향 | slave 방향 | `a0` presence |
|---|---|---|---|---|
| `apb3_00_PSEL` | 1 | out | in | `required` |
| `apb3_00_PENABLE` | 1 | out | in | `required` |
| `apb3_00_PWRITE` | 1 | out | in | `required` |
| `apb3_00_PADDR` | 32 | out | in | `required` |
| `apb3_00_PWDATA` | 32 | out | in | `required` |
| `apb3_00_PRDATA` | 32 | in | out | `required` |
| `apb3_00_PREADY` | 1 | in | out | `required` |
| `apb3_00_PSLVERR` | 1 | in | out | `required` |

단일 신호 absDef는 그 logical만 `required`다.

| absDef | required |
|---|---|
| `asicland:if_apb:apb3:PSEL0` | `apb3_00_PSEL` |
| `asicland:if_apb:apb3:PENABLE0` | `apb3_00_PENABLE` |
| `asicland:if_apb:apb3:PWRITE0` | `apb3_00_PWRITE` |
| `asicland:if_apb:apb3:PADDR0` | `apb3_00_PADDR` |
| `asicland:if_apb:apb3:PWDATA0` | `apb3_00_PWDATA` |
| `asicland:if_apb:apb3:PRDATA0` | `apb3_00_PRDATA` |
| `asicland:if_apb:apb3:PREADY0` | `apb3_00_PREADY` |
| `asicland:if_apb:apb3:PSLVERR0` | `apb3_00_PSLVERR` |
| `asicland:if_apb:apb3:a0` | 위 8신호 |

## 이 SoC portMap

한 busInterface는 absDef 하나만 참조한다. 이 SoC의 broadcast는 `if_apb_w`, decode/응답은 `if_apb_r`다. mux `MST_PADDR`만 `asicland:if_apb:apb3:PADDR0`다.

프로젝트 absDef:

| absDef | required |
|---|---|
| `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWRITE`, `apb3_00_PWDATA`, `apb3_00_PENABLE`, `apb3_00_PADDR` |
| `aignacio:riscv_soc:ahb_to_apb:if_apb_r` | `apb3_00_PRDATA`, `apb3_00_PSLVERR`, `apb3_00_PSEL`, `apb3_00_PREADY` |
| `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL`, `apb3_00_PRDATA`, `apb3_00_PREADY`, `apb3_00_PSLVERR` |

APB 슬레이브 (`apb_gpio`, `apb_uart_sv`, `apb_timer`, `apb_event_unit`, `rst_ctrl_unit`):

| 인터페이스 | absDef | logical | 물리 |
|---|---|---|---|
| `if_apb_w` | `aignacio:riscv_soc:ahb_to_apb:if_apb_w` | `apb3_00_PWRITE`, `apb3_00_PWDATA`, `apb3_00_PENABLE`, `apb3_00_PADDR` | `PWRITE`, `PWDATA`, `PENABLE`, `PADDR` |
| `if_apb_r` | `aignacio:riscv_soc:apb_bus:if_apb_r` | `apb3_00_PSEL`, `apb3_00_PRDATA`, `apb3_00_PREADY`, `apb3_00_PSLVERR` | `PSEL`, `PRDATA`, `PREADY`, `PSLVERR` |

`memoryMapRef` `mem`은 `if_apb_w`에 둔다. gpio/uart/timer/event의 `PADDR` 물리 폭은 design에서 16이고 logical 폭은 32다. rst_ctrl `PADDR` 물리 폭은 32다. `IP_ID == n` 다중 매핑은 쓰지 않는다.

`apb_mux` slave `if_apb_r`는 `aignacio:riscv_soc:ahb_to_apb:if_apb_r`이고 물리는 `MST_*`다. `paddr`는 `asicland:if_apb:apb3:PADDR0`이고 물리는 `MST_PADDR`다. master는 `slv0_if_apb_r` … `slv4_if_apb_r`이고 absDef는 `aignacio:riscv_soc:apb_bus:if_apb_r`다. `n=0` gpio, `n=1` uart, `n=2` timer, `n=3` event, `n=4` rst_ctrl.

브리지 `apb`는 `asicland:if_apb:apb3:a0` master다. `PPROT`와 `PSTRB`는 portMap에 넣지 않는다. 브리지 `if_apb_w`/`if_apb_r`는 각각 `aignacio:riscv_soc:ahb_to_apb:if_apb_w`/`if_apb_r` master다.
