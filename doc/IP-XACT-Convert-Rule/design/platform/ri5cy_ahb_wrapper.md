# `ri5cy_ahb_wrapper`

[09-hierarchy.md](../../09-hierarchy.md)의 `platform`이다. 첫 생성에 포함한다. `chip` `riscv_soc` 안의 유일한 하위 design이고, 인스턴스 이름은 `riscv_cpu`다.

RTL은 `rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv`다. vendor는 `aignacio`, library는 `platform`, name은 `ri5cy_ahb_wrapper`, version은 `1.0`이다.

| 객체 | VLNV |
|---|---|
| component | `aignacio:platform:ri5cy_ahb_wrapper:1.0` |
| design | `aignacio:platform:ri5cy_ahb_wrapper.design:1.0` |
| designConfig | `aignacio:platform:ri5cy_ahb_wrapper.designcfg:1.0` |

한 폴더에 세 파일이다. view 이름은 `hierarchy`다. designRef는 위 design이다. leaf용 fileSet은 없다. `tb/wrappers/ri5cy_ahb_wrapper.sv`는 연결의 원본이고 fileSet에 넣지 않는다. 인스턴스 view는 `rtl`이다. designConfig의 designRef는 위 design이다.

## 직접 인스턴스

다섯 개다. 모두 `flat`이다. 파이프라인 스테이지는 `riscv_core` 안에 남긴다.

| 인스턴스 | component |
|---|---|
| `riscv_core_i` | `aignacio:ip:riscv_core:1.0` |
| `instr_ahb` | `aignacio:ip:ri5cy_to_ahb:1.0` |
| `data_ahb` | `aignacio:ip:ri5cy_to_ahb:1.0` |
| `ahb_instr_filter` | `aignacio:ip:filter_oor:1.0` |
| `ahb_data_filter` | `aignacio:ip:filter_oor:1.0` |

`instr_ahb`와 `data_ahb`는 `chip`의 `debug_unit_ahb_master`와 같은 component다. `filter_oor`는 `riscv_soc`의 직접 인스턴스가 아니다. 포트와 Verilog는 [library/component](../../library/component)다.

`riscv_core_i`에 넘기는 파라미터는 래퍼 기본값이다. `SHARED_INT_MULT`만 래퍼에 없고 모듈 기본값 0이다. `instr_ahb`와 `data_ahb`의 `AHB_ADDR_WIDTH`, `AHB_DATA_WIDTH`는 래퍼의 같은 이름 파라미터이고 기본값은 32다.

## design 연결

design VLNV는 `aignacio:platform:ri5cy_ahb_wrapper.design:1.0`이다.

### 클록

버스는 `asicland:if_clock:clock:1.0`, abstraction은 `asicland:if_clock:wire_1ch:1.0`이다. logical `clk`를 연결한다.

hier `clk`에 연결하는 인스턴스: `riscv_core_i.clk`, `instr_ahb.clk`, `data_ahb.clk`. `ahb_instr_filter`와 `ahb_data_filter`에는 클록이 없다.

### 리셋

버스는 `asicland:if_reset:reset:1.0`, abstraction은 `asicland:if_reset:wire:hw`이다. logical `reset_hw`를 연결한다.

hier `rst`에 연결하는 인스턴스: `riscv_core_i.rst`, `instr_ahb.rst`, `data_ahb.rst`. 필터에는 리셋이 없다. `core_rstn`은 active-low다.

### RI5CY 메모리

버스는 `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0`이다.

| interconnection | 쪽 A | 쪽 B |
|---|---|---|
| `instr_mem` | `riscv_core_i.instr` | `instr_ahb.mem` |
| `data_mem` | `riscv_core_i.data` | `data_ahb.mem` |

`riscv_core_i.instr`에는 `we`, `be`, `wdata` 핀이 없다. `instr_ahb`의 그 세 포트는 interconnection에 넣지 않고 ad-hoc 상수다. `we_i`는 0, `be_i`는 `4'hf`, `wdata_i`는 0이다. `data_mem`은 여덟 logical을 모두 잇는다.

### AHB

`ahb_instr_bus`와 `ahb_data_bus`가 명령 AHB와 데이터 AHB를 경계로 내보낸다. busType은 `asicland:if_ahb:ahb3lite:1.0`이다.

`instr_ahb.ahb`와 `data_ahb.ahb`의 absDef는 `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`다. hier `ahb_instr`과 `ahb_data`는 `asicland:if_ahb:ahb3lite_rtl:all`이다. 변환기 `ahb`에는 `HSEL`이 없다.

