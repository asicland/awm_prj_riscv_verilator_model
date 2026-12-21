# clock flow

클럭은 물리적으로는 핀 하나로 퍼지고, IP-XACT에서는 같은 busDef `asicland:if_clock:clock:1.0` 위에서 논리 이름으로 이어진다. IP-XACT design에서는 hier `core_clk`가 CPU·AHB 쪽 클럭을, hier `periph_clk`가 gpio·uart·timer 클럭을 연다.

## 1. 물리 흐름 (RTL)

보드/시뮬 입력은 `clk_sys`다. FPGA 쪽 `artix_wrapper`에서 MMCM이 이 입력을 받아 `core_clk`와 `periph_clk`를 만든다.

```text
clk_sys
  └─ mmcm
       ├─ core_clk   → riscv_soc.core_clk
       └─ periph_clk → riscv_soc.periph_clk
```

`riscv_soc.sv` 안에서는 `USE_SAME_CLOCK_CORE_PERIPH`가 어느 핀을 쓸지 고른다.

- CPU, debug, rstgen, AHB fabric, SRAM: 항상 `core_clk`
- APB bridge `PCLK`, `apb_mux`, GPIO/UART/timer/event/rst_ctrl: `USE_SAME_CLOCK_CORE_PERIPH ? core_clk : periph_clk`

칩 component 기본값은 `1`이라 RTL에서는 주변장치도 `core_clk`다. FPGA wrapper는 `0`이라 주변장치가 `periph_clk`를 쓴다.

`gpio.clk`를 예로 들면, RTL 핀 `HCLK`는 위 mux 결과에 붙는다. IP-XACT design에서는 그 인터페이스가 interconnection `periph_clk`에 들어 있다.

## 2. IP-XACT 논리 흐름

모든 클럭 인터페이스의 busDef는 `asicland:if_clock:clock:1.0`이다. 방향은 마스터 `out`, 슬레이브 `in`이다. 새 모델에는 `clk_en`이 없다.

칩 핀 `core_clk`는 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:core_clk`를 쓴다. 칩 핀 `periph_clk`는 프로젝트 absDef `aignacio:riscv_soc:riscv_soc:peri_clk`를 쓴다. 각 absDef는 해당 핀이 여는 논리 클럭만 required로 열고, 같은 물리 핀에 묶는다.

hier `core_clk` (`aignacio:riscv_soc:riscv_soc:core_clk`):

| 논리 이름 | 받는 쪽 |
|---|---|
| `system_00_sync_clk` | `i_rstgen_main.clk` |
| `cpu_00_hclk` | `riscv_cpu`, `i_dmi_jtag`, `i_dm_top`, debug AHB |
| `cpu_00_ahb_bus_hclk` | interconnect, ROM, dummy, bridge `HCLK` |
| `cpu_00_apb_ss_hclk` | bridge `PCLK`, `apb_bus` |
| `sfr_00_pclk` | `apb_event_unit` |
| `sfr_01_pclk` | `rst_ctrl` |
| `sram_00_hclk` | `instr_ram`, `data_ram` |

hier `periph_clk` (`aignacio:riscv_soc:riscv_soc:peri_clk`):

| 논리 이름 | 받는 쪽 |
|---|---|
| `uart_00_pclk` | `apb_uart` |
| `gpio_00_pclk` | `gpio` |
| `timer_00_pclk` | `apb_timer` |

leaf는 RTL 핀에 맞는 단일 클럭 absDef만 연다.

- `component aignacio:ip:apb_gpio:1.0` `HCLK` → `asicland:if_clock:gpio:pclk0` / `gpio_00_pclk`
- `component aignacio:ip:apb_uart_sv:1.0` `CLK` → `asicland:if_clock:uart:pclk0` / `uart_00_pclk`
- `component aignacio:platform:ri5cy_ahb_wrapper:1.0` `core_clk` → `asicland:if_clock:cpu:hclk0` / `cpu_00_hclk`

`design aignacio:chip:riscv_soc.design:1.0`에는 클럭 interconnection이 두 개 있다. interconnection `core_clk`는 hier `core_clk`와 CPU·AHB 쪽 leaf `clk`를 묶는다. interconnection `periph_clk`는 hier `periph_clk`와 `gpio.clk`, `apb_uart.clk`, `apb_timer.clk`를 묶는다. hier 쪽은 논리 이름을 여러 개 열고, leaf는 그중 자기 이름 하나만 연다. 같은 논리 이름이 만나면 그 클럭이 이어진다.

```text
hier core_clk  (aignacio:riscv_soc:riscv_soc:core_clk)
  cpu_00_hclk   ── interconnection core_clk ──  riscv_cpu.clk (cpu:hclk0)

hier periph_clk  (aignacio:riscv_soc:riscv_soc:peri_clk)
  gpio_00_pclk  ── interconnection periph_clk ──  gpio.clk (gpio:pclk0)
  uart_00_pclk  ── interconnection periph_clk ──  apb_uart.clk (uart:pclk0)
  timer_00_pclk ── interconnection periph_clk ──  apb_timer.clk (timer:pclk0)
```

## 3. wrapper 안쪽

`riscv_cpu`는 계층 component다. 바깥 `clk`는 `cpu_00_hclk`이고, 안쪽 design이 같은 논리 이름으로 다시 나눈다.

- `riscv_core_i.clk`
- `instr_ahb.clk`
- `data_ahb.clk`

셋 다 `asicland:if_clock:cpu:hclk0`이다. `clk_en_i` / `clock_en_i`는 클럭 버스가 아니라 ad-hoc다.

## 4. artix 경계

`component aignacio:system:artix_wrapper:1.0`의 `clk_sys`는 `asicland:if_clock:system:main_clk0` / `system_00_main_clk`다. MMCM은 component가 아니라서, `clk_sys` → `riscv.core_clk`/`periph_clk`는 design interconnection이 아니라 RTL glue다.

`ip_clock` splitter/combiner와 `ip_xclk` 변환기는 라이브러리에만 있고, 현재 `riscv_soc` design 인스턴스에는 없다.
