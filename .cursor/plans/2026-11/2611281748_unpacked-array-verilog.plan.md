---
name: unpacked array verilog
overview: AWorldMagic Verilog 생성기가 IP-XACT 배열 포트를 packed wire로 내고 인덱스를 생략해서, 생성된 riscv_soc.v가 unpacked 포트에 연결되지 않습니다. 선언과 대입을 unpacked 배열로 맞춘 뒤 다시 생성합니다.
todos:
  - id: wire-unpacked
    content: VerilogWireWriter가 ipxact:array를 unpacked 차원으로 선언하게 한다
    status: completed
  - id: assign-index
    content: portMap과 ad-hoc partSelect index를 대입 [n]으로 낸다
    status: completed
  - id: regen-tb
    content: riscv_soc.v를 다시 생성하고 make tb의 배열 mismatch 35개가 사라지는지 확인한다
    status: completed
isProject: false
---

# APB·AHB 배열 포트를 unpacked로 생성

- **Created**: 2026-11-28 17:48
- **Last Modified**: 2026-11-28 17:48

## Summary

`make tb`의 35개 오류는 한 종류다. `ahb3lite_interconnect`와 `apb_mux`의 RTL 포트는 unpacked 배열인데, [riscv_soc.v](rvm_awm/designs/aignacio/chip/riscv_soc/1.0/riscv_soc.v)는 packed 배열 한 줄을 인덱스 없이 연결한다. [riscv_soc.sv](rvm_design/tb/wrappers/riscv_soc.sv)는 `logic [31:0] mst_HADDR [N]`과 `assign mst_HADDR[m] = ...`이다.

생성 파일은 직접 고치지 않는다. `.gitignore`의 `rvm_awm/designs/**/*.v`라 다음 생성이 덮어쓴다. 수정 위치는 워크스페이스 밖 AWorldMagic 생성기다.

## 원인

[VerilogWireWriter.cpp](C:\AsicLand\gitlab\al_sw_tools\AWorldMagic\src_qt\Plugins\VerilogGenerator\VerilogWireWriter\VerilogWireWriter.cpp)가 `wire <array><size> <name>;`로 배열을 벡터 앞에 붙인다. `mst_HADDR`의 vector `[31:0]`과 array `[2:0]`이 `wire [2:0][31:0]`이 된다. RTL은 `input [31:0] mst_HADDR [MASTERS]`라 타입이 다르다.

[VerilogAssignmentWriter.cpp](C:\AsicLand\gitlab\al_sw_tools\AWorldMagic\src_qt\Plugins\VerilogGenerator\VerilogAssignmentWriter\VerilogAssignmentWriter.cpp)는 벡터 partSelect만 보고, [PartSelect.h](C:\AsicLand\gitlab\al_sw_tools\AWorldMagic\src_qt\IPXACTModels\common\PartSelect.h)의 `getIndices()`는 쓰지 않는다. [MetaDesign.cpp](C:\AsicLand\gitlab\al_sw_tools\AWorldMagic\src_qt\Plugins\common\HDLParser\MetaDesign.cpp)도 left/right range만 `physicalBounds_`에 넣는다. 그래서 마스터 세 개와 APB 슬롯 다섯 개가 배열 전체에 반복 대입된다.

인스턴스 포트 연결 `.mst_HADDR (ahb_interconnect_mst_HADDR)`는 통째로 두는 것이 맞다. 정상 래퍼도 배열 전체를 넘긴다. 고칠 것은 선언 모양과 원소 대입이다.

## 생성기가 내야 하는 모양

- AHB 마스터 3: `wire [31:0] ahb_interconnect_mst_HADDR [2:0];` 그리고 `ahb_interconnect_mst_HADDR[0] = ahb_m0_HADDR`. `HWDATA`, `HRDATA`, `HBURST`, `HSIZE`, `HPROT`, `HTRANS`, `HSEL`, `HWRITE`, `HMASTLOCK`, `HREADY`, `HREADYOUT`, `HRESP`, `mst_priority`도 같다. 슬레이브 6의 `slv_*`, `slv_addr_base`, `slv_addr_mask`는 `[5:0]`이고 base/mask는 `[n] = 32'h...`다.
- APB 슬레이브 5: `wire apb_bus_SLV_PSEL [4:0];`, `wire [31:0] apb_bus_SLV_PRDATA [4:0];`, `wire [31:0] apb_bus_slv_addr [4:0];`. `SLV_PRDATA[0] = apb_decode_slv_PRDATA_0`. `slv_addr[0] = 32'h40000000`. `PREADY`, `PSLVERR`, `slv_mask`도 같다.
- 인덱스 0은 `ahb_m0`와 gpio다. 현재 assign은 m2, m1, m0 순이라 나열 순서를 인덱스로 쓰면 슬롯이 뒤집힌다. 인덱스는 버스 인터페이스 번호, logical 이름의 `_n`, design `partSelect/index`에서 취한다.
- `ahb_s0_HADDR` 같은 스칼라와 `MST_PADDR`는 그대로 둔다.

## 구현

- `VerilogWireWriter::createDeclaration`에서 array가 있으면 `wire <vector> <name> <array>;`로 바꾼다. vector만 있는 포트는 지금과 같다.
- `MetaPortAssignment`에 배열 인덱스를 둔다. `MetaDesign`이 ad-hoc `partSelect`의 `getIndices()`와 컴포넌트 portMap의 index를 그 필드에 넣는다.
- `VerilogAssignmentWriter`의 physical 쪽에 `[index]`를 붙인다. 방향에 따라 logical 쪽 스칼라와 맞춘다. 인덱스가 없으면 지금처럼 배열 전체를 쓴다.
- 같은 배열 원소에 대입이 두 번 나오면 생성 오류로 남긴다.

## 확인

AWorldMagic으로 `aignacio:chip:riscv_soc:1.0`을 다시 생성한 뒤 `make tb`를 돌린다. 로그의 array mismatch 35개가 없어지면 된다. `IdcodeValue`와 include 경로는 이번 로그의 오류가 아니므로 건드리지 않는다.
