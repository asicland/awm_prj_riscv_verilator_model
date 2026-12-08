# `riscv_core`

flat component. VLNV `aignacio:ip:riscv_core:1.0`. `platform` `ri5cy_ahb_wrapper` 인스턴스 `riscv_core_i`.

파이프라인 스테이지, ALU, 레지스터 파일, PMP, APU dispatcher는 이 component 안으로 남긴다. 별도 component로 쪼개지 않는다.

| 파라미터 | 기본값 | design 값 |
|---|---|---|
| `N_EXT_PERF_COUNTERS` | 0 | 래퍼와 같음. 0 |
| `INSTR_RDATA_WIDTH` | 32 | 래퍼와 같음. 32 |
| `PULP_SECURE` | 0 | 래퍼와 같음. 0 |
| `N_PMP_ENTRIES` | 16 | 래퍼와 같음. 16 |
| `USE_PMP` | 1 | 래퍼와 같음. 1 |
| `PULP_CLUSTER` | 1 | 래퍼와 같음. 1 |
| `FPU` | 0 | 래퍼와 같음. 0 |
| `Zfinx` | 0 | 래퍼와 같음. 0 |
| `FP_DIVSQRT` | 0 | 래퍼와 같음. 0 |
| `SHARED_FP` | 0 | 래퍼와 같음. 0 |
| `SHARED_DSP_MULT` | 0 | 래퍼와 같음. 0 |
| `SHARED_INT_MULT` | 0 | 래퍼가 넘기지 않는다. 모듈 기본값 0 |
| `SHARED_INT_DIV` | 0 | 래퍼와 같음. 0 |
| `SHARED_FP_DIVSQRT` | 0 | 래퍼와 같음. 0 |
| `WAPUTYPE` | 0 | 래퍼와 같음. 0 |
| `APU_NARGS_CPU` | 3 | 래퍼와 같음. 3 |
| `APU_WOP_CPU` | 6 | 래퍼와 같음. 6 |
| `APU_NDSFLAGS_CPU` | 15 | 래퍼와 같음. 15 |
| `APU_NUSFLAGS_CPU` | 5 | 래퍼와 같음. 5 |
| `DM_HaltAddress` | `32'h1A110800` | 래퍼와 같음 |

`N_EXT_PERF_COUNTERS`가 0이면 `ext_perf_counters_i` 폭은 0이다. `WAPUTYPE`가 0이면 `apu_master_type_o` 폭은 0이다. 폭이 0이어도 두 포트는 `aignacio:ip:riscv_core:1.0`의 포트로 남기고, `riscv_core_i` 인스턴스 연결에도 남긴다.

## physical port

| 포트 | 방향 | 폭 |
|---|---|---|
| `clk_i` | in | 1 |
| `rst_ni` | in | 1 |
| `clock_en_i` | in | 1 |
| `test_en_i` | in | 1 |
| `fregfile_disable_i` | in | 1 |
| `boot_addr_i` | in | 32 |
| `core_id_i` | in | 4 |
| `cluster_id_i` | in | 6 |
| `instr_req_o` | out | 1 |
| `instr_gnt_i` | in | 1 |
| `instr_rvalid_i` | in | 1 |
| `instr_addr_o` | out | 32 |
| `instr_rdata_i` | in | `INSTR_RDATA_WIDTH` |
| `data_req_o` | out | 1 |
| `data_gnt_i` | in | 1 |
| `data_rvalid_i` | in | 1 |
| `data_we_o` | out | 1 |
| `data_be_o` | out | 4 |
| `data_addr_o` | out | 32 |
| `data_wdata_o` | out | 32 |
| `data_rdata_i` | in | 32 |
| `irq_i` | in | 1 |
| `irq_id_i` | in | 5 |
| `irq_ack_o` | out | 1 |
| `irq_id_o` | out | 5 |
| `irq_sec_i` | in | 1 |
| `sec_lvl_o` | out | 1 |
| `debug_req_i` | in | 1 |
| `fetch_enable_i` | in | 1 |
| `core_busy_o` | out | 1 |
| `ext_perf_counters_i` | in | `N_EXT_PERF_COUNTERS` |

명령 포트에는 `we`, `be`, `wdata`가 없다.

