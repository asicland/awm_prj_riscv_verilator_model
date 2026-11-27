# `filter_oor`

flat component. VLNV `aignacio:ip:filter_oor:1.0`. `platform` `ri5cy_ahb_wrapper` 인스턴스 `ahb_instr_filter`, `ahb_data_filter`. component는 하나다.

`chip` `riscv_soc`의 직접 인스턴스가 아니다. 파라미터는 없다. `config_soc.v`의 `AHB_SLAVES_NUM`과 `ahb_addr`를 읽는다.

## 용도

AHB 인터커넥트는 주소가 어떤 슬레이브 창에도 없으면 응답을 내지 않는다. CPU는 `HREADY`를 기다리며 멈춘다. 이 모듈은 그 주소를 걸러 래퍼로 나가는 `HSEL`을 막는다.

`addr_i`를 `ahb_addr`의 각 창과 비교한다.

- `input_sel_i`가 1이고 주소가 어느 창 안이면 `valid_o`로 `HSEL`을 통과시킨다.
- `input_sel_i`가 1이고 모든 창 밖이면 `valid_o`는 0이고 `error_o`는 1이다.

`ahb_instr_filter`는 명령 경로, `ahb_data_filter`는 데이터 경로다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `addr_i` | in | 32 |
| `input_sel_i` | in | 1 |
| `valid_o` | out | 1 |
| `error_o` | out | 1 |

## IP-XACT 버스

`addr_i`, `input_sel_i`, `valid_o`는 버스다. `error_o`는 ad-hoc다. 주소 창 비교를 새 busDef로 만들지 않는다. busType은 `asicland:if_ahb:ahb3lite:1.0`이다.

`haddr`는 slave다. absDef는 `asicland:if_ahb:ahb3lite_rtl:haddr`다. `onSlave` 방향이 `addr_i`의 입력과 같다. `HADDR` presence는 required다. 폭은 32다.

`hsel_i`는 slave다. absDef는 `asicland:if_ahb:ahb3lite_rtl:hsel`이다. `onSlave` 방향이 `input_sel_i`의 입력과 같다. `HSEL` presence는 required다.

`hsel_o`는 master다. absDef는 `asicland:if_ahb:ahb3lite_rtl:hsel`이다. `onMaster` 방향이 `valid_o`의 출력과 같다. `HSEL` presence는 required다.

같은 absDef를 인터페이스 둘에 쓴다. `input_sel_i`와 `valid_o`를 한 인터페이스에 넣지 않는다.

| 인터페이스 | role | 물리 포트 | 버스 | logical |
|---|---|---|---|---|
| `haddr` | slave | `addr_i` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:haddr` | `HADDR` |
| `hsel_i` | slave | `input_sel_i` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:hsel` | `HSEL` |
| `hsel_o` | master | `valid_o` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:hsel` | `HSEL` |

`addr_i`는 변환기 `haddr_o`와 같은 넷이다. `input_sel_i`는 변환기 `hsel_o`다. `valid_o`가 래퍼의 `hsel_o`다. `error_o`는 RTL에서 다른 포트에 붙지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/filter_oor.sv` | 이 모듈 |
| `tb/inc/config_soc.v` | `` `include ``. include 파일 |

이 파일은 `aignacio:platform:ri5cy_ahb_wrapper:1.0`의 fileSet에 넣지 않는다.