필터 `haddr`의 absDef는 `asicland:if_ahb:ahb3lite_rtl:haddr`다. `HADDR`는 변환기 `ahb`, 필터 `haddr`, hier가 한 interconnection이다.

필터 `hsel_o`의 absDef는 `asicland:if_ahb:ahb3lite_rtl:hsel`이다. hier `HSEL`은 이 인터페이스가 구동한다. 변환기 `hsel`은 그 넷에 없다.

변환기 `hsel`과 필터 `hsel_i`는 별도 interconnection이다. absDef는 둘 다 `asicland:if_ahb:ahb3lite_rtl:hsel`이다.

| interconnection | 참여자 | absDef |
|---|---|---|
| `ahb_instr_bus` | `instr_ahb.ahb` | `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` |
| `ahb_instr_bus` | `ahb_instr_filter.haddr` | `asicland:if_ahb:ahb3lite_rtl:haddr` |
| `ahb_instr_bus` | `ahb_instr_filter.hsel_o` | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| `ahb_instr_bus` | hier `ahb_instr` | `asicland:if_ahb:ahb3lite_rtl:all` |
| `instr_hsel` | `instr_ahb.hsel` | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| `instr_hsel` | `ahb_instr_filter.hsel_i` | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| `ahb_data_bus` | `data_ahb.ahb` | `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` |
| `ahb_data_bus` | `ahb_data_filter.haddr` | `asicland:if_ahb:ahb3lite_rtl:haddr` |
| `ahb_data_bus` | `ahb_data_filter.hsel_o` | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| `ahb_data_bus` | hier `ahb_data` | `asicland:if_ahb:ahb3lite_rtl:all` |
| `data_hsel` | `data_ahb.hsel` | `asicland:if_ahb:ahb3lite_rtl:hsel` |
| `data_hsel` | `ahb_data_filter.hsel_i` | `asicland:if_ahb:ahb3lite_rtl:hsel` |

`ahb_instr_bus`에서 `HADDR`는 세 참여자에 있다. `HSEL`은 `ahb_instr_filter.hsel_o`와 hier `ahb_instr`만 잇는다. 그 밖 logical은 `instr_ahb.ahb`와 hier `ahb_instr`만 잇는다. `ahb_data_bus`도 같다.

`instr_hsel`과 `data_hsel`의 logical은 `HSEL`이다. `error_o`는 interconnection에 넣지 않는다.

`riscv_core_i.apu`는 hier `apu`다. interconnection 이름은 `apu`다. absDef는 `aignacio:if_apu:apu_master_rtl:all`이다.

### 래퍼로 통과하는 ad-hoc

| 소스 | 목적지 |
|---|---|
| hier `clk_en_i` | `riscv_core_i.clock_en_i` |
| hier `boot_addr_i` | `riscv_core_i.boot_addr_i` |
| hier `core_id_i` | `riscv_core_i.core_id_i` |
| hier `cluster_id_i` | `riscv_core_i.cluster_id_i` |
| hier `fetch_enable_i` | `riscv_core_i.fetch_enable_i` |
| `riscv_core_i.core_busy_o` | hier `core_busy_o` |
| hier `debug_req_i` | `riscv_core_i.debug_req_i` |
| `riscv_core_i.sec_lvl_o` | hier `sec_lvl_o` |
| hier `irq_i` | `riscv_core_i.irq_i` |
| hier `irq_id_i` | `riscv_core_i.irq_id_i` |
| `riscv_core_i.irq_ack_o` | hier `irq_ack_o` |
| `riscv_core_i.irq_id_o` | hier `irq_id_o` |
| hier `irq_sec_i` | `riscv_core_i.irq_sec_i` |

상수 0: `riscv_core_i.fregfile_disable_i`, `riscv_core_i.test_en_i`.

### 열지 않는 포트

- `ahb_instr_filter.error_o`, `ahb_data_filter.error_o`
- `riscv_core_i.ext_perf_counters_i`의 내부 연결은 `.ext_perf_counters_i()`로 비운다. 래퍼 모듈 포트 `ext_perf_counters_i`는 남긴다. 폭은 `N_EXT_PERF_COUNTERS`(0)이다. `chip`은 그 래퍼 포트에 상수 0을 연결한다.

## 인스턴스별 연결

