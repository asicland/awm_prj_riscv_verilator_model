# `asicland:if_intr:intr:1.0`

flat component의 인터럽트만 이 버스에 넣는다. 출처는 [apb_gpio.md](../component/apb_gpio.md), [apb_uart_sv.md](../component/apb_uart_sv.md), [apb_timer.md](../component/apb_timer.md)다. `wire_mosi`로 바꾸지 않는다. event unit의 `irq_i`와 `irq_o`는 [event.md](event.md)다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_intr` |
| name | `intr` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_intr/intr/1.0/intr.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `false` |

absDef version은 `1.0`이다. `busType`은 위 busDef다. `ipxact:name`에는 `.absDef`를 붙이지 않는다. 번호는 IP 인스턴스 번호다. `absdef_ip1`은 `absdef_ip0`을 extend한다. `absdef_ip2`는 `absdef_ip1`, `absdef_ip3`는 `absdef_ip2`를 extend한다. 자기 파일에 적는 logical은 그 번호의 IP만이다.

| absDef | 파일 | 자기 logical의 인스턴스 |
|---|---|---|
| `asicland:if_intr:absdef_ip0:1.0` | `rvm_awm/library/asicland/if_intr/absdef_ip0/1.0/absdef_ip0.absDef.1.0.xml` | 0 |
| `asicland:if_intr:absdef_ip1:1.0` | `rvm_awm/library/asicland/if_intr/absdef_ip1/1.0/absdef_ip1.absDef.1.0.xml` | 1 |
| `asicland:if_intr:absdef_ip2:1.0` | `rvm_awm/library/asicland/if_intr/absdef_ip2/1.0/absdef_ip2.absDef.1.0.xml` | 2 |
| `asicland:if_intr:absdef_ip3:1.0` | `rvm_awm/library/asicland/if_intr/absdef_ip3/1.0/absdef_ip3.absDef.1.0.xml` | 3 |

`absdef_ip0`부터 `absdef_ip3`까지 logical의 presence는 전부 `illegal`이다. `onMaster`와 `onSlave` 모두 `illegal`이다. 인터럽트 소스가 master다. 방향은 `onMaster`가 out이고 `onSlave`는 그 반대다. 폭은 비트마다 1이다. `n`은 0, 1, 2, 3이다.

| logical | 폭 | master 방향 | 이 SoC에서 연결하는 물리 포트 |
|---|---|---|---|
| `gpio{n}` | 1 | out | `n=0`일 때 `apb_gpio`의 `interrupt` |
| `uart{n}` | 1 | out | `n=0`일 때 `apb_uart_sv`의 `event_o` |
| `timer{n}_0` | 1 | out | `n=0`일 때 `apb_timer`의 `irq_o[0]` |
| `timer{n}_1` | 1 | out | `n=0`일 때 `irq_o[1]` |
| `timer{n}_2` | 1 | out | `n=0`일 때 `irq_o[2]` |
| `timer{n}_3` | 1 | out | `n=0`일 때 `irq_o[3]` |

이 SoC의 component는 `absdef_ip*`를 직접 쓰지 않는다. 아래 absDef가 `asicland:if_intr:absdef_ip3:1.0`을 extend하고, 자기 그룹만 presence를 `required`로 바꾼다. 나머지 logical은 상속된 `illegal`이다.

| absDef | extend | `required` |
|---|---|---|
| `asicland:if_intr:gpio:1.0` | `absdef_ip3` | `gpio0`, `gpio1`, `gpio2`, `gpio3` |
| `asicland:if_intr:gpio:gpio0` | `absdef_ip3` | `gpio0`. `gpio1`, `gpio2`, `gpio3`는 상속된 `illegal` |
| `asicland:if_intr:uart:1.0` | `absdef_ip3` | `uart0`, `uart1`, `uart2`, `uart3` |
| `asicland:if_intr:uart:uart0` | `absdef_ip3` | `uart0`. `uart1`, `uart2`, `uart3`는 상속된 `illegal` |
| `asicland:if_intr:timer_4irq:1.0` | `absdef_ip3` | `timer{n}_0`, `timer{n}_1`, `timer{n}_2`, `timer{n}_3`. `n`은 0부터 3 |
| `asicland:if_intr:timer_4irq:timer0` | `absdef_ip3` | `timer0_0`, `timer0_1`, `timer0_2`, `timer0_3`. `timer1`부터 `timer3`는 상속된 `illegal` |

파일은 각 absDef의 VLNV 폴더다.

| absDef | 파일 |
|---|---|
| `asicland:if_intr:gpio:1.0` | `rvm_awm/library/asicland/if_intr/gpio/1.0/gpio.absDef.1.0.xml` |
| `asicland:if_intr:gpio:gpio0` | `rvm_awm/library/asicland/if_intr/gpio/gpio0/gpio.absDef.gpio0.xml` |
| `asicland:if_intr:uart:1.0` | `rvm_awm/library/asicland/if_intr/uart/1.0/uart.absDef.1.0.xml` |
| `asicland:if_intr:uart:uart0` | `rvm_awm/library/asicland/if_intr/uart/uart0/uart.absDef.uart0.xml` |
| `asicland:if_intr:timer_4irq:1.0` | `rvm_awm/library/asicland/if_intr/timer_4irq/1.0/timer_4irq.absDef.1.0.xml` |
| `asicland:if_intr:timer_4irq:timer0` | `rvm_awm/library/asicland/if_intr/timer_4irq/timer0/timer_4irq.absDef.timer0.xml` |

`ipxact:name`은 `gpio`, `uart`, `timer_4irq`다.

## portMap

이 SoC는 인스턴스 0만 있다. `rx_i`와 `tx_o`는 이 버스가 아니다. `required`인데 핀이 없는 logical은 portMap에 넣지 않는다.

| component | abstraction | 인터페이스 | role | logical |
|---|---|---|---|---|
| `aignacio:ip:apb_gpio:1.0` | `asicland:if_intr:gpio:gpio0` | `irq` | master | `gpio0` |
| `aignacio:ip:apb_uart_sv:1.0` | `asicland:if_intr:uart:uart0` | `irq` | master | `uart0` |
| `aignacio:ip:apb_timer:1.0` | `asicland:if_intr:timer_4irq:timer0` | `irq` | master | `timer0_0`–`timer0_3` |
