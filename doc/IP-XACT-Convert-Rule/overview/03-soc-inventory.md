# SoC 인벤토리

기준 모듈은 `riscv_soc`이다. 아래 인스턴스 이름은 RTL과 같다.

```mermaid
flowchart LR
  pins["top pins"]
  cpu["riscv_cpu"]
  jtag["i_dmi_jtag"]
  dm["i_dm_top"]
  mst["debug_unit_ahb_master"]
  slv["ahb_slave_debug_unit"]
  xbar["ahb_interconnect"]
  rom["ahb_riscv_rom"]
  dump["printf_verilator"]
  iram["instr_ram"]
  dram["data_ram"]
  br["ahb_to_apb"]
  mux["apb_bus"]
  gpio["gpio"]
  uart["apb_uart"]
  timer["apb_timer"]
  ev["apb_event_unit"]
  rst["rst_ctrl"]

  pins --> cpu
  pins --> jtag
  jtag --> dm
  dm --> mst
  slv --> dm
  cpu --> xbar
  mst --> xbar
  xbar --> rom
  xbar --> slv
  xbar --> dump
  xbar --> iram
  xbar --> dram
  xbar --> br
  br --> mux
  mux --> gpio
  mux --> uart
  mux --> timer
  mux --> ev
  mux --> rst
  gpio --> ev
  uart --> ev
  timer --> ev
  ev --> cpu
  rst --> cpu
```

## 최상위 포트

`riscv_soc` 포트다. FPGA 래퍼 포트가 아니다.