hier는 `aignacio:platform:ri5cy_ahb_wrapper:1.0`의 경계다. `chip`에서 그 경계가 붙는 곳은 [06-design-connections.md](../../overview/06-design-connections.md)다.

### `riscv_core_i`

`aignacio:ip:riscv_core:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `clk` (`core_clk`) |
| 버스 | `rst` | hier `rst` (`core_rstn`) |
| 버스 | `instr` | `instr_ahb.mem`. interconnection `instr_mem`. `we`, `be`, `wdata`는 이 인터페이스에 없다 |
| 버스 | `data` | `data_ahb.mem`. interconnection `data_mem` |
| 버스 | `apu` | hier `apu`. interconnection `apu`. absDef `aignacio:if_apu:apu_master_rtl:all` |
| ad-hoc | `clock_en_i` | hier `clk_en_i` |
| ad-hoc | `boot_addr_i` | hier `boot_addr_i` |
| ad-hoc | `core_id_i` | hier `core_id_i` |
| ad-hoc | `cluster_id_i` | hier `cluster_id_i` |
| ad-hoc | `fetch_enable_i` | hier `fetch_enable_i` |
| ad-hoc | `core_busy_o` | hier `core_busy_o` |
| ad-hoc | `debug_req_i` | hier `debug_req_i` |
| ad-hoc | `sec_lvl_o` | hier `sec_lvl_o` |
| ad-hoc | `irq_i` | hier `irq_i` |
| ad-hoc | `irq_id_i` | hier `irq_id_i` |
| ad-hoc | `irq_ack_o` | hier `irq_ack_o` |
| ad-hoc | `irq_id_o` | hier `irq_id_o` |
| ad-hoc | `irq_sec_i` | hier `irq_sec_i` |
| ad-hoc | `fregfile_disable_i` | 상수 0 |
| ad-hoc | `test_en_i` | 상수 0 |
| ad-hoc | `ext_perf_counters_i` | 래퍼 포트로 남긴다. 내부 핀은 비운다. 폭 `N_EXT_PERF_COUNTERS`(0). `chip`은 상수 0 |

### `instr_ahb`

`aignacio:ip:ri5cy_to_ahb:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `clk` (`core_clk`) |
| 버스 | `rst` | hier `rst` (`core_rstn`) |
| 버스 | `mem` | `riscv_core_i.instr`. interconnection `instr_mem` |
| 버스 | `ahb` | `ahb_instr_bus`. hier `ahb_instr`, `ahb_instr_filter.haddr`. absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`. `HSEL`은 이 absDef에 없다 |
| 버스 | `hsel` | `instr_hsel`. `ahb_instr_filter.hsel_i`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |
| ad-hoc | `we_i` | 상수 0 |
| ad-hoc | `be_i` | 상수 `4'hf` |
| ad-hoc | `wdata_i` | 상수 0 |

### `data_ahb`

`aignacio:ip:ri5cy_to_ahb:1.0`. `mem`의 `we`, `be`, `wdata`는 `data_mem`에 있다.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `clk` | hier `clk` (`core_clk`) |
| 버스 | `rst` | hier `rst` (`core_rstn`) |
| 버스 | `mem` | `riscv_core_i.data`. interconnection `data_mem` |
| 버스 | `ahb` | `ahb_data_bus`. hier `ahb_data`, `ahb_data_filter.haddr`. absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`. `HSEL`은 이 absDef에 없다 |
| 버스 | `hsel` | `data_hsel`. `ahb_data_filter.hsel_i`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |

### `ahb_instr_filter`

`aignacio:ip:filter_oor:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `haddr` | `ahb_instr_bus`. `instr_ahb.ahb`의 `HADDR`, hier `ahb_instr`의 `HADDR`. absDef `asicland:if_ahb:ahb3lite_rtl:haddr` |
| 버스 | `hsel_i` | `instr_hsel`. `instr_ahb.hsel`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |
| 버스 | `hsel_o` | `ahb_instr_bus`. hier `ahb_instr`의 `HSEL`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |
| ad-hoc | `error_o` | 연결 없음 |

### `ahb_data_filter`

`aignacio:ip:filter_oor:1.0`.

