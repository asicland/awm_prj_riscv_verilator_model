# `asicland:if_event:event:1.0`

`apb_event_unit`의 `irq_i`와 `irq_o`만 이 버스에 넣는다. 출처는 [apb_event_unit.md](../component/apb_event_unit.md)다. GPIO, UART, timer 인터럽트는 [intr.md](intr.md)다. `event_i`와 CPU `irq_id` 인코더는 이 버스가 아니다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_event` |
| name | `event` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_event/event/1.0/event.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `false` |

absDef version은 `1.0`이다. `busType`은 위 busDef다. `ipxact:name`은 `absdef_ip0`처럼 `.absDef`를 붙이지 않는다. 번호는 IP 인스턴스 번호다. `if_reset`의 `absdef_ip0`, `absdef_ip1`, `absdef_ip2`와 같다. 각 absDef 안에 event irq와 event ok가 있다. `event0`은 인스턴스 0, `event1`은 인스턴스 1이다.

`absdef_ip1`은 `absdef_ip0`을 extend한다. `absdef_ip2`는 `absdef_ip1`, `absdef_ip3`는 `absdef_ip2`를 extend한다. 자기 파일에 적는 logical은 그 번호만이다.

| absDef | 파일 | 자기 logical의 인스턴스 |
|---|---|---|
| `asicland:if_event:absdef_ip0:1.0` | `rvm_awm/library/asicland/if_event/absdef_ip0/1.0/absdef_ip0.absDef.1.0.xml` | 0 |
| `asicland:if_event:absdef_ip1:1.0` | `rvm_awm/library/asicland/if_event/absdef_ip1/1.0/absdef_ip1.absDef.1.0.xml` | 1 |
| `asicland:if_event:absdef_ip2:1.0` | `rvm_awm/library/asicland/if_event/absdef_ip2/1.0/absdef_ip2.absDef.1.0.xml` | 2 |
| `asicland:if_event:absdef_ip3:1.0` | `rvm_awm/library/asicland/if_event/absdef_ip3/1.0/absdef_ip3.absDef.1.0.xml` | 3 |

event irq의 소스가 master다. event ok도 소스가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. presence는 optional이다. 폭은 비트마다 1이다. `n`은 0, 1, 2, 3이다. `k`는 0부터 31이다.

| logical | 폭 | master 방향 | 이 SoC에서 연결하는 물리 포트 |
|---|---|---|---|
| `event{n}_irq_ik` | 1 | out | `n=0`일 때 `apb_event_unit`의 `irq_i[k]` |
| `event{n}_irq_ok` | 1 | out | `n=0`일 때 `irq_o[k]` |

이 SoC는 인스턴스 0만 있다. abstraction은 `asicland:if_event:absdef_ip0:1.0`이다.

## portMap

| component | 인터페이스 | role | logical |
|---|---|---|---|
| `aignacio:ip:apb_event_unit:1.0` | `irq_in` | slave | `event0_irq_ik` |
| `aignacio:ip:apb_event_unit:1.0` | `irq_out` | master | `event0_irq_ok` |

`irq_in`은 `event0_irq_ik`만, `irq_out`은 `event0_irq_ok`만 portMap한다. `n`이 1 이상인 logical은 이 SoC portMap에 넣지 않는다.