| 포트 | 방향 | 폭 | 연결 |
|---|---|---|---|
| `core_clk` | in | 1 | AHB 클록. 기본 파라미터에서는 APB 클록이기도 하다 |
| `periph_clk` | in | 1 | `USE_SAME_CLOCK_CORE_PERIPH=0`일 때 RTL APB 클록. IP-XACT design에서는 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`가 이 핀에 연결된다 |
| `reset_n` | in | 1 | active-low |
| `fetch_enable_i` | in | 1 | CPU와 event unit에 직접 연결 |
| `gpio_out` | out | 12 | `apb_gpio.gpio_out`은 32비트다. RTL은 폭이 다른 채로 연결한다. XML도 그 폭을 유지한다 |
| `gpio_in` | in | 4 | RTL 연결은 `{gpio_in, {28{1'b0}}}`이다. IP의 `gpio_in[31:28]`에 들어가고 `[27:0]`은 0이다 |
| `rx_i` | in | 1 | UART |
| `tx_o` | out | 1 | UART |
| `jtag_tck`, `jtag_tms`, `jtag_tdi`, `jtag_trstn` | in | 1 | `i_dmi_jtag` |
| `jtag_tdo` | out | 1 | `i_dmi_jtag.td_o`. `tdo_oe_o`는 열려 있다 |

## 클록과 리셋

- `HCLK = core_clk`. AHB 쪽 인스턴스의 클록 포트는 전부 `core_clk`다.
- APB 클록 식은 `USE_SAME_CLOCK_CORE_PERIPH ? core_clk : periph_clk`다. IP-XACT design에서는 `ahb_to_apb.clk_apb`, `apb_bus.clk`, `apb_event_unit.clk`, `rst_ctrl.clk`가 hier `core_clk`에 연결되고, `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`는 hier `periph_clk`에 연결된다.
- CPU `core_rstn`은 `reset_n & ndmreset_n`이다. `ndmreset_n`은 `i_rstgen_main` 출력이다.
- `i_rstgen_main` 입력 리셋은 `reset_n & ~ndmreset`이다. `ndmreset`은 `i_dm_top.ndmreset_o`다.
- 나머지 블록의 리셋은 `reset_n`이다.

이 AND/NOT는 `riscv_soc` 안의 glue다. 가짜 게이트 component를 만들지 않는다. design 설명에 식으로 적고, 포트 연결은 ad-hoc으로 남긴다.

## AHB 마스터

번호는 `ahb_master[n]`이다.

| n | 인스턴스 | 역할 |
|---|---|---|
| 0 | `riscv_cpu` | instruction fetch |
| 1 | `riscv_cpu` | data. Verilator `printfbufferReq`도 이 마스터의 `HADDR==32'h1C00_0000 && HWRITE`를 본다 |
| 2 | `debug_unit_ahb_master` | debug system bus |

세 마스터의 `mst_priority`는 RTL에서 1이다.

## AHB 슬레이브와 주소

베이스와 끝은 `config_soc.v`의 `ahb_addr`다. 마스크는 RTL 식 `~(end - base)`다.

| n | 인스턴스 | 베이스 | 끝 | 마스크 | 모듈 |
|---|---|---|---|---|---|
| 0 | `ahb_riscv_rom` | `0x1A000000` | `0x1A00FFFF` | `0xFFFF0000` | `ahb_ri5cy_rom` |
| 1 | `ahb_slave_debug_unit` | `0x1B000000` | `0x1B00FFFF` | `0xFFFF0000` | `ahb_to_ri5cy` |
| 2 | `printf_verilator` | `0x1C000000` | `0x1C00FFFF` | `0xFFFF0000` | `ahb_dummy` |
| 3 | `instr_ram` | `0x20000000` | `0x200FFFFF` | `0xFFF00000` | `ahb3lite_sram1rw` |
| 4 | `data_ram` | `0x30000000` | `0x300FFFFF` | `0xFFF00000` | `ahb3lite_sram1rw` |
| 5 | `ahb_to_apb` | `0x40000000` | `0x400FFFFF` | `0xFFF00000` | `ahb3lite_apb_bridge` |

ROM 창은 64KB, dump와 debug도 64KB, IRAM/DRAM/APB 창은 1MB다. IRAM/DRAM의 `MEM_DEPTH`는 바이트가 아니라 워드 수다. 기본 32KB이면 `(32*1024)/4 = 8192`이다.

`ahb_interconnect`는 `.*`로 마스터/슬레이브 배열에 연결된다. 배열을 인터페이스 3개와 6개로 펼쳐서 적는다.

## APB 슬레이브와 주소

베이스는 `0x40000000 + n*0x10000`, 끝은 베이스+`0xFFFF`, 마스크는 `0xFFFF0000`이다.

| n | 인스턴스 | 베이스 | 모듈 | 비고 |
|---|---|---|---|---|
| 0 | `gpio` | `0x40000000` | `apb_gpio` | `PADDR` 폭은 `APB_ADDR_WIDTH` 16 |
| 1 | `apb_uart` | `0x40010000` | `apb_uart_sv` | Verilator 분기만 |
| 2 | `apb_timer` | `0x40020000` | `apb_timer` | 기본 `TIMER_CNT=2`, `irq_o`는 4비트 |
| 3 | `apb_event_unit` | `0x40030000` | `apb_event_unit` | IRQ 집선 |
| 4 | `rst_ctrl` | `0x40040000` | `rst_ctrl_unit` | `rst_addr_o`가 CPU `boot_addr_i` |

`apb_mux`는 `PSEL` 디코드와 `PRDATA`/`PREADY`/`PSLVERR` 다중화만 한다. RTL에서 `PADDR`, `PENABLE`, `PWRITE`, `PWDATA`는 `ahb_to_apb`의 APB 마스터에서 각 슬레이브로 직접 간다. `PPROT`와 `PSTRB`는 브리지 인터페이스에만 있고 슬레이브에는 없다.

IP-XACT에서는 broadcast를 `if_apb_w`, decode/응답을 `if_apb_r`로 묶는다. mux `paddr`는 `MST_PADDR`만 이어진다. mux가 주소를 재구동한다고 적지 않는다.

## IRQ

event unit 입력은 다음 한 줄이다.

```systemverilog
{3'b0, timer_irq, s_gpio_event, s_uart_event, 23'b0}
```

`timer_irq`는 4비트다. 비트 배치는 MSB부터 다음과 같다.

| 비트 | 소스 |
|---|---|
| `[31:29]` | 0 |
| `[28:25]` | `timer_irq[3:0]` |
| `[24]` | `s_gpio_event` |
| `[23]` | `s_uart_event` |
| `[22:0]` | 0 |

`irq_i`와 `event_i`에 같은 값이 들어간다. `irq_o`는 `irq_signals`다.

CPU에는 `irq_i = |irq_signals`와 `irq_id`가 들어간다. `irq_id`는 `irq_signals`에서 1인 비트 중 인덱스가 가장 큰 값이다. 루프가 낮은 비트부터 덮어쓴다. 이 인코더는 glue다. component로 만들지 않는다.

event unit의 `fetch_enable_o`와 `clk_gate_core_o`는 열려 있다. CPU `fetch_enable_i`는 최상위 포트에서 온다.

## Debug 데이터 경로

`USE_RI5CY_JTAG` 안에서만 존재한다. 첫 생성은 이 매크로가 켜진 구성을 만든다.

- `i_dmi_jtag`와 `i_dm_top` 사이는 DMI다. `dmi_req_t`는 41비트(addr 7 + op 2 + data 32), `dmi_resp_t`는 34비트(data 32 + resp 2)다. 정의는 `ips/riscv-dbg/src/dm_pkg.sv`다.
- `i_dmi_jtag.dmi_rst_no`와 `tdo_oe_o`는 열려 있다.
- `i_dm_top`의 system bus는 `debug_unit_ahb_master`(`ri5cy_to_ahb`)를 거쳐 `ahb_master[2]`가 된다.
- AHB slave 1은 `ahb_slave_debug_unit`(`ahb_to_ri5cy`)을 거쳐 `i_dm_top`의 slave 포트로 간다.
- `dm_gnt = dm_req`와 `dm_rvalid` 플롭은 `riscv_soc` glue다. `dm_top` 포트가 아니다.

`i_dm_top`의 `dmactive_o`, `init_no`는 열려 있다. `testmode_i`와 `test_mode_i`는 0이다. `unavailable_i`는 `SELECTABLE_HARTS`의 반전이다.

## 메모리 백도어

`riscv_soc`의 `writeWordIRAM`와 `writeWordDRAM`은 Verilator가 ELF를 넣는 계층 경로다. IP-XACT 포트가 아니다. component에 포트를 추가하지 않는다. 물리 RAM 깊이와 `TECHNOLOGY("GENERIC")`만 `instr_ram`와 `data_ram` 파라미터로 적는다.

## 레지스터 오프셋의 출처

첫 생성에서 레지스터를 적는 경우는 아래에 한정한다. 비트 필드는 만들지 않는다.

| 블록 | 출처 | 오프셋 |
|---|---|---|
| `apb_gpio` | `ips/apb_gpio/rtl/apb_gpio.sv`의 `` `define REG_* `` | 인덱스 × 4. `PADDIR` 0x00부터 `PADOUTCLR` 0x44까지 파일에 있는 이름만 |
| `apb_uart_sv` | `ips/apb_uart_sv/apb_uart.sv`의 주소 디코드 | 파일을 읽고, 디코드에 있는 오프셋만. 16550 표를 기억으로 채우지 않는다 |
| `apb_timer` | `ips/utils/apb_timer/apb_timer.sv`와 그 서브모듈 | 주소 식이 있으면 그 식만 |
| `apb_event_unit` | `ips/apb_event_unit/include/defines_event_unit.sv` | define에 있는 오프셋만 |
| `rst_ctrl_unit` | `ips/utils/rst_ctrl_unit.sv` | 주소 디코드가 없으면 레지스터 맵을 만들지 않고, 버스 창만 둔다 |
| ROM, dump, SRAM, bridge, interconnect | 레지스터 없음 | addressBlock 없이 버스 창만 |