`apu_master_req_o`, `apu_master_ready_o`, `apu_master_gnt_i`, `apu_master_operands_o`, `apu_master_op_o`, `apu_master_type_o`, `apu_master_flags_o`, `apu_master_valid_i`, `apu_master_result_i`, `apu_master_flags_i`는 인터페이스 `apu`다. absDef는 `aignacio:if_apu:apu_master_rtl:all`이다. 폭은 [apu_master.md](../ipxact-bus/aignacio/apu_master.md)다.

## IP-XACT 버스

클록과 리셋은 slave다. `clk`는 `asicland:if_clock:wire_1ch:clk`다. `instr`은 `aignacio:if_wire:ri5cy_mem_master:read` master다. `we`, `be`, `wdata`는 illegal이다. `data`는 `aignacio:if_wire:ri5cy_mem_master:1.0` master다. 여덟 logical을 모두 넣는다. `apu`는 master이고 absDef는 `aignacio:if_apu:apu_master_rtl:all`이다. 그 logical presence는 required다. 물리 이름과 logical 이름은 같다.

| 물리 포트 | 버스 | logical |
|---|---|---|
| `clk_i` | `asicland:if_clock:clock:1.0` / `asicland:if_clock:wire_1ch:clk` | `clk` |
| `rst_ni` | `asicland:if_reset:reset:1.0` / `asicland:if_reset:wire:hw` | `reset_hw` |
| `instr_req_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:read` | `req` |
| `instr_addr_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:read` | `addr` |
| `instr_gnt_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:read` | `gnt` |
| `instr_rvalid_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:read` | `rvalid` |
| `instr_rdata_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:read` | `rdata` |
| `data_req_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `req` |
| `data_we_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `we` |
| `data_be_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `be` |
| `data_addr_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `addr` |
| `data_wdata_o` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `wdata` |
| `data_gnt_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `gnt` |
| `data_rvalid_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rvalid` |
| `data_rdata_i` | `aignacio:if_wire:ri5cy_mem:1.0` / `aignacio:if_wire:ri5cy_mem_master:1.0` | `rdata` |
| `apu_master_req_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_req_o` |
| `apu_master_ready_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_ready_o` |
| `apu_master_gnt_i` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_gnt_i` |
| `apu_master_operands_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_operands_o` |
| `apu_master_op_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_op_o` |
| `apu_master_type_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_type_o` |
| `apu_master_flags_o` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_flags_o` |
| `apu_master_valid_i` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_valid_i` |
| `apu_master_result_i` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_result_i` |
| `apu_master_flags_i` | `aignacio:if_apu:apu_master:1.0` / `aignacio:if_apu:apu_master_rtl:all` | `apu_master_flags_i` |

인터페이스 이름은 `clk`, `rst`, `instr`, `data`, `apu`다. `rst_ni`는 active-low다. polarity는 리셋 인터페이스 description에 적는다. `asicland:if_clock:wire_1ch:clk`에서 `clk_en`은 illegal이다. `clock_en_i`는 ad-hoc다.

ad-hoc: `clock_en_i`, `test_en_i`, `fregfile_disable_i`, `boot_addr_i`, `core_id_i`, `cluster_id_i`, `irq_i`, `irq_id_i`, `irq_ack_o`, `irq_id_o`, `irq_sec_i`, `sec_lvl_o`, `debug_req_i`, `fetch_enable_i`, `core_busy_o`, `ext_perf_counters_i`.

## Verilog

경로는 `$(REPO_DESIGN)/` 기준이다. fileSet은 Makefile의 `SRC_RI5CY`, `COMMON_CELLS`, `SRC_FPNEW`에서 다음을 뺀 것이다.

- `ips/riscv/tb/**`
- `ips/riscv/rtl/register_file_test_wrap.sv`

`apu_core_package.sv`, `riscv_defines.sv`, `registers.svh`, `fpnew_pkg.sv`, `` `include `` 되는 define은 include다. `COMMON_CELLS`의 `ips/common_cells/src/rstgen.sv`는 `aignacio:ip:rstgen:1.0` fileSet과 같은 경로다. Makefile 그룹 그대로 이 fileSet에 둔다. `ips/fpnew` 아래 common_cells 사본은 `SRC_FPNEW`에 남긴다.
