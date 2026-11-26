# `filter_oor`

flat component. VLNV `aignacio:ip:filter_oor:1.0`. `platform` `ri5cy_ahb_wrapper` 인스턴스 `ahb_instr_filter`, `ahb_data_filter`. component는 하나다.

`chip` `riscv_soc`의 직접 인스턴스가 아니다. 파라미터는 없다. `config_soc.v`의 `AHB_SLAVES_NUM`과 `ahb_addr`를 읽는다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `addr_i` | in | 32 |
| `input_sel_i` | in | 1 |
| `valid_o` | out | 1 |
| `error_o` | out | 1 |

## IP-XACT 버스

버스 인터페이스는 없다. 네 포트는 ad-hoc다. 주소 창 비교를 새 busDef로 만들지 않는다.

`addr_i`는 변환기 `haddr_o`와 같은 넷이다. `input_sel_i`는 변환기 `hsel_o`다. `valid_o`가 래퍼의 `hsel_o`다. `error_o`는 RTL에서 다른 포트에 붙지 않는다.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다.

| 파일 | 역할 |
|---|---|
| `ips/utils/filter_oor.sv` | 이 모듈 |
| `tb/inc/config_soc.v` | `` `include ``. include 파일 |

이 파일은 `aignacio:platform:ri5cy_ahb_wrapper:1.0`의 fileSet에 넣지 않는다.