| 종류 | 이름 | 연결 |
|---|---|---|
| 버스 | `haddr` | `ahb_data_bus`. `data_ahb.ahb`의 `HADDR`, hier `ahb_data`의 `HADDR`. absDef `asicland:if_ahb:ahb3lite_rtl:haddr` |
| 버스 | `hsel_i` | `data_hsel`. `data_ahb.hsel`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |
| 버스 | `hsel_o` | `ahb_data_bus`. hier `ahb_data`의 `HSEL`. absDef `asicland:if_ahb:ahb3lite_rtl:hsel` |
| ad-hoc | `error_o` | 연결 없음 |

## 경계 포트

physical port는 `rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv` 모듈 포트다. `N_EXT_PERF_COUNTERS`와 `WAPUTYPE`가 0이면 `ext_perf_counters_i`와 `apu_master_type_o`의 폭은 0이다. 폭이 0이어도 두 포트는 component 포트와 Generate Verilog 모듈 포트에 남긴다. `apu_master_type_o`는 `riscv_core_i.apu_master_type_o`에 연결한다. `riscv_soc.sv`는 래퍼에 `.ext_perf_counters_i('0)`와 `.apu_master_type_o()`를 연결한다. 생성 Verilog가 이 포트를 빼면 Verilator는 `riscv_soc.sv`에서 `PINNOTFOUND`, `riscv_core_i`에서 `PINMISSING`으로 끝난다.

| 포트 | 방향 | 폭 |
|---|---|---|
| `core_clk` | in | 1 |
| `core_rstn` | in | 1 |
| `clk_en_i` | in | 1 |
| `boot_addr_i` | in | 32 |
| `core_id_i` | in | 4 |
| `cluster_id_i` | in | 6 |
| `fetch_enable_i` | in | 1 |
| `core_busy_o` | out | 1 |
| `ext_perf_counters_i` | in | `N_EXT_PERF_COUNTERS` |
| `debug_req_i` | in | 1 |
| `sec_lvl_o` | out | 1 |
| `irq_i` | in | 1 |
| `irq_id_i` | in | 5 |
| `irq_ack_o` | out | 1 |
| `irq_id_o` | out | 5 |
| `irq_sec_i` | in | 1 |
| `apu_master_req_o` | out | 1 |
| `apu_master_ready_o` | out | 1 |
| `apu_master_gnt_i` | in | 1 |
| `apu_master_operands_o` | out | `APU_NARGS_CPU` × 32 |
| `apu_master_op_o` | out | `APU_WOP_CPU` |
| `apu_master_type_o` | out | `WAPUTYPE` |
| `apu_master_flags_o` | out | `APU_NDSFLAGS_CPU` |
| `apu_master_valid_i` | in | 1 |
| `apu_master_result_i` | in | 32 |
| `apu_master_flags_i` | in | `APU_NUSFLAGS_CPU` |
| `instr_hsel_o` | out | 1 |
| `instr_haddr_o` | out | `AHB_ADDR_WIDTH` |
| `instr_hwdata_o` | out | `AHB_DATA_WIDTH` |
| `instr_hwrite_o` | out | 1 |
| `instr_hsize_o` | out | 3 |
| `instr_hburst_o` | out | 3 |
| `instr_hprot_o` | out | 4 |
| `instr_htrans_o` | out | 2 |
| `instr_hmastlock_o` | out | 1 |
| `instr_hready_o` | out | 1 |
| `instr_hrdata_i` | in | `AHB_DATA_WIDTH` |
| `instr_hreadyout_i` | in | 1 |
| `instr_hresp_i` | in | 1 |
| `data_hsel_o` | out | 1 |
| `data_haddr_o` | out | `AHB_ADDR_WIDTH` |
| `data_hwdata_o` | out | `AHB_DATA_WIDTH` |
| `data_hwrite_o` | out | 1 |
| `data_hsize_o` | out | 3 |
| `data_hburst_o` | out | 3 |
| `data_hprot_o` | out | 4 |
| `data_htrans_o` | out | 2 |
| `data_hmastlock_o` | out | 1 |
| `data_hready_o` | out | 1 |
| `data_hrdata_i` | in | `AHB_DATA_WIDTH` |
| `data_hreadyout_i` | in | 1 |
| `data_hresp_i` | in | 1 |

클록은 `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0`의 `clk`다. 리셋은 `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw`의 `reset_hw`다. 둘 다 slave다. AHB 두 개는 `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` master다. `HMASTLOCK` 핀이 있다.

