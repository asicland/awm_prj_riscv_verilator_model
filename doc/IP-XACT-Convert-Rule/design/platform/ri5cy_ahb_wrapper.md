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

`instr_ahb.ahb`와 hier `ahb_instr`, `data_ahb.ahb`와 hier `ahb_data`는 같은 `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0`이다. `HSEL`은 그 interconnection에 넣지 않는다. 필터가 그 넷을 가른다.

| interconnection | 쪽 A | 쪽 B | 빼는 logical |
|---|---|---|---|
| `ahb_instr_bus` | `instr_ahb.ahb` | hier `ahb_instr` | `HSEL` |
| `ahb_data_bus` | `data_ahb.ahb` | hier `ahb_data` | `HSEL` |

`HADDR`는 변환기 `haddr_o`와 hier 포트와 필터 `addr_i`가 한 넷이다. hier와 변환기의 `HADDR`는 위 interconnection이다. 필터 `addr_i`는 그 넷의 ad-hoc 탭이다.

`HSEL`과 필터는 ad-hoc다.

| 소스 | 목적지 |
|---|---|
| `instr_ahb.hsel_o` | `ahb_instr_filter.input_sel_i` |
| `ahb_instr_filter.valid_o` | hier `instr_hsel_o` |
| `instr_ahb.haddr_o` | `ahb_instr_filter.addr_i` |
| `data_ahb.hsel_o` | `ahb_data_filter.input_sel_i` |
| `ahb_data_filter.valid_o` | hier `data_hsel_o` |
| `data_ahb.haddr_o` | `ahb_data_filter.addr_i` |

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
| APU 포트 | hier와 `riscv_core_i`의 같은 이름 |

상수 0: `riscv_core_i.fregfile_disable_i`, `riscv_core_i.test_en_i`.

### 열지 않는 포트

- `ahb_instr_filter.error_o`, `ahb_data_filter.error_o`
- `riscv_core_i.ext_perf_counters_i`. 래퍼 RTL은 이 포트를 비워 둔다. `N_EXT_PERF_COUNTERS`는 0이다.

## 경계 포트

클록은 `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0`의 `clk`다. 리셋은 `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw`의 `reset_hw`다. 둘 다 slave다. AHB 두 개는 `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` master다. `HMASTLOCK` 핀이 있다.

| 포트 | 방향 | 폭 | 버스 | logical |
|---|---|---|---|---|
| `core_clk` | in | 1 | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `clk` |
| `core_rstn` | in | 1 | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_hw` |
| `instr_hsel_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSEL` |
| `instr_haddr_o` | out | `AHB_ADDR_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HADDR` |
| `instr_hwdata_o` | out | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWDATA` |
| `instr_hwrite_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWRITE` |
| `instr_hsize_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSIZE` |
| `instr_hburst_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HBURST` |
| `instr_hprot_o` | out | 4 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HPROT` |
| `instr_htrans_o` | out | 2 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HTRANS` |
| `instr_hmastlock_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HMASTLOCK` |
| `instr_hready_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADY` |
| `instr_hrdata_i` | in | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRDATA` |
| `instr_hreadyout_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADYOUT` |
| `instr_hresp_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRESP` |
| `data_hsel_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSEL` |
| `data_haddr_o` | out | `AHB_ADDR_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HADDR` |
| `data_hwdata_o` | out | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWDATA` |
| `data_hwrite_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HWRITE` |
| `data_hsize_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HSIZE` |
| `data_hburst_o` | out | 3 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HBURST` |
| `data_hprot_o` | out | 4 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HPROT` |
| `data_htrans_o` | out | 2 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HTRANS` |
| `data_hmastlock_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HMASTLOCK` |
| `data_hready_o` | out | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADY` |
| `data_hrdata_i` | in | `AHB_DATA_WIDTH` | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRDATA` |
| `data_hreadyout_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HREADYOUT` |
| `data_hresp_i` | in | 1 | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `HRESP` |

이 포트가 `chip`에 보이는 경계 버스다. `chip` design은 `riscv_cpu`의 이 인터페이스에 연결한다.

| 인터페이스 | role | busDef / absDef | 물리 포트 |
|---|---|---|---|
| `clk` | slave | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:1.0` | `core_clk` |
| `rst` | slave | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `core_rstn` |
| `ahb_instr` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `instr_h*` |
| `ahb_data` | master | `asicland:if_ahb:ahb3lite:1.0` / `asicland:if_ahb:ahb3lite_rtl:1.0` | `data_h*` |

`clk`의 logical은 `clk`만이다. `wire_1ch`의 `clk_en`은 required지만 `core_clk`에 붙이지 않는다. RTL의 `clk_en_i`는 그 logical이 아니고 ad-hoc이다. `core_rstn`은 active-low다. logical은 `reset_hw`이고 `reset_sw`는 이 absDef에 없다.

`ahb_instr`과 `ahb_data`는 같은 absDef의 master 둘이다. `onMaster` 방향이 위 표의 물리 방향과 같다. logical 폭은 주소·데이터 32이고, 물리 폭은 `AHB_ADDR_WIDTH`, `AHB_DATA_WIDTH`다. `HMASTLOCK`은 핀이 있으므로 portMap에 넣는다. presence는 required다. `chip`에서는 `ahb_instr`이 interconnect `mst0`, `ahb_data`가 `mst1`에 붙는다.

ad-hoc: `boot_addr_i[31:0]`, `core_id_i[3:0]`, `cluster_id_i[5:0]`, `fetch_enable_i`, `core_busy_o`, `ext_perf_counters_i`, `debug_req_i`, `sec_lvl_o`, `irq_i`, `irq_id_i[4:0]`, `irq_ack_o`, `irq_id_o[4:0]`, `irq_sec_i`, APU 포트 전부.
