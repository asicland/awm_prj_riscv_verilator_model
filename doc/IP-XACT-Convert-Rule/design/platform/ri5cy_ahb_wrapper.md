# `ri5cy_ahb_wrapper`

[09-hierarchy.md](../../09-hierarchy.md)의 `platform`이다. 첫 생성에 포함한다. `chip` `riscv_soc` 안의 유일한 하위 design이고, 인스턴스 이름은 `riscv_cpu`다.

RTL은 `rvm_design/tb/wrappers/ri5cy_ahb_wrapper.sv`다. vendor는 `aignacio`, library는 `platform`, name은 `ri5cy_ahb_wrapper`, version은 `1.0`이다.

| 객체 | VLNV |
|---|---|
| component | `aignacio:platform:ri5cy_ahb_wrapper:1.0` |

안쪽 `riscv_core`, `ri5cy_to_ahb`, `filter_oor`는 component로 나누지 않는다. view는 `rtl`이고 fileSet에 둔다. design XML은 만들지 않는다. `chip`의 `debug_unit_ahb_master`가 쓰는 `aignacio:ip:ri5cy_to_ahb:1.0`과 이 fileSet의 `instr_ahb`, `data_ahb`는 다른 인스턴스다.

fileSet은 `tb/wrappers/ri5cy_ahb_wrapper.sv`와 Makefile의 `SRC_RI5CY`, `COMMON_CELLS`, `SRC_FPNEW`다. `ips/riscv/tb/**`와 `ips/riscv/rtl/register_file_test_wrap.sv`는 뺀다. 경로는 `$(REPO_DESIGN)/`다.

## fileSet 안의 인스턴스

| 인스턴스 | 모듈 |
|---|---|
| `riscv_core_i` | `riscv_core` |
| `instr_ahb` | `ri5cy_to_ahb` |
| `data_ahb` | `ri5cy_to_ahb` |
| `ahb_instr_filter` | `filter_oor` |
| `ahb_data_filter` | `filter_oor` |

`filter_oor`는 `riscv_soc`의 직접 인스턴스가 아니다.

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