| 포트 | 방향 | 폭 | 버스 | logical |
|---|---|---|---|---|
| `core_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `clk` |
| `core_rstn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_hw` |
| `instr_hsel_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HSEL` |
| `instr_haddr_o` | out | `AHB_ADDR_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HADDR` |
| `instr_hwdata_o` | out | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HWDATA` |
| `instr_hwrite_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HWRITE` |
| `instr_hsize_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HSIZE` |
| `instr_hburst_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HBURST` |
| `instr_hprot_o` | out | 4 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HPROT` |
| `instr_htrans_o` | out | 2 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HTRANS` |
| `instr_hmastlock_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HMASTLOCK` |
| `instr_hready_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HREADY` |
| `instr_hrdata_i` | in | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HRDATA` |
| `instr_hreadyout_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HREADYOUT` |
| `instr_hresp_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HRESP` |
| `data_hsel_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HSEL` |
| `data_haddr_o` | out | `AHB_ADDR_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HADDR` |
| `data_hwdata_o` | out | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HWDATA` |
| `data_hwrite_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HWRITE` |
| `data_hsize_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HSIZE` |
| `data_hburst_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HBURST` |
| `data_hprot_o` | out | 4 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HPROT` |
| `data_htrans_o` | out | 2 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HTRANS` |
| `data_hmastlock_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HMASTLOCK` |
| `data_hready_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HREADY` |
| `data_hrdata_i` | in | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HRDATA` |
| `data_hreadyout_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HREADYOUT` |
| `data_hresp_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `HRESP` |
| `apu_master_req_o` | out | 1 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_req_o` |
| `apu_master_ready_o` | out | 1 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_ready_o` |
| `apu_master_gnt_i` | in | 1 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_gnt_i` |
| `apu_master_operands_o` | out | `APU_NARGS_CPU` × 32 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_operands_o` |
| `apu_master_op_o` | out | `APU_WOP_CPU` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_op_o` |
| `apu_master_type_o` | out | `WAPUTYPE` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_type_o` |
| `apu_master_flags_o` | out | `APU_NDSFLAGS_CPU` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_flags_o` |
| `apu_master_valid_i` | in | 1 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_valid_i` |
| `apu_master_result_i` | in | 32 | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_result_i` |
| `apu_master_flags_i` | in | `APU_NUSFLAGS_CPU` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_flags_i` |

이 포트가 `chip`에 보이는 경계 버스다. `chip` design은 `riscv_cpu`의 이 인터페이스에 연결한다.

| 인터페이스 | role | busDef / absDef | 물리 포트 |
|---|---|---|---|
| `clk` | slave | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `core_clk` |
| `rst` | slave | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `core_rstn` |
| `ahb_instr` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `instr_h*` |
| `ahb_data` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:all` | `data_h*` |
| `apu` | master | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_*` |

`clk`의 logical은 `clk`만이다. `wire_1ch`의 `clk_en`은 required지만 `core_clk`에 붙이지 않는다. RTL의 `clk_en_i`는 그 logical이 아니고 ad-hoc이다. `core_rstn`은 active-low다. logical은 `reset_hw`이고 `reset_sw`는 이 absDef에 없다.

`ahb_instr`과 `ahb_data`는 같은 absDef의 master 둘이다. `onMaster` 방향이 위 표의 물리 방향과 같다. logical 폭은 주소·데이터 32이고, 물리 폭은 `AHB_ADDR_WIDTH`, `AHB_DATA_WIDTH`다. `HMASTLOCK`은 핀이 있으므로 portMap에 넣는다. abstraction은 `asicland:if_ahb:ahb3lite_rtl:all`이고 그 presence는 required다. `chip`에서는 `ahb_instr`이 interconnect `mst0`, `ahb_data`가 `mst1`에 붙는다.

`apu`의 물리 이름과 logical 이름은 같다. `WAPUTYPE`가 0이면 `apu_master_type_o` 폭은 0이다. logical `apu_master_type_o`는 portMap에 남긴다. `chip`은 이 인터페이스를 interconnection으로 잇지 않는다. 입력은 상수 0이고 출력은 열린다. `apu_master_type_o`도 그 열린 출력에 포함한다.

ad-hoc: `clk_en_i`, `boot_addr_i[31:0]`, `core_id_i[3:0]`, `cluster_id_i[5:0]`, `fetch_enable_i`, `core_busy_o`, `ext_perf_counters_i`, `debug_req_i`, `sec_lvl_o`, `irq_i`, `irq_id_i[4:0]`, `irq_ack_o`, `irq_id_o[4:0]`, `irq_sec_i`.
